<?php
require_once 'includes/db.php';

// ── Paramètres GET ──
$selectedPeriod = $_GET['period'] ?? 'all';
$selectedType   = (int)($_GET['type_id'] ?? 0);
$search         = trim($_GET['search'] ?? '');
$sort           = $_GET['sort'] ?? 'date-asc';

$allowedSorts = ['date-asc', 'date-desc', 'alpha', 'alpha-desc'];
if (!in_array($sort, $allowedSorts)) $sort = 'date-asc';

// ── Périodes pour la sidebar ──
$stmtPeriodes = $pdo->query("
    SELECT p.id, p.nom, c.code_couleur,
           COUNT(f.id) AS nb
    FROM periode p
    JOIN couleur c ON p.id_1 = c.id
    LEFT JOIN fiche f ON f.id_1 = p.id
    GROUP BY p.id, p.nom, c.code_couleur
    ORDER BY FIELD(p.id,
        'prehistoire','antiquite','moyen-age','renaissance','classicisme',
        'lumieres','revolution','romantisme','belle-epoque','apres-guerre','contemporain'
    )
");
$periodes = $stmtPeriodes->fetchAll();

$totalOeuvres = (int)$pdo->query("SELECT COUNT(*) FROM fiche")->fetchColumn();

// ── Période sélectionnée (pour le banner) ──
$periodeActive = null;
if ($selectedPeriod !== 'all') {
    foreach ($periodes as $p) {
        if ($p['id'] === $selectedPeriod) { $periodeActive = $p; break; }
    }
}

// ── Types pour le filtre ──
$types = $pdo->query("SELECT id, nom FROM type ORDER BY nom")->fetchAll();

// ── Construction de la requête principale ──
$where  = ['1=1'];
$params = [];

if ($selectedPeriod !== 'all') {
    $where[]           = 'f.id_1 = :period';
    $params[':period'] = $selectedPeriod;
}

if ($selectedType > 0) {
    $where[]           = 'f.id_2 = :type_id';
    $params[':type_id'] = $selectedType;
}

if ($search !== '') {
    $where[]          = '(f.nom LIKE :s OR f.auteur LIKE :s OR f.description LIKE :s)';
    $params[':s']     = '%' . $search . '%';
}

$orderBy = match($sort) {
    'date-desc'  => 'IF(f.dates IS NULL, 1, 0), f.dates DESC',
    'alpha'      => 'f.nom ASC',
    'alpha-desc' => 'f.nom DESC',
    default      => 'IF(f.dates IS NULL, 1, 0), f.dates ASC',
};

$sql = "
    SELECT f.id, f.nom, f.auteur, f.description, f.dates,
           t.nom  AS type_nom,
           p.id   AS periode_id,
           p.nom  AS periode_nom,
           c.code_couleur
    FROM fiche f
    JOIN type    t ON f.id_2  = t.id
    JOIN periode p ON f.id_1  = p.id
    JOIN couleur c ON p.id_1  = c.id
    WHERE " . implode(' AND ', $where) . "
    ORDER BY $orderBy
";

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$oeuvres = $stmt->fetchAll();

// ── Formatage de l'année ──
function formatYear(?string $date): string {
    if (!$date) return '';
    $year = (int)date('Y', strtotime($date));
    return $year < 0 ? abs($year) . ' av. J.-C.' : (string)$year;
}

// ── Mise en évidence de la recherche ──
function highlight(string $text, string $query): string {
    $safe = htmlspecialchars($text);
    if ($query === '') return $safe;
    $escaped = preg_quote(htmlspecialchars($query), '/');
    return preg_replace('/(' . $escaped . ')/iu', '<mark>$1</mark>', $safe);
}

require_once 'includes/header.php';
?>

<!-- ── Sidebar ── -->
<aside class="sidebar">
    <div class="sidebar-title">Périodes</div>

    <a href="index.php" class="period-btn <?= $selectedPeriod === 'all' ? 'active' : '' ?>">
        <span class="period-dot" style="background:#6366f1"></span>
        <span class="period-info">
            <span class="period-name">Toutes les périodes</span>
            <span class="period-count"><?= $totalOeuvres ?></span>
        </span>
    </a>

    <?php foreach ($periodes as $p): ?>
        <?php
        $params_link = http_build_query(array_filter([
            'period'  => $p['id'],
            'type_id' => $selectedType ?: null,
            'search'  => $search ?: null,
            'sort'    => $sort !== 'date-asc' ? $sort : null,
        ]));
        ?>
        <a href="index.php?<?= $params_link ?>" class="period-btn <?= $selectedPeriod === $p['id'] ? 'active' : '' ?>">
            <span class="period-dot" style="background:<?= htmlspecialchars($p['code_couleur']) ?>"></span>
            <span class="period-info">
                <span class="period-name"><?= htmlspecialchars($p['nom']) ?></span>
                <span class="period-count"><?= $p['nb'] ?></span>
            </span>
        </a>
    <?php endforeach; ?>

    <div class="sidebar-total"><?= $totalOeuvres ?> œuvres au total</div>
</aside>

<!-- ── Contenu principal ── -->
<main class="main-content">

    <!-- Banner période -->
    <?php if ($periodeActive): ?>
        <div class="period-banner"
             style="border-color:<?= htmlspecialchars($periodeActive['code_couleur']) ?>;
                    background:<?= htmlspecialchars($periodeActive['code_couleur']) ?>18">
            <div class="period-banner-name"><?= htmlspecialchars($periodeActive['nom']) ?></div>
        </div>
    <?php endif; ?>

    <!-- Filtres -->
    <form method="get" class="filters-bar" id="filters-form">
        <?php if ($selectedPeriod !== 'all'): ?>
            <input type="hidden" name="period" value="<?= htmlspecialchars($selectedPeriod) ?>">
        <?php endif; ?>

        <input type="search" name="search" class="form-control"
               style="max-width:260px" placeholder="Rechercher…"
               value="<?= htmlspecialchars($search) ?>">

        <select name="type_id" class="form-select" style="max-width:180px" onchange="this.form.submit()">
            <option value="0">Tous les types</option>
            <?php foreach ($types as $t): ?>
                <option value="<?= $t['id'] ?>" <?= $selectedType === (int)$t['id'] ? 'selected' : '' ?>>
                    <?= htmlspecialchars($t['nom']) ?>
                </option>
            <?php endforeach; ?>
        </select>

        <select name="sort" class="form-select" style="max-width:200px" onchange="this.form.submit()">
            <option value="date-asc"   <?= $sort === 'date-asc'   ? 'selected' : '' ?>>Date (ancien → récent)</option>
            <option value="date-desc"  <?= $sort === 'date-desc'  ? 'selected' : '' ?>>Date (récent → ancien)</option>
            <option value="alpha"      <?= $sort === 'alpha'      ? 'selected' : '' ?>>Titre A → Z</option>
            <option value="alpha-desc" <?= $sort === 'alpha-desc' ? 'selected' : '' ?>>Titre Z → A</option>
        </select>

        <button type="submit" class="btn btn-primary btn-sm">
            <i class="bi bi-search"></i>
        </button>

        <?php if ($search || $selectedType || $selectedPeriod !== 'all'): ?>
            <a href="index.php" class="btn btn-outline-secondary btn-sm">
                <i class="bi bi-x-lg"></i> Réinitialiser
            </a>
        <?php endif; ?>
    </form>

    <!-- En-tête résultats -->
    <div class="results-header">
        <h2 class="results-title">
            <?= $periodeActive ? htmlspecialchars($periodeActive['nom']) : 'Toutes les périodes' ?>
        </h2>
        <span class="results-count">
            <?= count($oeuvres) ?> œuvre<?= count($oeuvres) > 1 ? 's' : '' ?>
            <?= ($search || $selectedType) ? 'trouvée' . (count($oeuvres) > 1 ? 's' : '') : '' ?>
        </span>
    </div>

    <!-- Grille des œuvres -->
    <?php if (empty($oeuvres)): ?>
        <div class="empty-state">
            <i class="bi bi-search fs-1 d-block mb-3"></i>
            <h4>Aucune œuvre trouvée</h4>
            <p class="text-muted">Essayez de modifier vos filtres.</p>
        </div>
    <?php else: ?>
        <div class="works-grid">
            <?php foreach ($oeuvres as $o):
                $color   = htmlspecialchars($o['code_couleur']);
                $yearStr = formatYear($o['dates']);
            ?>
                <article class="work-card" style="--card-color:<?= $color ?>">
                    <div class="card-title"><?= highlight($o['nom'], $search) ?></div>
                    <div class="card-author">
                        <i class="bi bi-person me-1"></i><?= highlight($o['auteur'], $search) ?>
                    </div>
                    <div class="card-meta">
                        <span class="tag tag-type"><?= htmlspecialchars($o['type_nom']) ?></span>
                        <?php if ($selectedPeriod === 'all'): ?>
                            <span class="tag tag-period"
                                  style="background:<?= $color ?>22;color:<?= $color ?>">
                                <?= htmlspecialchars($o['periode_nom']) ?>
                            </span>
                        <?php endif; ?>
                        <?php if ($yearStr): ?>
                            <span class="tag tag-year"><?= htmlspecialchars($yearStr) ?></span>
                        <?php endif; ?>
                    </div>
                    <?php if ($o['description']): ?>
                        <div class="card-desc"><?= highlight($o['description'], $search) ?></div>
                    <?php endif; ?>
                </article>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

</main>

<?php require_once 'includes/footer.php'; ?>
