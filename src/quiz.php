<?php
header('Content-Type: text/html; charset=UTF-8');
require_once 'includes/db.php';

$groupes = $pdo->query("SELECT id, nom FROM groupe ORDER BY id")->fetchAll();
$etudiants = [];
foreach ($groupes as $g) {
    $stmt = $pdo->prepare("SELECT id, prenom FROM utilisateur WHERE id_groupe = ? ORDER BY prenom");
    $stmt->execute([$g['id']]);
    $etudiants[$g['id']] = $stmt->fetchAll();
}

// Toutes les questions (285)
$questions = $pdo->query("SELECT q.id, q.id_fiche, q.enonce, q.bonne_reponse, q.mauvaise_1, q.mauvaise_2, q.mauvaise_3, f.nom AS fiche_nom FROM question q JOIN fiche f ON f.id = q.id_fiche")->fetchAll();

require_once 'includes/header.php';
?>

<style>
.quiz-wrap        { flex: 1; max-width: 1100px; margin: 2rem auto; padding: 0 1.5rem; width: 100%; }
.group-card       { cursor: pointer; border: 2px solid transparent; transition: all .2s; }
.group-card:hover { border-color: #6366f1; transform: translateY(-3px); box-shadow: 0 8px 20px rgba(99,102,241,.15); }

/* Roue */
#wheel            { display: block; max-width: 100%; }
.spin-btn         { min-width: 200px; font-size: 1.1rem; }

/* Winner banner */
.winner-banner {
    font-size: 1.4rem; font-weight: 700; border-radius: .75rem;
    padding: .75rem 1.5rem; color: #fff;
    animation: pop .4s cubic-bezier(.36,1.6,.6,1);
}
@keyframes pop { from { transform: scale(.5); opacity: 0; } to { transform: scale(1); opacity: 1; } }

/* Overlay question */
.q-overlay {
    position: fixed; inset: 0;
    background: rgba(0,0,0,.55);
    display: flex; align-items: center; justify-content: center;
    z-index: 1000;
    animation: fadeIn .25s ease;
}
@keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }

.q-card {
    background: #fff; border-radius: 1rem;
    padding: 2rem; max-width: 620px; width: 90%;
    box-shadow: 0 20px 60px rgba(0,0,0,.3);
    animation: slideUp .3s cubic-bezier(.36,1.3,.6,1);
}
@keyframes slideUp { from { transform: translateY(40px); opacity:0; } to { transform: translateY(0); opacity:1; } }

.q-student-tag {
    display: inline-block; color: #fff; font-weight: 700;
    border-radius: 20px; padding: .3rem 1rem; font-size: .9rem; margin-bottom: 1rem;
}
.q-enonce   { font-size: 1.1rem; font-weight: 600; margin-bottom: 1.5rem; line-height: 1.4; }

.q-btn {
    display: block; width: 100%; text-align: left;
    padding: .75rem 1rem; margin-bottom: .5rem;
    border: 2px solid #dee2e6; border-radius: .5rem;
    background: #fff; cursor: pointer; font-size: .95rem;
    transition: border-color .15s, background .15s;
}
.q-btn:hover:not(:disabled) { border-color: #6366f1; background: #f0f0ff; }
.q-btn.correct  { border-color: #52b788; background: #d1fae5; color: #065f46; font-weight: 600; }
.q-btn.wrong    { border-color: #e84545; background: #fee2e2; color: #991b1b; }
.q-btn.reveal   { border-color: #52b788; background: #d1fae5; color: #065f46; }

.q-result {
    font-size: 1.1rem; font-weight: 700; border-radius: .5rem;
    padding: .6rem 1rem; margin-top: 1rem; text-align: center;
}
.q-result.ok  { background: #d1fae5; color: #065f46; }
.q-result.ko  { background: #fee2e2; color: #991b1b; }

/* Score table */
.score-row-flash { animation: flashRow .8s ease; }
@keyframes flashRow { 0%,100%{background:transparent} 50%{background:#fff3cd} }

/* Panneau élèves actifs */
.roster-panel { min-width: 180px; max-width: 220px; }
.roster-panel h5 { font-size: .95rem; }
.roster-item {
    display: flex; align-items: center; gap: .5rem;
    padding: .3rem .5rem; border-radius: .4rem;
    cursor: pointer; user-select: none;
    transition: background .15s;
}
.roster-item:hover { background: #f0f0ff; }
.roster-item input[type=checkbox] { accent-color: #6366f1; width: 16px; height: 16px; cursor: pointer; }
.roster-item.inactive { opacity: .45; text-decoration: line-through; }
.roster-count { font-size: .78rem; color: #6c757d; }
.roster-actions { display: flex; gap: .4rem; margin-bottom: .6rem; }
</style>

<div class="quiz-wrap">

    <!-- ── Sélection du groupe ── -->
    <div id="view-groups">
        <h2 class="mb-1">Quiz</h2>
        <p class="text-muted mb-4">Choisissez un groupe pour lancer la roue</p>
        <div class="row g-3" style="max-width:480px">
            <?php foreach ($groupes as $g): ?>
            <div class="col-6">
                <div class="card group-card text-center p-4"
                     onclick="selectGroup(<?= $g['id'] ?>, <?= htmlspecialchars(json_encode($g['nom'], JSON_UNESCAPED_UNICODE)) ?>)">
                    <div class="fs-1 mb-2">👥</div>
                    <div class="fw-bold fs-5"><?= htmlspecialchars($g['nom']) ?></div>
                    <div class="text-muted small"><?= count($etudiants[$g['id']]) ?> élèves</div>
                </div>
            </div>
            <?php endforeach; ?>
        </div>
    </div>

    <!-- ── Vue Quiz ── -->
    <div id="view-quiz" class="d-none">

        <!-- Header -->
        <div class="d-flex align-items-center gap-3 mb-4 flex-wrap">
            <button class="btn btn-outline-secondary" onclick="backToGroups()">
                <i class="bi bi-arrow-left"></i> Retour
            </button>
            <h2 class="mb-0" id="quiz-group-title"></h2>
            <button class="btn btn-outline-danger btn-sm ms-auto" onclick="resetScores()">
                <i class="bi bi-arrow-counterclockwise me-1"></i>Réinitialiser
            </button>
        </div>

        <div class="d-flex gap-4 flex-wrap align-items-start">

            <!-- Roue -->
            <div class="text-center flex-shrink-0">
                <canvas id="wheel" width="440" height="440"></canvas>
                <div class="mt-3">
                    <button id="spin-btn" class="btn btn-primary spin-btn" onclick="spin()">
                        <i class="bi bi-dice-5-fill me-2"></i>Lancer la roue
                    </button>
                </div>
                <div id="winner-banner" class="winner-banner d-none mt-3"></div>
            </div>

            <!-- Panneau élèves actifs -->
            <div class="roster-panel">
                <h5 class="mb-2"><i class="bi bi-people me-2 text-primary"></i>Élèves <span id="roster-count" class="roster-count"></span></h5>
                <div class="roster-actions">
                    <button class="btn btn-outline-secondary btn-sm" onclick="toggleAllRoster(true)">Tous</button>
                    <button class="btn btn-outline-secondary btn-sm" onclick="toggleAllRoster(false)">Aucun</button>
                </div>
                <div id="roster-list"></div>
            </div>

            <!-- Scores -->
            <div class="flex-grow-1" style="min-width:220px">
                <h5 class="mb-3"><i class="bi bi-trophy me-2 text-warning"></i>Scores</h5>
                <table class="table table-hover align-middle" id="scores-table">
                    <thead class="table-light">
                        <tr><th>#</th><th>Élève</th><th>Points</th></tr>
                    </thead>
                    <tbody></tbody>
                </table>
            </div>

        </div>
    </div>
</div>

<!-- ── Overlay Question ── -->
<div id="q-overlay" class="q-overlay d-none">
    <div class="q-card">
        <span id="q-student-tag" class="q-student-tag"></span>
        <div id="q-fiche" class="text-muted small mb-2" style="font-style:italic"></div>
        <div id="q-enonce" class="q-enonce"></div>
        <div id="q-choices"></div>
        <div id="q-result" class="q-result d-none"></div>
        <button id="q-next-btn" class="btn btn-primary w-100 mt-3 d-none" onclick="closeQuestion()">
            Suivant <i class="bi bi-arrow-right ms-1"></i>
        </button>
    </div>
</div>

<script>
const ALL_STUDENTS = <?= json_encode($etudiants, JSON_UNESCAPED_UNICODE) ?>;
const ALL_QUESTIONS = <?= json_encode($questions, JSON_UNESCAPED_UNICODE) ?>;

const COLORS = [
    '#6366f1','#e8853a','#52b788','#e066a8','#5fa8d3',
    '#f0b429','#e84545','#7b68ee','#c4a265','#8d6e63'
];

let groupId        = null;
let students       = [];        // tous les élèves du groupe (BDD)
let activeStudents = [];        // élèves actifs dans la roue (session)
let scores         = {};
let spinning       = false;
let currentAngle   = 0;
let startAngle     = 0;
let targetAngle    = 0;
let startTime      = null;
let currentStudent = null;
let currentColor   = null;
let askedIds       = [];        // évite de reposer la même question
const DURATION     = 5000;

const canvas  = document.getElementById('wheel');
const ctx     = canvas.getContext('2d');
const spinBtn = document.getElementById('spin-btn');

/* ─────────── Groupe ─────────── */
function selectGroup(id, nom) {
    groupId  = id;
    students = ALL_STUDENTS[id];
    // Restaurer la liste active depuis localStorage (ou tous par défaut)
    const savedActive = localStorage.getItem('quiz_active_g' + id);
    const activePrenom = savedActive ? JSON.parse(savedActive) : null;
    activeStudents = activePrenom
        ? students.filter(s => activePrenom.includes(s.prenom))
        : [...students];
    if (activeStudents.length === 0) activeStudents = [...students];

    const saved = localStorage.getItem('quiz_scores_g' + id);
    scores = saved ? JSON.parse(saved) : {};
    students.forEach(s => { if (!(s.prenom in scores)) scores[s.prenom] = 0; });

    document.getElementById('quiz-group-title').textContent = nom;
    document.getElementById('view-groups').classList.add('d-none');
    document.getElementById('view-quiz').classList.remove('d-none');
    document.getElementById('winner-banner').classList.add('d-none');
    currentAngle = 0;
    renderRoster();
    drawWheel();
    updateScoreTable();
}

function backToGroups() {
    document.getElementById('view-groups').classList.remove('d-none');
    document.getElementById('view-quiz').classList.add('d-none');
}

function resetScores() {
    if (!confirm('Réinitialiser tous les scores ?')) return;
    students.forEach(s => scores[s.prenom] = 0);
    askedIds = [];
    saveScores();
    updateScoreTable();
    document.getElementById('winner-banner').classList.add('d-none');
}

/* ─────────── Roster (élèves actifs) ─────────── */
function renderRoster() {
    const list = document.getElementById('roster-list');
    list.innerHTML = students.map(s => {
        const active = activeStudents.some(a => a.prenom === s.prenom);
        return `<label class="roster-item ${active ? '' : 'inactive'}" id="roster-${s.id}">
            <input type="checkbox" ${active ? 'checked' : ''}
                   onchange="toggleRoster(${s.id}, this.checked)">
            ${s.prenom}
        </label>`;
    }).join('');
    updateRosterCount();
}

function toggleRoster(id, checked) {
    const student = students.find(s => s.id === id);
    if (checked) {
        if (!activeStudents.some(a => a.id === id)) activeStudents.push(student);
    } else {
        if (activeStudents.length <= 1) {
            // Empêche de vider complètement la roue
            const cb = document.querySelector(`#roster-${id} input`);
            if (cb) cb.checked = true;
            return;
        }
        activeStudents = activeStudents.filter(a => a.id !== id);
    }
    const label = document.getElementById('roster-' + id);
    if (label) label.className = 'roster-item ' + (checked ? '' : 'inactive');
    saveActiveRoster();
    updateRosterCount();
    currentAngle = 0;
    drawWheel();
}

function toggleAllRoster(state) {
    if (!state && students.length <= 1) return;
    activeStudents = state ? [...students] : [];
    if (!state) activeStudents = [students[0]]; // garde au minimum 1
    renderRoster();
    saveActiveRoster();
    currentAngle = 0;
    drawWheel();
}

function saveActiveRoster() {
    localStorage.setItem('quiz_active_g' + groupId,
        JSON.stringify(activeStudents.map(s => s.prenom)));
}

function updateRosterCount() {
    document.getElementById('roster-count').textContent =
        `(${activeStudents.length}/${students.length})`;
}

function saveScores() {
    localStorage.setItem('quiz_scores_g' + groupId, JSON.stringify(scores));
}

/* ─────────── Roue ─────────── */
function drawWheel() {
    const cx = canvas.width / 2, cy = canvas.height / 2;
    const r  = Math.min(cx, cy) - 30;
    const n  = activeStudents.length;
    const seg = (2 * Math.PI) / n;

    ctx.clearRect(0, 0, canvas.width, canvas.height);

    if (n === 0) return;

    for (let i = 0; i < n; i++) {
        const a0 = currentAngle + i * seg, a1 = a0 + seg;
        ctx.beginPath(); ctx.moveTo(cx, cy);
        ctx.arc(cx, cy, r, a0, a1); ctx.closePath();
        ctx.fillStyle = COLORS[i % COLORS.length]; ctx.fill();
        ctx.strokeStyle = '#fff'; ctx.lineWidth = 2; ctx.stroke();

        ctx.save();
        ctx.translate(cx, cy); ctx.rotate(a0 + seg / 2);
        ctx.textAlign = 'right'; ctx.fillStyle = '#fff';
        ctx.font = 'bold 13px Arial, sans-serif';
        ctx.shadowColor = 'rgba(0,0,0,.45)'; ctx.shadowBlur = 4;
        ctx.fillText(activeStudents[i].prenom, r - 14, 5);
        ctx.restore();
    }

    ctx.beginPath(); ctx.arc(cx, cy, 22, 0, 2 * Math.PI);
    ctx.fillStyle = '#fff'; ctx.shadowColor = 'transparent'; ctx.fill();
    ctx.strokeStyle = '#dee2e6'; ctx.lineWidth = 3; ctx.stroke();

    ctx.beginPath();
    ctx.moveTo(cx, cy - r + 12);
    ctx.lineTo(cx - 14, cy - r - 20);
    ctx.lineTo(cx + 14, cy - r - 20);
    ctx.closePath();
    ctx.fillStyle = '#212529'; ctx.shadowColor = 'rgba(0,0,0,.3)';
    ctx.shadowBlur = 6; ctx.fill(); ctx.shadowBlur = 0;
}

function spin() {
    if (spinning) return;
    if (activeStudents.length === 0) return;
    spinning = true; spinBtn.disabled = true;
    document.getElementById('winner-banner').classList.add('d-none');

    const n = activeStudents.length, seg = (2 * Math.PI) / n;
    const winner = Math.floor(Math.random() * n);
    const wCenter = winner * seg + seg / 2;
    let partial = ((-Math.PI / 2 - currentAngle - wCenter) % (2 * Math.PI) + 2 * Math.PI) % (2 * Math.PI);

    startAngle  = currentAngle;
    targetAngle = currentAngle + (5 + Math.floor(Math.random() * 4)) * 2 * Math.PI + partial;
    startTime   = null;
    requestAnimationFrame(animate);
}

function easeOut(t) { return 1 - Math.pow(1 - t, 4); }

function animate(ts) {
    if (!startTime) startTime = ts;
    const t = Math.min((ts - startTime) / DURATION, 1);
    currentAngle = startAngle + (targetAngle - startAngle) * easeOut(t);
    drawWheel();
    if (t < 1) { requestAnimationFrame(animate); }
    else {
        currentAngle = targetAngle;
        spinning = false;
        showWinner();
    }
}

/* ─────────── Gagnant → Question ─────────── */
function showWinner() {
    const n    = activeStudents.length, seg = (2 * Math.PI) / n;
    const norm = ((-Math.PI / 2 - currentAngle) % (2 * Math.PI) + 2 * Math.PI) % (2 * Math.PI);
    const idx  = Math.floor(norm / seg) % n;

    currentStudent = activeStudents[idx];
    currentColor   = COLORS[idx % COLORS.length];

    const banner = document.getElementById('winner-banner');
    banner.style.background = currentColor;
    banner.textContent = '🎯 ' + currentStudent.prenom + ' — Question !';
    banner.classList.remove('d-none');

    setTimeout(() => showQuestion(), 900);
}

/* ─────────── Question ─────────── */
function showQuestion() {
    // Choisit une question aléatoire (évite les répétitions)
    let pool = ALL_QUESTIONS.filter(q => !askedIds.includes(q.id));
    if (pool.length === 0) { askedIds = []; pool = ALL_QUESTIONS; }

    const q = pool[Math.floor(Math.random() * pool.length)];
    askedIds.push(q.id);

    // Mélange les réponses (filtre les choix vides pour les questions Vrai/Faux)
    const choices = shuffle([
        { text: q.bonne_reponse, correct: true },
        { text: q.mauvaise_1,    correct: false },
        { text: q.mauvaise_2,    correct: false },
        { text: q.mauvaise_3,    correct: false },
    ].filter(c => c.text !== ''));

    document.getElementById('q-student-tag').textContent  = currentStudent.prenom;
    document.getElementById('q-student-tag').style.background = currentColor;
    document.getElementById('q-fiche').textContent         = '📖 ' + q.fiche_nom;
    document.getElementById('q-enonce').textContent        = q.enonce;
    document.getElementById('q-result').classList.add('d-none');
    document.getElementById('q-next-btn').classList.add('d-none');

    const choicesEl = document.getElementById('q-choices');
    choicesEl.innerHTML = choices.map((c, i) =>
        `<button class="q-btn" data-correct="${c.correct}" onclick="answerQuestion(this, ${c.correct})">${c.text}</button>`
    ).join('');

    document.getElementById('q-overlay').classList.remove('d-none');
}

function shuffle(arr) {
    for (let i = arr.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [arr[i], arr[j]] = [arr[j], arr[i]];
    }
    return arr;
}

function answerQuestion(btn, isCorrect) {
    document.querySelectorAll('.q-btn').forEach(b => b.disabled = true);

    btn.classList.add(isCorrect ? 'correct' : 'wrong');

    // Révèle toujours la bonne réponse (utile si mauvaise réponse)
    document.querySelectorAll('.q-btn').forEach(b => {
        if (b.dataset.correct === 'true' && b !== btn) b.classList.add('reveal');
    });

    const delta = isCorrect ? +1 : -1;
    scores[currentStudent.prenom] = (scores[currentStudent.prenom] || 0) + delta;
    saveScores();

    const resultEl = document.getElementById('q-result');
    if (isCorrect) {
        resultEl.className = 'q-result ok';
        resultEl.textContent = '✅ Bonne réponse ! +1 point pour ' + currentStudent.prenom;
    } else {
        resultEl.className = 'q-result ko';
        resultEl.textContent = '❌ Mauvaise réponse ! −1 point pour ' + currentStudent.prenom;
    }
    resultEl.classList.remove('d-none');
    document.getElementById('q-next-btn').classList.remove('d-none');

    updateScoreTable(currentStudent.prenom);
}

function closeQuestion() {
    document.getElementById('q-overlay').classList.add('d-none');
    document.getElementById('winner-banner').classList.add('d-none');
    spinBtn.disabled = false;
}

/* ─────────── Scores ─────────── */
const ANIMALS = [
    '🦁 Lion',
    '🦅 Aigle',
    '🐺 Loup',
    '🦊 Renard',
    '🐗 Sanglier',
    '🐇 Lapin',
    '🐓 Poulet',
    '🐛 Chenille',
    '🐀 Rat',
    '🪰 Mouche à merde',
];

function updateScoreTable(highlight = null) {
    const sorted = [...activeStudents].sort((a, b) => (scores[b.prenom] || 0) - (scores[a.prenom] || 0));
    const tbody  = document.querySelector('#scores-table tbody');
    // N'affiche que les élèves actifs dans la roue
    tbody.innerHTML = sorted.map((s, i) => {
        const pts    = scores[s.prenom] || 0;
        const animal = ANIMALS[Math.min(i, ANIMALS.length - 1)];
        const flash  = s.prenom === highlight ? 'score-row-flash fw-bold' : '';
        const color  = pts > 0 ? 'text-success' : pts < 0 ? 'text-danger' : '';
        return `<tr class="${flash}">
            <td class="text-muted small">${i + 1}</td>
            <td>${s.prenom} <span class="text-muted small">(${animal})</span></td>
            <td class="${color} fw-semibold">${pts >= 0 ? '+' : ''}${pts} pt${Math.abs(pts) !== 1 ? 's' : ''}</td>
        </tr>`;
    }).join('');
}
</script>

<?php require_once 'includes/footer.php'; ?>
