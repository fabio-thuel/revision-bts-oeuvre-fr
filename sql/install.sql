-- ============================================================
--  INSTALL COMPLET — base de données du quiz
--  Usage : mysql -u user -p mydb < install.sql
--  OU via Docker : renommer en 00_install.sql et retirer
--                  les autres fichiers .sql du dossier sql/
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS question;
DROP TABLE IF EXISTS fiche;
DROP TABLE IF EXISTS utilisateur;
DROP TABLE IF EXISTS groupe;
DROP TABLE IF EXISTS periode;
DROP TABLE IF EXISTS type;
DROP TABLE IF EXISTS couleur;

SET FOREIGN_KEY_CHECKS = 1;

-- ─────────────────────────────────────────
--  TABLES
-- ─────────────────────────────────────────

CREATE TABLE couleur (
    id           INT,
    nom          VARCHAR(254),
    code_couleur VARCHAR(50),
    PRIMARY KEY (id)
);

CREATE TABLE type (
    id  INT,
    nom VARCHAR(50),
    PRIMARY KEY (id)
);

CREATE TABLE periode (
    id         VARCHAR(50),
    nom        VARCHAR(50),
    date_debut DATE,
    date_fin   DATE,
    id_1       INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (id_1) REFERENCES couleur(id)
);

CREATE TABLE fiche (
    id          INT,
    nom         VARCHAR(254),
    description VARCHAR(254),
    auteur      VARCHAR(254),
    dates       DATE,
    id_1        VARCHAR(50) NOT NULL,
    id_2        INT         NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (id_1) REFERENCES periode(id),
    FOREIGN KEY (id_2) REFERENCES type(id)
);

CREATE TABLE groupe (
    id  INT,
    nom VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE utilisateur (
    id        INT AUTO_INCREMENT,
    prenom    VARCHAR(100) NOT NULL,
    id_groupe INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (id_groupe) REFERENCES groupe(id)
);

CREATE TABLE question (
    id           INT AUTO_INCREMENT,
    id_fiche     INT          NOT NULL,
    enonce       VARCHAR(500) NOT NULL,
    bonne_reponse VARCHAR(254) NOT NULL,
    mauvaise_1   VARCHAR(254) NOT NULL,
    mauvaise_2   VARCHAR(254) NOT NULL,
    mauvaise_3   VARCHAR(254) NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (id_fiche) REFERENCES fiche(id)
);

-- ─────────────────────────────────────────
--  COULEURS (liées aux périodes)
-- ─────────────────────────────────────────

INSERT INTO couleur (id, nom, code_couleur) VALUES
(1,  'Préhistoire',                 '#8D6E63'),
(2,  'Antiquité',                   '#C4A265'),
(3,  'Moyen Âge',                   '#7B68EE'),
(4,  'Renaissance',                 '#E8853A'),
(5,  'Classicisme',                 '#4A90D9'),
(6,  'Lumières',                    '#F0B429'),
(7,  'Révolution & Empire',         '#E84545'),
(8,  'Romantisme & Réalisme',       '#52B788'),
(9,  'Belle Époque & Modernisme',   '#E066A8'),
(10, 'Après-guerre',                '#5FA8D3'),
(11, 'Époque contemporaine',        '#6366f1');

-- ─────────────────────────────────────────
--  TYPES D'ŒUVRES
-- ─────────────────────────────────────────

INSERT INTO type (id, nom) VALUES
(1,  'Architecture'),
(2,  'Cinéma'),
(3,  'Littérature'),
(4,  'Musique'),
(5,  'Peinture'),
(6,  'Philosophie'),
(7,  'Photographie'),
(8,  'Sculpture'),
(9,  'Théâtre'),
(10, 'Autre');

-- ─────────────────────────────────────────
--  PÉRIODES
-- ─────────────────────────────────────────

INSERT INTO periode (id, nom, date_debut, date_fin, id_1) VALUES
('prehistoire',  'Préhistoire',                       NULL, NULL,  1),
('antiquite',    'Antiquité',                         NULL, NULL,  2),
('moyen-age',    'Moyen Âge',                         NULL, NULL,  3),
('renaissance',  'Renaissance',                       NULL, NULL,  4),
('classicisme',  'Classicisme (XVIIe)',                NULL, NULL,  5),
('lumieres',     'Lumières (XVIIIe)',                  NULL, NULL,  6),
('revolution',   'Révolution & Empire',                NULL, NULL,  7),
('romantisme',   'Romantisme & Réalisme',              NULL, NULL,  8),
('belle-epoque', 'Belle Époque & Modernisme',          NULL, NULL,  9),
('apres-guerre', 'Après-guerre & Trente Glorieuses',   NULL, NULL, 10),
('contemporain', 'Époque contemporaine',               NULL, NULL, 11);

-- ─────────────────────────────────────────
--  ŒUVRES (fiches)
-- ─────────────────────────────────────────

INSERT INTO fiche (id, nom, auteur, description, dates, id_1, id_2) VALUES
(1,  'La figuration animale dans les cartoons américains', 'Divers (Disney, Warner Bros…)', 'Les dessins animés comme Bugs Bunny, Mickey ou Tom & Jerry utilisent les animaux humanisés pour faire rire et transmettre des valeurs. L''animal devient un miroir de nos comportements humains.', '1940-01-01', 'apres-guerre', 2),
(2,  'Le Roman de Renart', 'Anonyme', 'Cycle médiéval où Renart, le goupil, rusé et trompeur, défie les puissants (souvent le lion). L''animal symbolise les vices et qualités humaines et sert à critiquer la société féodale.', '1180-01-01', 'moyen-age', 3),
(3,  'Dialogues de bêtes', 'Colette', 'Conversations entre son chien Toby et son chat Kiki-la-Doucette. Met en valeur la sensibilité animale et leur regard ironique sur l''homme.', '1904-01-01', 'belle-epoque', 3),
(4,  'La Métamorphose', 'Franz Kafka', 'Gregor Samsa se réveille transformé en insecte. L''animalité devient métaphore de l''exclusion sociale et du rejet familial et professionnel.', '1915-01-01', 'belle-epoque', 3),
(5,  'Princesse Mononoké', 'Hayao Miyazaki', 'Les esprits animaux et la nature s''opposent à la violence industrielle des hommes. L''animal incarne la force vitale et spirituelle de la nature.', '1997-01-01', 'contemporain', 2),
(6,  'La Terre', 'Émile Zola', 'Décrit la vie paysanne, où l''animal (le bœuf, le cheval) est outil de travail mais aussi compagnon. Montre la dépendance réciproque homme/animal dans le monde rural.', '1887-01-01', 'romantisme', 3),
(7,  'Cannibale', 'Didier Daeninckx', 'Des Kanaks racontent avoir été trompés et exhibés comme cannibales au côté d''animaux lors de l''Exposition coloniale. L''homme est réduit à l''état d''animal par le regard colonial.', '1998-01-01', 'contemporain', 3),
(8,  'Le Lion', 'Joseph Kessel', 'L''histoire d''une petite fille et de son lion apprivoisé en Afrique. L''amitié homme/animal, mais aussi la frontière fragile entre sauvagerie et domestication.', '1958-01-01', 'apres-guerre', 3),
(9,  'Croc-Blanc', 'Jack London', 'Le parcours d''un loup hybride, entre violence sauvage et apprivoisement par l''homme. Réflexion sur l''instinct animal face à la civilisation.', '1906-01-01', 'belle-epoque', 3),
(10, 'Flow', 'Gints Zilbalodis', 'Film d''animation où un chat solitaire navigue un monde englouti, accompagné d''autres animaux. Le chat devient un guide silencieux, symbole de résilience et de coopération interespèces.', '2024-01-01', 'contemporain', 2),
(11, 'Le Règne animal', 'Thomas Cailley', 'Des humains mutent en créatures hybrides animales dans une société en mutation. L''animalité devient métaphore de l''altérité, de la transformation et du lien familial.', '2023-01-01', 'contemporain', 2),
(12, 'Melancholia', 'Victor Hugo', 'Poème dénonçant le travail des enfants à l''ère industrielle. La machine dévore comme une bête, opposée à l''innocence enfantine.', '1853-01-01', 'romantisme', 3),
(13, 'Fresques de la grotte de Lascaux', 'Artistes préhistoriques (anonymes)', 'Peintures pariétales représentant aurochs, chevaux, cerfs et autres animaux préhistoriques. L''animalité est sacrée, source de vie, de spiritualité et de mémoire collective.', NULL, 'prehistoire', 5),
(14, 'La Ferme des animaux', 'George Orwell', 'Roman allégorique où les animaux se révoltent contre les humains, puis reproduisent les mêmes oppressions. L''animalité incarne la lutte sociale et la corruption du pouvoir.', '1945-01-01', 'apres-guerre', 3),
(15, 'Grizzly Man', 'Werner Herzog', 'Documentaire sur Timothy Treadwell, qui vivait parmi les grizzlys jusqu''à sa mort tragique. L''ours devient miroir de la nature sauvage, à la fois majestueuse et indomptable.', '2005-01-01', 'contemporain', 2),
(16, 'Fables', 'Jean de La Fontaine', 'Recueil de plus de 240 fables inspirées d''Ésope et de Phèdre. L''animal devient miroir de la société humaine : la ruse (le renard), la naïveté (l''agneau), la force (le lion).', '1668-01-01', 'classicisme', 3),
(17, 'Pourquoi les ânes nous font du bien', 'Isabelle Taubes', 'Article sur les bienfaits psychologiques et thérapeutiques de l''âne. L''âne comme médiateur du bien-être humain.', NULL, 'contemporain', 10),
(18, 'Voyage avec un âne dans les Cévennes', 'R.L. Stevenson', 'Récit de voyage où l''âne est un compagnon têtu mais attachant. L''animal incarne la patience, la lenteur et la proximité.', '1879-01-01', 'romantisme', 3),
(19, 'Antoinette dans les Cévennes', 'Caroline Vignal', 'Une femme en randonnée avec un âne dans un paysage naturel. L''âne comme compagnon de route, miroir des émotions humaines et symbole de liberté intérieure.', '2020-01-01', 'contemporain', 2),
(20, 'La sirène à travers les âges', 'Kiko Herrero', 'Étude sur l''évolution de cette créature hybride (femme/animal marin). La sirène est un animal imaginaire qui reflète nos fantasmes et nos peurs.', NULL, 'contemporain', 10),
(21, 'Le Bestiaire divin de Guillaume, clerc de Normandie', 'Guillaume le Clerc / éd. M.C. Hippeau', 'Compilation médiévale où chaque animal, réel ou imaginaire, symbolise une leçon religieuse. L''animal comme langage symbolique du divin.', '1210-01-01', 'moyen-age', 3),
(22, 'Sirène argentine', 'Ève Bertini', 'Illustration fantastique d''une sirène jouant de la musique sous l''eau. La sirène comme figure hybride entre animal et humain, révélatrice de notre imaginaire et de nos émotions.', '2025-01-01', 'contemporain', 5),
(23, 'Les Fleurs du mal — « Le Chat » (poème 34)', 'Charles Baudelaire', 'Poème lyrique où le chat est décrit comme un être mystérieux, sensuel et presque sacré. Le chat comme figure énigmatique, miroir du désir et de la beauté intérieure.', '1857-01-01', 'romantisme', 3),
(24, '« Dans la tête des chats » — Philosophie Magazine', 'Octave Lamargnac-Matheron', 'Article sur la perception, l''intelligence et les comportements des chats. Le chat comme être conscient, autonome et porteur d''une forme d''intelligence animale.', '2023-01-01', 'contemporain', 10),
(25, 'Le Chat blanc', 'Pierre Bonnard', 'Peinture humoristique où le chat occupe une place centrale, presque disproportionnée, dans un décor minimaliste. Le chat comme figure dominante et expressive.', '1894-01-01', 'belle-epoque', 5),
(26, 'Sans famille', 'Hector Malot', 'Roman sur les aventures d''un enfant accompagné d''animaux dressés dans un spectacle ambulant. L''animal comme compagnon affectif et partenaire de survie dans une vie nomade.', '1878-01-01', 'romantisme', 3),
(27, 'Les Mémoires d''un dompteur', 'François Bidel', 'Récit autobiographique sur le travail avec les fauves dans le monde du cirque. L''animal comme figure sauvage à dompter, entre fascination, maîtrise et mise en scène.', '1888-01-01', 'romantisme', 3),
(28, 'Affiche « Monsieur Charles avec ses merveilleux lions habillés »', 'Ch. Krone et fils', 'Affiche publicitaire montrant des lions costumés dans un spectacle. L''animal comme objet du spectacle, humanisé et détourné pour divertir le public.', NULL, 'belle-epoque', 10),
(29, 'L''animal et son biographe (3e partie)', 'Stéphanie Hochet', 'Essai contemporain qui interroge la manière dont les écrivains racontent la vie des animaux. L''animal comme sujet digne de mémoire, dont la biographie révèle une singularité propre.', '2020-01-01', 'contemporain', 3),
(30, 'Les Contes du chat perché', 'Marcel Aymé', 'Recueil de récits pour enfants où deux petites filles dialoguent avec des animaux qui parlent. L''animal comme figure familière et complice, humanisé pour transmettre une morale.', '1934-01-01', 'belle-epoque', 3),
(31, 'Le Marché aux chevaux', 'Rosa Bonheur', 'Grande toile réaliste représentant la vente de chevaux à Paris, saisissant la puissance et la nervosité des animaux au milieu des hommes. L''animal comme force brute et majestueuse.', '1853-01-01', 'romantisme', 5),
(32, 'Les Contemplations — « Mélancholia »', 'Victor Hugo', 'Poème dénonçant la souffrance des chevaux de trait, écrasés par le travail et la brutalité humaine. L''animal comme victime de l''exploitation, miroir de l''injustice sociale.', '1856-01-01', 'romantisme', 3),
(33, 'Articles bêtes — Dictionnaire philosophique', 'Voltaire', 'Voltaire s''interroge sur la condition animale et la frontière entre l''homme et la bête. L''animal comme être sensible, dont la souffrance oblige à repenser la morale humaine.', '1764-01-01', 'lumieres', 6),
(34, 'Croire aux fauves', 'Nastassja Martin', 'Récit autour des fauves, mettant en avant la fascination et la peur qu''ils inspirent. L''animal comme incarnation du sauvage, force indomptable qui confronte l''homme à ses limites.', '2019-01-01', 'contemporain', 3),
(35, 'Peintures des grottes de Chauvet', 'Artistes préhistoriques (anonymes)', 'Représentations pariétales de lions, chevaux, bisons et autres animaux tracés avec une maîtrise étonnante (~36 000 av. J.-C.). L''animal comme figure sacrée au cœur des premières formes d''art.', NULL, 'prehistoire', 5),
(36, 'Chien et renard', 'Bruno Andreas Liljefors', 'Peinture naturaliste montrant la tension entre un chien et un renard dans un paysage nordique. L''animal comme acteur d''une scène de prédation, inscrit dans la nature et ses lois.', '1885-01-01', 'romantisme', 5),
(37, 'La grande Ourse', 'Maêlys Adhémar', 'Texte où l''animal mythique de la constellation devient métaphore poétique et récit initiatique. L''animal comme figure cosmique et imaginaire, reliant l''humain au ciel et au mythe.', NULL, 'contemporain', 3),
(38, 'Un animal doué de raison', 'Robert Merle', 'Roman de science-fiction où des dauphins communiquent et raisonnent avec les hommes. L''animal comme intelligence autre, qui remet en cause la suprématie humaine.', '1965-01-01', 'apres-guerre', 3),
(39, 'Le Pigeon', 'Patrick Süskind', 'Nouvelle où un homme voit sa vie bouleversée par la présence d''un pigeon devant sa porte. L''animal comme révélateur existentiel, déclencheur d''angoisse et miroir des fragilités humaines.', '1987-01-01', 'contemporain', 3),
(40, 'Les Animaux dénaturés', 'Vercors', 'Roman philosophique sur la frontière entre l''homme et l''animal, à travers la découverte d''une espèce intermédiaire. L''animal comme question ontologique au centre du débat sur l''humanité.', '1952-01-01', 'apres-guerre', 3),
(41, 'Le Coq', 'Marc Chagall', 'Peinture représentant un coq flamboyant, animal récurrent dans son œuvre. Symbole de fierté, d''identité et de puissance. L''animal comme emblème porteur de valeurs collectives.', '1952-01-01', 'apres-guerre', 5),
(42, '« Avec ou sans viande ? Du végétarisme au régime paléolithique »', 'Laure Belhassen / Eugénie Suner', 'Entretien avec une diététicienne-nutritionniste sur les différents régimes alimentaires et leurs implications pour la santé et la société. L''animal comme enjeu alimentaire et éthique.', NULL, 'contemporain', 10),
(43, '« À propos du végétarisme »', 'Élisée Reclus', 'Le géographe et penseur défend le végétarisme comme un choix moral fondé sur le respect des animaux. L''animal comme être sensible appelant à une réflexion éthique.', '1901-01-01', 'belle-epoque', 6),
(44, 'Hure de sanglier en églantine — Le Cuisinier parisien', 'Marie-Antoine Carême', 'Description et illustration d''un plat sophistiqué de haute cuisine mettant en scène une tête de sanglier décorée artistiquement. L''animal comme objet gastronomique et esthétique.', '1828-01-01', 'romantisme', 10),
(45, 'Les Essais — « Apologie de Raymond Sebond »', 'Michel de Montaigne', 'Montaigne remet en question la supériorité de l''homme sur l''animal et souligne les ressemblances entre leurs comportements et capacités. L''animal comme miroir de l''homme.', '1572-01-01', 'renaissance', 6),
(46, 'L''Animal que donc je suis', 'Jacques Derrida', 'Derrida critique la réduction historique des animaux à une catégorie inférieure et interroge la frontière entre humanité et animalité. L''animal comme sujet philosophique révélant nos limites.', '2006-01-01', 'contemporain', 6),
(47, 'Le Jardin des délices — panneau de l''Enfer', 'Hieronymus Bosch', 'Peinture représentant un univers infernal peuplé de créatures hybrides et d''animaux symboliques participant aux supplices humains. L''animal comme figure fantastique associée aux peurs.', '1515-01-01', 'renaissance', 5),
(48, '« Le Chien et son image »', 'Ésope', 'Fable où un chien perd son morceau de viande en voulant saisir son reflet dans l''eau. L''animal comme personnage moral illustrant la critique de l''avidité et de la cupidité.', NULL, 'antiquite', 3),
(49, '« Le Chien qui lâche sa proie pour l''ombre »', 'Jean de La Fontaine', 'Adaptation d''Ésope où un chien perd sa proie en voulant attraper son reflet dans l''eau. L''animal comme instrument moral dénonçant l''illusion et la convoitise humaines.', '1668-01-01', 'classicisme', 3),
(50, 'Les Oies cendrées', 'Konrad Lorenz', 'Récit scientifique et personnel sur l''observation du comportement des oies, révélant leur intelligence et leurs relations sociales. L''animal comme être intelligent et social.', '1988-01-01', 'contemporain', 10),
(51, '« Deux têtes physiognomoniques inspirées par le cheval »', 'Charles Le Brun', 'Étude graphique comparant les traits du visage humain et animal pour montrer les correspondances entre physionomie et caractère. L''animal comme modèle d''analyse du visage humain.', '1671-01-01', 'classicisme', 5),
(52, 'Comme une bête', 'Joy Sorman', 'Roman sur l''obsession d''un apprenti boucher fasciné par la viande et la transformation des animaux en nourriture. L''animal comme corps exploité, révélant la violence de la consommation.', '2012-01-01', 'contemporain', 3),
(53, 'L''Intelligence de l''animal', 'Jacques Vauclair', 'Essai scientifique montrant les capacités cognitives de nombreuses espèces animales. L''animal comme être pensant, capable d''apprentissage et de raisonnement, remettant en cause la suprématie humaine.', '2017-01-01', 'contemporain', 10),
(54, 'Le Bœuf écorché', 'Rembrandt', 'Peinture représentant la carcasse d''un bœuf suspendue après l''abattage, dans une scène à la fois réaliste et saisissante. L''animal comme corps sacrifié, rappelant la violence de l''abattage.', '1655-01-01', 'classicisme', 5),
(55, '« La Foire aux chats à Ypres »', 'Adolphe Dinaux', 'Texte décrivant une fête traditionnelle où des chats étaient jetés du haut d''une tour, pratique aujourd''hui disparue. L''animal comme victime de traditions mêlant spectacle et cruauté.', '1847-01-01', 'romantisme', 3),
(56, 'Bouvard et Pécuchet', 'Gustave Flaubert', 'Roman satirique dans lequel deux personnages accumulent des savoirs sans vraiment les comprendre, y compris sur les animaux. L''animal comme objet de savoir mal maîtrisé, révélant la naïveté humaine.', '1881-01-01', 'romantisme', 3),
(57, 'Alice au pays des merveilles', 'Lewis Carroll', 'Roman où Alice rencontre des animaux parlants et fantastiques (le Lapin blanc, la Chenille, le Chat du Cheshire…). L''animal imaginaire comme projection des peurs et désirs de l''homme.', '1865-01-01', 'romantisme', 3);

-- ─────────────────────────────────────────
--  GROUPES & ÉLÈVES
--  Personnalisez les prénoms selon vos classes
-- ─────────────────────────────────────────

INSERT INTO groupe (id, nom) VALUES
(1, 'Groupe 1'),
(2, 'Groupe 2');

-- Groupe 1
INSERT INTO utilisateur (prenom, id_groupe) VALUES
('Eddy',   1),
('Erwan',  1),
('Jule',   1),
('Kilian', 1),
('Pierre', 1),
('Rita',   1),
('Ronan',  1),
('Sami',   1),
('Thomas', 1),
('Timéo',  1);

-- Groupe 2
INSERT INTO utilisateur (prenom, id_groupe) VALUES
('Benjamin', 2),
('Celian',   2),
('Chloe',    2),
('Dimitri',  2),
('Eliot',    2),
('Fabio',    2),
('Marie',    2),
('Quentin',  2),
('Thomas',   2),
('Tom',      2);

-- ─────────────────────────────────────────
--  QUESTIONS QCM (5 par œuvre — 285 au total)
-- ─────────────────────────────────────────

INSERT INTO question (id_fiche, enonce, bonne_reponse, mauvaise_1, mauvaise_2, mauvaise_3) VALUES

-- ── 1. La figuration animale dans les cartoons américains ──
(1, 'Qui est à l''origine de La figuration animale dans les cartoons américains ?', 'Divers (Disney, Warner Bros…)', 'Jean de La Fontaine', 'George Orwell', 'Jack London'),
(1, 'À quel type d''œuvre appartient La figuration animale dans les cartoons américains ?', 'Cinéma', 'Littérature', 'Peinture', 'Philosophie'),
(1, 'À quelle période appartient La figuration animale dans les cartoons américains ?', 'Après-guerre & Trente Glorieuses', 'Belle Époque & Modernisme', 'Époque contemporaine', 'Romantisme & Réalisme'),
(1, 'En quelle année La figuration animale dans les cartoons américains a-t-elle été créée ?', '1940', '1928', '1955', '1968'),
(1, 'Quel trio de personnages de cartoons est cité dans cette œuvre ?', 'Bugs Bunny, Mickey, Tom & Jerry', 'Simba, Bambi, Dumbo', 'Donald, Dingo, Pluto', 'Woody Woodpecker, Popeye, Betty Boop'),

-- ── 2. Le Roman de Renart ──
(2, 'Qui a écrit Le Roman de Renart ?', 'Anonyme', 'Jean de La Fontaine', 'Ésope', 'Guillaume le Clerc'),
(2, 'À quel type d''œuvre appartient Le Roman de Renart ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(2, 'À quelle période appartient Le Roman de Renart ?', 'Moyen Âge', 'Antiquité', 'Renaissance', 'Classicisme'),
(2, 'En quelle année Le Roman de Renart a-t-il été écrit ?', '1180', '1210', '1100', '1350'),
(2, 'Quel animal est le personnage principal du Roman de Renart ?', 'Le goupil (renard)', 'Le lion', 'Le loup', 'L''ours'),

-- ── 3. Dialogues de bêtes ──
(3, 'Qui a écrit Dialogues de bêtes ?', 'Colette', 'Gustave Flaubert', 'Émile Zola', 'Victor Hugo'),
(3, 'À quel type d''œuvre appartient Dialogues de bêtes ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(3, 'À quelle période appartient Dialogues de bêtes ?', 'Belle Époque & Modernisme', 'Romantisme & Réalisme', 'Après-guerre', 'Classicisme'),
(3, 'En quelle année Dialogues de bêtes a-t-il été publié ?', '1904', '1887', '1921', '1895'),
(3, 'Quels animaux dialoguent dans l''œuvre de Colette ?', 'Un chien (Toby) et un chat (Kiki)', 'Un cheval et un âne', 'Un lion et un tigre', 'Un renard et un loup'),

-- ── 4. La Métamorphose ──
(4, 'Qui a écrit La Métamorphose ?', 'Franz Kafka', 'Thomas Mann', 'Stefan Zweig', 'Robert Musil'),
(4, 'À quel type d''œuvre appartient La Métamorphose ?', 'Littérature', 'Cinéma', 'Philosophie', 'Peinture'),
(4, 'À quelle période appartient La Métamorphose ?', 'Belle Époque & Modernisme', 'Romantisme & Réalisme', 'Après-guerre', 'Époque contemporaine'),
(4, 'En quelle année La Métamorphose a-t-elle été publiée ?', '1915', '1912', '1922', '1905'),
(4, 'En quel animal Gregor Samsa se retrouve-t-il transformé ?', 'Un insecte', 'Un cheval', 'Un oiseau', 'Un poisson'),

-- ── 5. Princesse Mononoké ──
(5, 'Qui a réalisé Princesse Mononoké ?', 'Hayao Miyazaki', 'Isao Takahata', 'Makoto Shinkai', 'Satoshi Kon'),
(5, 'À quel type d''œuvre appartient Princesse Mononoké ?', 'Cinéma', 'Littérature', 'Peinture', 'Musique'),
(5, 'À quelle période appartient Princesse Mononoké ?', 'Époque contemporaine', 'Après-guerre & Trente Glorieuses', 'Belle Époque', 'Romantisme'),
(5, 'En quelle année Princesse Mononoké est-il sorti ?', '1997', '1988', '2001', '1984'),
(5, 'Quel thème central développe Princesse Mononoké ?', 'L''opposition homme/nature', 'La révolution industrielle', 'La conquête spatiale', 'Les guerres coloniales'),

-- ── 6. La Terre ──
(6, 'Qui a écrit La Terre ?', 'Émile Zola', 'Gustave Flaubert', 'Guy de Maupassant', 'Honoré de Balzac'),
(6, 'À quel type d''œuvre appartient La Terre ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(6, 'À quelle période appartient La Terre ?', 'Romantisme & Réalisme', 'Belle Époque', 'Lumières', 'Classicisme'),
(6, 'En quelle année La Terre a-t-elle été publiée ?', '1887', '1881', '1892', '1876'),
(6, 'Quels animaux sont outil de travail et compagnon dans La Terre de Zola ?', 'Le bœuf et le cheval', 'Le chien et le chat', 'L''âne et le mouton', 'La vache et le cochon'),

-- ── 7. Cannibale ──
(7, 'Qui a écrit Cannibale ?', 'Didier Daeninckx', 'Patrick Modiano', 'Jean-Marie Le Clézio', 'Michel Houellebecq'),
(7, 'À quel type d''œuvre appartient Cannibale ?', 'Littérature', 'Cinéma', 'Philosophie', 'Autre'),
(7, 'À quelle période appartient Cannibale ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(7, 'En quelle année Cannibale a-t-il été publié ?', '1998', '1985', '2003', '1992'),
(7, 'Lors de quel événement les Kanaks sont-ils exhibés dans Cannibale ?', 'L''Exposition coloniale', 'La Foire du Trône', 'L''Exposition universelle de 1889', 'Les Jeux olympiques de 1900'),

-- ── 8. Le Lion ──
(8, 'Qui a écrit Le Lion ?', 'Joseph Kessel', 'Albert Camus', 'Jean-Paul Sartre', 'Romain Gary'),
(8, 'À quel type d''œuvre appartient Le Lion ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(8, 'À quelle période appartient Le Lion ?', 'Après-guerre & Trente Glorieuses', 'Belle Époque', 'Romantisme', 'Époque contemporaine'),
(8, 'En quelle année Le Lion a-t-il été publié ?', '1958', '1945', '1965', '1952'),
(8, 'Où se déroule l''histoire du Lion de Joseph Kessel ?', 'En Afrique', 'En Inde', 'En Amazonie', 'Au Canada'),

-- ── 9. Croc-Blanc ──
(9, 'Qui a écrit Croc-Blanc ?', 'Jack London', 'Rudyard Kipling', 'Ernest Hemingway', 'Mark Twain'),
(9, 'À quel type d''œuvre appartient Croc-Blanc ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(9, 'À quelle période appartient Croc-Blanc ?', 'Belle Époque & Modernisme', 'Romantisme & Réalisme', 'Après-guerre', 'Époque contemporaine'),
(9, 'En quelle année Croc-Blanc a-t-il été publié ?', '1906', '1894', '1920', '1910'),
(9, 'Quel animal est le personnage principal de Croc-Blanc ?', 'Un loup hybride', 'Un chien', 'Un ours', 'Un renard'),

-- ── 10. Flow ──
(10, 'Qui a réalisé Flow ?', 'Gints Zilbalodis', 'Hayao Miyazaki', 'Thomas Cailley', 'Werner Herzog'),
(10, 'À quel type d''œuvre appartient Flow ?', 'Cinéma', 'Littérature', 'Peinture', 'Musique'),
(10, 'À quelle période appartient Flow ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(10, 'En quelle année Flow est-il sorti ?', '2024', '2019', '2022', '2017'),
(10, 'Quel animal est le guide silencieux dans Flow ?', 'Un chat', 'Un chien', 'Un lapin', 'Un renard'),

-- ── 11. Le Règne animal ──
(11, 'Qui a réalisé Le Règne animal ?', 'Thomas Cailley', 'Bertrand Bonello', 'Leos Carax', 'Claire Denis'),
(11, 'À quel type d''œuvre appartient Le Règne animal ?', 'Cinéma', 'Littérature', 'Philosophie', 'Peinture'),
(11, 'À quelle période appartient Le Règne animal ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(11, 'En quelle année Le Règne animal est-il sorti ?', '2023', '2018', '2020', '2015'),
(11, 'Que se passe-t-il dans Le Règne animal de Cailley ?', 'Des humains mutent en créatures hybrides animales', 'Des animaux apprennent à parler', 'Des robots remplacent les animaux', 'Des animaux envahissent les villes'),

-- ── 12. Melancholia (Hugo, 1853) ──
(12, 'Qui a écrit Melancholia (1853) ?', 'Victor Hugo', 'Alfred de Musset', 'Alphonse de Lamartine', 'Théophile Gautier'),
(12, 'À quel type d''œuvre appartient Melancholia de Victor Hugo ?', 'Littérature', 'Peinture', 'Cinéma', 'Philosophie'),
(12, 'À quelle période appartient Melancholia de Victor Hugo ?', 'Romantisme & Réalisme', 'Classicisme', 'Belle Époque', 'Lumières'),
(12, 'En quelle année Melancholia de Victor Hugo a-t-il été publié ?', '1853', '1862', '1840', '1869'),
(12, 'Que dénonce Victor Hugo dans Melancholia (1853) ?', 'Le travail des enfants à l''ère industrielle', 'La guerre franco-prussienne', 'L''esclavage colonial', 'La misère des paysans'),

-- ── 13. Fresques de la grotte de Lascaux ──
(13, 'Qui a réalisé les fresques de la grotte de Lascaux ?', 'Artistes préhistoriques (anonymes)', 'Artistes de la Renaissance', 'Moines copistes médiévaux', 'Artistes de la Grèce antique'),
(13, 'À quel type d''œuvre appartiennent les fresques de Lascaux ?', 'Peinture', 'Sculpture', 'Architecture', 'Littérature'),
(13, 'À quelle période appartiennent les fresques de Lascaux ?', 'Préhistoire', 'Antiquité', 'Moyen Âge', 'Renaissance'),
(13, 'Autour de quelle date les fresques de Lascaux ont-elles été réalisées ?', 'Environ 17 000 av. J.-C.', 'Environ 3 000 av. J.-C.', 'Environ 500 av. J.-C.', '1er siècle ap. J.-C.'),
(13, 'Quels animaux représente-t-on principalement à Lascaux ?', 'Aurochs, chevaux et cerfs', 'Lions, tigres et panthères', 'Mammouths et rhinocéros', 'Oiseaux et poissons'),

-- ── 14. La Ferme des animaux ──
(14, 'Qui a écrit La Ferme des animaux ?', 'George Orwell', 'Aldous Huxley', 'H.G. Wells', 'Evelyn Waugh'),
(14, 'À quel type d''œuvre appartient La Ferme des animaux ?', 'Littérature', 'Cinéma', 'Philosophie', 'Peinture'),
(14, 'À quelle période appartient La Ferme des animaux ?', 'Après-guerre & Trente Glorieuses', 'Belle Époque', 'Époque contemporaine', 'Romantisme'),
(14, 'En quelle année La Ferme des animaux a-t-elle été publiée ?', '1945', '1932', '1949', '1938'),
(14, 'Quelle maxime résume la fin de La Ferme des animaux ?', 'Certains animaux sont plus égaux que d''autres', 'La liberté ou la mort', 'Les animaux au pouvoir', 'Travail et liberté pour tous'),

-- ── 15. Grizzly Man ──
(15, 'Qui a réalisé Grizzly Man ?', 'Werner Herzog', 'Michael Moore', 'Errol Morris', 'Morgan Spurlock'),
(15, 'À quel type d''œuvre appartient Grizzly Man ?', 'Cinéma', 'Littérature', 'Philosophie', 'Peinture'),
(15, 'À quelle période appartient Grizzly Man ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(15, 'En quelle année Grizzly Man est-il sorti ?', '2005', '1999', '2010', '2002'),
(15, 'De qui parle le documentaire Grizzly Man ?', 'De Timothy Treadwell, qui vivait parmi les grizzlys', 'D''un photographe animalier en Alaska', 'D''un naturaliste étudiant les ours polaires', 'De Steve Irwin et ses crocodiles'),

-- ── 16. Fables ──
(16, 'Qui a écrit les Fables ?', 'Jean de La Fontaine', 'Ésope', 'Phèdre', 'Charles Perrault'),
(16, 'À quel type d''œuvre appartiennent les Fables ?', 'Littérature', 'Cinéma', 'Philosophie', 'Peinture'),
(16, 'À quelle période appartiennent les Fables de La Fontaine ?', 'Classicisme (XVIIe)', 'Renaissance', 'Lumières', 'Romantisme'),
(16, 'En quelle année les Fables de La Fontaine ont-elles été publiées ?', '1668', '1580', '1700', '1640'),
(16, 'Qui a inspiré les Fables de La Fontaine ?', 'Ésope et Phèdre', 'Homère et Virgile', 'Dante et Pétrarque', 'Ovide et Lucrèce'),

-- ── 17. Pourquoi les ânes nous font du bien ──
(17, 'Qui a écrit Pourquoi les ânes nous font du bien ?', 'Isabelle Taubes', 'Isabelle Adjani', 'Isabelle Carré', 'Isabelle Huppert'),
(17, 'À quel type d''œuvre appartient Pourquoi les ânes nous font du bien ?', 'Autre', 'Littérature', 'Cinéma', 'Peinture'),
(17, 'À quelle période appartient Pourquoi les ânes nous font du bien ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(17, 'Quel est le thème central de cet article ?', 'Les bienfaits thérapeutiques de l''âne', 'L''histoire de l''âne dans l''art', 'La protection des espèces menacées', 'Les recettes à base d''âne'),
(17, 'Comment l''âne est-il présenté dans cet article ?', 'Comme médiateur du bien-être humain', 'Comme animal dangereux', 'Comme symbole de bêtise', 'Comme animal de compétition'),

-- ── 18. Voyage avec un âne dans les Cévennes ──
(18, 'Qui a écrit Voyage avec un âne dans les Cévennes ?', 'R.L. Stevenson', 'Gustave Flaubert', 'Guy de Maupassant', 'Émile Zola'),
(18, 'À quel type d''œuvre appartient ce récit de Stevenson ?', 'Littérature', 'Cinéma', 'Peinture', 'Musique'),
(18, 'À quelle période appartient Voyage avec un âne dans les Cévennes ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Lumières'),
(18, 'En quelle année Voyage avec un âne dans les Cévennes a-t-il été publié ?', '1879', '1872', '1888', '1865'),
(18, 'Quel caractère Stevenson attribue-t-il à son âne ?', 'Têtu mais attachant', 'Docile et rapide', 'Paresseux et inutile', 'Sauvage et agressif'),

-- ── 19. Antoinette dans les Cévennes ──
(19, 'Qui a réalisé Antoinette dans les Cévennes ?', 'Caroline Vignal', 'Valérie Donzelli', 'Agnès Varda', 'Mia Hansen-Løve'),
(19, 'À quel type d''œuvre appartient Antoinette dans les Cévennes ?', 'Cinéma', 'Littérature', 'Peinture', 'Philosophie'),
(19, 'À quelle période appartient Antoinette dans les Cévennes ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(19, 'En quelle année Antoinette dans les Cévennes est-il sorti ?', '2020', '2016', '2023', '2018'),
(19, 'Quel animal accompagne Antoinette dans sa randonnée ?', 'Un âne', 'Un cheval', 'Un chien', 'Un mouton'),

-- ── 20. La sirène à travers les âges ──
(20, 'Qui a écrit La sirène à travers les âges ?', 'Kiko Herrero', 'Laure Murat', 'Françoise Héritier', 'Anne Dufourmantelle'),
(20, 'À quel type d''œuvre appartient La sirène à travers les âges ?', 'Autre', 'Littérature', 'Cinéma', 'Peinture'),
(20, 'À quelle période appartient La sirène à travers les âges ?', 'Époque contemporaine', 'Belle Époque', 'Après-guerre', 'Romantisme'),
(20, 'Qu''est-ce que la sirène selon cette étude ?', 'Une créature hybride femme/animal marin', 'Un personnage exclusivement masculin', 'Un démon des abysses', 'Un symbole exclusivement japonais'),
(20, 'Que reflète la figure de la sirène selon Kiko Herrero ?', 'Nos fantasmes et nos peurs', 'Notre rapport à la gastronomie', 'Notre vision de l''océan', 'Notre culture sportive'),

-- ── 21. Le Bestiaire divin de Guillaume ──
(21, 'Qui a écrit Le Bestiaire divin de Guillaume, clerc de Normandie ?', 'Guillaume le Clerc', 'Chrétien de Troyes', 'Jean de Meung', 'Thomas de Cantimpré'),
(21, 'À quel type d''œuvre appartient Le Bestiaire divin ?', 'Littérature', 'Peinture', 'Architecture', 'Philosophie'),
(21, 'À quelle période appartient Le Bestiaire divin ?', 'Moyen Âge', 'Antiquité', 'Renaissance', 'Classicisme'),
(21, 'En quelle année Le Bestiaire divin a-t-il été rédigé ?', '1210', '1180', '1250', '1150'),
(21, 'À quoi sert chaque animal dans Le Bestiaire divin ?', 'À symboliser une leçon religieuse', 'À illustrer une recette culinaire', 'À décrire des techniques agricoles', 'À raconter des batailles épiques'),

-- ── 22. Sirène argentine ──
(22, 'Qui a réalisé Sirène argentine ?', 'Ève Bertini', 'Ève Arditi', 'Ève Ruggieri', 'Ève Angeli'),
(22, 'À quel type d''œuvre appartient Sirène argentine ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(22, 'À quelle période appartient Sirène argentine ?', 'Époque contemporaine', 'Belle Époque', 'Après-guerre', 'Romantisme'),
(22, 'En quelle année Sirène argentine a-t-elle été réalisée ?', '2025', '2020', '2018', '2023'),
(22, 'Que représente la Sirène argentine d''Ève Bertini ?', 'Une sirène jouant de la musique sous l''eau', 'Une sirène combattant un monstre marin', 'Une sirène sur un rocher', 'Une sirène dans les airs'),

-- ── 23. Les Fleurs du mal — Le Chat ──
(23, 'Qui a écrit Les Fleurs du mal — Le Chat ?', 'Charles Baudelaire', 'Arthur Rimbaud', 'Paul Verlaine', 'Stéphane Mallarmé'),
(23, 'À quel type d''œuvre appartient ce poème ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(23, 'À quelle période appartiennent Les Fleurs du mal ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Lumières'),
(23, 'En quelle année Les Fleurs du mal ont-elles été publiées ?', '1857', '1869', '1844', '1875'),
(23, 'Comment Baudelaire décrit-il le chat dans ce poème ?', 'Comme un être mystérieux, sensuel et presque sacré', 'Comme un animal craintif et solitaire', 'Comme un prédateur cruel', 'Comme un simple animal domestique'),

-- ── 24. Dans la tête des chats ──
(24, 'Qui a écrit l''article « Dans la tête des chats » ?', 'Octave Lamargnac-Matheron', 'Octave Mirbeau', 'Octave Uzanne', 'Octave Feuillet'),
(24, 'À quel type d''œuvre appartient « Dans la tête des chats » ?', 'Autre', 'Littérature', 'Cinéma', 'Peinture'),
(24, 'À quelle période appartient « Dans la tête des chats » ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(24, 'En quelle année cet article de Philosophie Magazine a-t-il été publié ?', '2023', '2018', '2015', '2020'),
(24, 'Quelle image du chat ressort de cet article ?', 'Un être conscient et autonome', 'Un animal purement instinctif', 'Un être incapable d''apprentissage', 'Un animal sans mémoire'),

-- ── 25. Le Chat blanc ──
(25, 'Qui a peint Le Chat blanc ?', 'Pierre Bonnard', 'Henri Matisse', 'Paul Gauguin', 'Maurice Denis'),
(25, 'À quel type d''œuvre appartient Le Chat blanc ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(25, 'À quelle période appartient Le Chat blanc de Bonnard ?', 'Belle Époque & Modernisme', 'Romantisme', 'Classicisme', 'Époque contemporaine'),
(25, 'En quelle année Le Chat blanc a-t-il été peint ?', '1894', '1905', '1882', '1911'),
(25, 'Comment le chat est-il représenté dans Le Chat blanc de Bonnard ?', 'Il occupe une place centrale et disproportionnée', 'Il est représenté à l''arrière-plan', 'Il est peint de façon abstraite', 'Il est absent du tableau'),

-- ── 26. Sans famille ──
(26, 'Qui a écrit Sans famille ?', 'Hector Malot', 'Jules Verne', 'Alexandre Dumas', 'Victor Hugo'),
(26, 'À quel type d''œuvre appartient Sans famille ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(26, 'À quelle période appartient Sans famille ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Après-guerre'),
(26, 'En quelle année Sans famille a-t-il été publié ?', '1878', '1865', '1887', '1852'),
(26, 'Quel rôle jouent les animaux dans Sans famille ?', 'Compagnons affectifs et partenaires de survie', 'Ennemis à combattre', 'Simples décors de l''histoire', 'Animaux savants de cirque'),

-- ── 27. Les Mémoires d''un dompteur ──
(27, 'Qui a écrit Les Mémoires d''un dompteur ?', 'François Bidel', 'François Coppée', 'François Mauriac', 'François Villon'),
(27, 'À quel type d''œuvre appartiennent Les Mémoires d''un dompteur ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(27, 'À quelle période appartiennent Les Mémoires d''un dompteur ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Lumières'),
(27, 'En quelle année Les Mémoires d''un dompteur ont-ils été publiés ?', '1888', '1875', '1899', '1863'),
(27, 'Dans quel univers se déroule le récit de Bidel ?', 'Le monde du cirque', 'La savane africaine', 'La forêt amazonienne', 'Les zoos européens'),

-- ── 28. Affiche Monsieur Charles ──
(28, 'Qui a créé l''affiche « Monsieur Charles avec ses merveilleux lions habillés » ?', 'Ch. Krone et fils', 'Ch. Zidler et fils', 'Ch. Garnier et fils', 'Ch. Pathé et fils'),
(28, 'À quel type d''œuvre appartient cette affiche ?', 'Autre', 'Littérature', 'Cinéma', 'Peinture'),
(28, 'À quelle période appartient cette affiche de cirque ?', 'Belle Époque & Modernisme', 'Romantisme', 'Après-guerre', 'Époque contemporaine'),
(28, 'Quel animal apparaît sur cette affiche de cirque ?', 'Des lions costumés', 'Des tigres dressés', 'Des éléphants habillés', 'Des ours dansants'),
(28, 'Quel est le propos principal de cette affiche ?', 'Humaniser l''animal pour divertir le public', 'Dénoncer la maltraitance animale', 'Promouvoir la protection des fauves', 'Vanter les mérites du domptage'),

-- ── 29. L''animal et son biographe ──
(29, 'Qui a écrit L''animal et son biographe ?', 'Stéphanie Hochet', 'Stéphanie Janicot', 'Stéphanie Benson', 'Stéphanie Dupont'),
(29, 'À quel type d''œuvre appartient L''animal et son biographe ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(29, 'À quelle période appartient L''animal et son biographe ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(29, 'En quelle année L''animal et son biographe a-t-il été publié ?', '2020', '2015', '2018', '2012'),
(29, 'Que questionne Stéphanie Hochet dans cet essai ?', 'La manière dont les écrivains racontent la vie des animaux', 'L''intelligence des animaux en captivité', 'Les techniques vétérinaires modernes', 'Le droit des animaux'),

-- ── 30. Les Contes du chat perché ──
(30, 'Qui a écrit Les Contes du chat perché ?', 'Marcel Aymé', 'Henri Pourrat', 'Jean Giono', 'Marcel Pagnol'),
(30, 'À quel type d''œuvre appartiennent Les Contes du chat perché ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(30, 'À quelle période appartiennent Les Contes du chat perché ?', 'Belle Époque & Modernisme', 'Romantisme', 'Après-guerre', 'Classicisme'),
(30, 'En quelle année Les Contes du chat perché ont-ils été publiés ?', '1934', '1926', '1942', '1938'),
(30, 'Qui sont les personnages principaux des Contes du chat perché ?', 'Deux petites filles et des animaux parlants', 'Un garçon et son chat magique', 'Une famille de lapins', 'Un chat et sa maîtresse sorcière'),

-- ── 31. Le Marché aux chevaux ──
(31, 'Qui a peint Le Marché aux chevaux ?', 'Rosa Bonheur', 'Eugène Delacroix', 'Théodore Géricault', 'Jean-François Millet'),
(31, 'À quel type d''œuvre appartient Le Marché aux chevaux ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(31, 'À quelle période appartient Le Marché aux chevaux ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Renaissance'),
(31, 'En quelle année Le Marché aux chevaux a-t-il été peint ?', '1853', '1837', '1869', '1845'),
(31, 'Où se déroule la scène du Marché aux chevaux de Rosa Bonheur ?', 'À Paris', 'À Versailles', 'À Lyon', 'À Bordeaux'),

-- ── 32. Les Contemplations — Mélancholia ──
(32, 'Qui a écrit Les Contemplations — Mélancholia ?', 'Victor Hugo', 'Alphonse de Lamartine', 'Alfred de Vigny', 'Alfred de Musset'),
(32, 'À quel type d''œuvre appartient ce texte de Victor Hugo ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(32, 'À quelle période appartiennent Les Contemplations ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Lumières'),
(32, 'En quelle année Les Contemplations ont-elles été publiées ?', '1856', '1863', '1847', '1870'),
(32, 'Quelle souffrance animale dénonce Hugo dans ce poème ?', 'Celle des chevaux de trait écrasés par le travail', 'Celle des chiens abandonnés', 'Celle des oiseaux en cage', 'Celle des bœufs à l''abattoir'),

-- ── 33. Articles bêtes ──
(33, 'Qui a écrit Articles bêtes — Dictionnaire philosophique ?', 'Voltaire', 'Jean-Jacques Rousseau', 'Denis Diderot', 'Montesquieu'),
(33, 'À quel type d''œuvre appartient Articles bêtes ?', 'Philosophie', 'Littérature', 'Cinéma', 'Peinture'),
(33, 'À quelle période appartient Articles bêtes ?', 'Lumières (XVIIIe)', 'Classicisme', 'Révolution & Empire', 'Romantisme'),
(33, 'En quelle année Articles bêtes a-t-il été publié ?', '1764', '1751', '1778', '1739'),
(33, 'Quelle question centrale soulève Voltaire dans Articles bêtes ?', 'La frontière entre l''homme et la bête', 'La domestication des animaux', 'L''utilisation des animaux à la guerre', 'La place des animaux dans la religion'),

-- ── 34. Croire aux fauves ──
(34, 'Qui a écrit Croire aux fauves ?', 'Nastassja Martin', 'Nathalie Sarraute', 'Nathalie Quintane', 'Nathalie Azoulai'),
(34, 'À quel type d''œuvre appartient Croire aux fauves ?', 'Littérature', 'Cinéma', 'Philosophie', 'Peinture'),
(34, 'À quelle période appartient Croire aux fauves ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(34, 'En quelle année Croire aux fauves a-t-il été publié ?', '2019', '2014', '2022', '2017'),
(34, 'Quel double sentiment le fauve inspire-t-il selon Nastassja Martin ?', 'Fascination et peur', 'Tendresse et pitié', 'Dégoût et répulsion', 'Indifférence et curiosité'),

-- ── 35. Peintures des grottes de Chauvet ──
(35, 'Qui a réalisé les peintures des grottes de Chauvet ?', 'Artistes préhistoriques (anonymes)', 'Artistes égyptiens antiques', 'Artistes de l''âge du bronze ibérique', 'Moines enlumineurs médiévaux'),
(35, 'À quel type d''œuvre appartiennent les peintures de Chauvet ?', 'Peinture', 'Architecture', 'Sculpture', 'Littérature'),
(35, 'À quelle période appartiennent les peintures de Chauvet ?', 'Préhistoire', 'Antiquité', 'Moyen Âge', 'Renaissance'),
(35, 'Autour de quelle date les grottes de Chauvet ont-elles été peintes ?', 'Environ 36 000 av. J.-C.', 'Environ 10 000 av. J.-C.', 'Environ 3 000 av. J.-C.', 'Environ 1 000 av. J.-C.'),
(35, 'Quels animaux trouve-t-on dans les grottes de Chauvet ?', 'Lions, chevaux et bisons', 'Éléphants, girafes et zèbres', 'Dauphins, baleines et requins', 'Aigles, faucons et vautours'),

-- ── 36. Chien et renard ──
(36, 'Qui a peint Chien et renard ?', 'Bruno Andreas Liljefors', 'Carl Larsson', 'Anders Zorn', 'Ernst Josephson'),
(36, 'À quel type d''œuvre appartient Chien et renard ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(36, 'À quelle période appartient Chien et renard ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Après-guerre'),
(36, 'En quelle année Chien et renard a-t-il été peint ?', '1885', '1878', '1900', '1893'),
(36, 'Quel type de scène représente Chien et renard de Liljefors ?', 'Une scène de prédation dans un paysage nordique', 'Une scène de chasse royale en forêt', 'Un moment de complicité entre animaux', 'Un coucher de soleil sur la mer'),

-- ── 37. La grande Ourse ──
(37, 'Qui a écrit La grande Ourse ?', 'Maêlys Adhémar', 'Maïa Mazaurette', 'Maéva Moreau', 'Maëlle Guillaud'),
(37, 'À quel type d''œuvre appartient La grande Ourse ?', 'Littérature', 'Cinéma', 'Peinture', 'Musique'),
(37, 'À quelle période appartient La grande Ourse ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(37, 'Quel type de texte est La grande Ourse ?', 'Un texte poétique et initiatique', 'Un roman policier', 'Un manuel scientifique', 'Une biographie'),
(37, 'Quelle figure centrale traverse La grande Ourse ?', 'L''animal mythique de la constellation', 'Un ours sauvage apprivoisé', 'Une figure maternelle symbolique', 'Un chasseur devenu animal'),

-- ── 38. Un animal doué de raison ──
(38, 'Qui a écrit Un animal doué de raison ?', 'Robert Merle', 'Robert Sabatier', 'Robert Pinget', 'Robert Coover'),
(38, 'À quel type d''œuvre appartient Un animal doué de raison ?', 'Littérature', 'Cinéma', 'Philosophie', 'Peinture'),
(38, 'À quelle période appartient Un animal doué de raison ?', 'Après-guerre & Trente Glorieuses', 'Belle Époque', 'Époque contemporaine', 'Romantisme'),
(38, 'En quelle année Un animal doué de raison a-t-il été publié ?', '1965', '1956', '1974', '1948'),
(38, 'Quels animaux communiquent avec les hommes dans ce roman ?', 'Des dauphins', 'Des chimpanzés', 'Des perroquets', 'Des corbeaux'),

-- ── 39. Le Pigeon ──
(39, 'Qui a écrit Le Pigeon ?', 'Patrick Süskind', 'Patrick Modiano', 'Patrick Grainville', 'Patrick Deville'),
(39, 'À quel type d''œuvre appartient Le Pigeon ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(39, 'À quelle période appartient Le Pigeon ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(39, 'En quelle année Le Pigeon a-t-il été publié ?', '1987', '1981', '1993', '1977'),
(39, 'Quel effet la présence du pigeon produit-elle sur le protagoniste ?', 'Elle bouleverse totalement sa vie', 'Elle lui apporte la joie', 'Elle lui transmet une maladie', 'Elle le guide vers un trésor'),

-- ── 40. Les Animaux dénaturés ──
(40, 'Qui a écrit Les Animaux dénaturés ?', 'Vercors', 'Jean Bruller', 'Jean Paulhan', 'Jean Cayrol'),
(40, 'À quel type d''œuvre appartiennent Les Animaux dénaturés ?', 'Littérature', 'Cinéma', 'Philosophie', 'Peinture'),
(40, 'À quelle période appartiennent Les Animaux dénaturés ?', 'Après-guerre & Trente Glorieuses', 'Belle Époque', 'Époque contemporaine', 'Classicisme'),
(40, 'En quelle année Les Animaux dénaturés ont-ils été publiés ?', '1952', '1945', '1960', '1948'),
(40, 'Quelle découverte relance le débat homme/animal dans ce roman ?', 'Une espèce intermédiaire entre homme et singe', 'Un animal parlant', 'Un robot humanoïde', 'Un extraterrestre ressemblant à un animal'),

-- ── 41. Le Coq ──
(41, 'Qui a peint Le Coq (1952) ?', 'Marc Chagall', 'Pablo Picasso', 'Fernand Léger', 'Georges Braque'),
(41, 'À quel type d''œuvre appartient Le Coq de Chagall ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(41, 'À quelle période appartient Le Coq de Chagall ?', 'Après-guerre & Trente Glorieuses', 'Belle Époque', 'Époque contemporaine', 'Romantisme'),
(41, 'En quelle année Le Coq de Chagall a-t-il été peint ?', '1952', '1937', '1960', '1944'),
(41, 'Que symbolise le coq dans la peinture de Marc Chagall ?', 'Fierté, identité et puissance', 'Faiblesse et vulnérabilité', 'La mort et la résurrection', 'La paix et la réconciliation'),

-- ── 42. Avec ou sans viande ──
(42, 'Qui a réalisé l''entretien « Avec ou sans viande ? » ?', 'Laure Belhassen / Eugénie Suner', 'Laure Adler / Cécile Guilbert', 'Laure Murat / Sophie Wahnich', 'Laure Limongi / Sara Stridsberg'),
(42, 'À quel type d''œuvre appartient « Avec ou sans viande ? » ?', 'Autre', 'Littérature', 'Cinéma', 'Philosophie'),
(42, 'À quelle période appartient « Avec ou sans viande ? » ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(42, 'Quel est le format de cette œuvre ?', 'Un entretien avec une diététicienne', 'Un roman', 'Un documentaire', 'Une conférence philosophique'),
(42, 'Quel enjeu autour de l''animal aborde cette œuvre ?', 'L''alimentation et l''éthique', 'La domestication', 'L''élevage intensif', 'La chasse traditionnelle'),

-- ── 43. À propos du végétarisme ──
(43, 'Qui a écrit « À propos du végétarisme » ?', 'Élisée Reclus', 'Élise Rivet', 'Élie Faure', 'Émile Durkheim'),
(43, 'À quel type d''œuvre appartient « À propos du végétarisme » ?', 'Philosophie', 'Littérature', 'Cinéma', 'Peinture'),
(43, 'À quelle période appartient « À propos du végétarisme » ?', 'Belle Époque & Modernisme', 'Romantisme', 'Lumières', 'Classicisme'),
(43, 'En quelle année « À propos du végétarisme » a-t-il été publié ?', '1901', '1888', '1912', '1896'),
(43, 'Sur quelle base Élisée Reclus défend-il le végétarisme ?', 'Le respect des animaux et une vision humaniste de la nature', 'La performance sportive', 'La religion et les traditions', 'La réduction des coûts alimentaires'),

-- ── 44. Hure de sanglier en églantine ──
(44, 'Qui a écrit Hure de sanglier en églantine ?', 'Marie-Antoine Carême', 'Brillat-Savarin', 'Auguste Escoffier', 'Alexis Soyer'),
(44, 'À quel type d''œuvre appartient Hure de sanglier en églantine ?', 'Autre', 'Littérature', 'Cinéma', 'Peinture'),
(44, 'À quelle période appartient Hure de sanglier en églantine ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Révolution & Empire'),
(44, 'En quelle année cette œuvre de Carême a-t-elle été publiée ?', '1828', '1810', '1845', '1835'),
(44, 'Comment l''animal est-il traité dans cette œuvre de Carême ?', 'Comme objet gastronomique et esthétique', 'Comme symbole de force', 'Comme victime à dénoncer', 'Comme être sauvage à craindre'),

-- ── 45. Les Essais — Apologie de Raymond Sebond ──
(45, 'Qui a écrit l''Apologie de Raymond Sebond ?', 'Michel de Montaigne', 'Francis Bacon', 'Érasme', 'Thomas More'),
(45, 'À quel type d''œuvre appartient l''Apologie de Raymond Sebond ?', 'Philosophie', 'Littérature', 'Cinéma', 'Peinture'),
(45, 'À quelle période appartient l''Apologie de Raymond Sebond ?', 'Renaissance', 'Moyen Âge', 'Classicisme', 'Lumières'),
(45, 'En quelle année l''Apologie de Raymond Sebond a-t-elle été rédigée ?', '1572', '1550', '1600', '1530'),
(45, 'Quelle thèse Montaigne développe-t-il dans l''Apologie ?', 'L''homme n''est pas supérieur à l''animal', 'L''animal doit être soumis à l''homme', 'La raison est le propre de l''homme', 'La nature est indifférente à l''homme'),

-- ── 46. L''Animal que donc je suis ──
(46, 'Qui a écrit L''Animal que donc je suis ?', 'Jacques Derrida', 'Michel Foucault', 'Gilles Deleuze', 'Jean Baudrillard'),
(46, 'À quel type d''œuvre appartient L''Animal que donc je suis ?', 'Philosophie', 'Littérature', 'Cinéma', 'Peinture'),
(46, 'À quelle période appartient L''Animal que donc je suis ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(46, 'En quelle année L''Animal que donc je suis a-t-il été publié ?', '2006', '1999', '2012', '2003'),
(46, 'Quelle critique Derrida formule-t-il dans ce texte ?', 'La réduction des animaux à une catégorie inférieure', 'La surconsommation de viande', 'La disparition des espèces', 'L''exploitation des animaux dans les cirques'),

-- ── 47. Le Jardin des délices ──
(47, 'Qui a peint Le Jardin des délices ?', 'Hieronymus Bosch', 'Pieter Bruegel', 'Albrecht Dürer', 'Hans Holbein'),
(47, 'À quel type d''œuvre appartient Le Jardin des délices ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(47, 'À quelle période appartient Le Jardin des délices ?', 'Renaissance', 'Moyen Âge', 'Classicisme', 'Baroque'),
(47, 'En quelle année Le Jardin des délices a-t-il été peint ?', '1515', '1503', '1530', '1490'),
(47, 'Que représente le panneau de l''Enfer du Jardin des délices ?', 'Un univers infernal peuplé de créatures hybrides', 'Un paradis terrestre rempli d''animaux', 'Une scène de chasse royale', 'Une bataille entre hommes et bêtes'),

-- ── 48. Le Chien et son image (Ésope) ──
(48, 'Qui a écrit la fable « Le Chien et son image » ?', 'Ésope', 'Phèdre', 'Babrius', 'Avianus'),
(48, 'À quel type d''œuvre appartient cette fable d''Ésope ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(48, 'À quelle période appartient la fable d''Ésope ?', 'Antiquité', 'Préhistoire', 'Moyen Âge', 'Renaissance'),
(48, 'Dans quel siècle Ésope a-t-il vécu approximativement ?', 'VIe–Ve siècle av. J.-C.', 'IIIe siècle av. J.-C.', 'Ier siècle ap. J.-C.', 'Xe siècle'),
(48, 'Quelle leçon morale illustre ce chien qui perd sa proie pour son reflet ?', 'L''avidité mène à la perte', 'Le courage est récompensé', 'La ruse vaut mieux que la force', 'La fidélité est la plus grande vertu'),

-- ── 49. Le Chien qui lâche sa proie pour l''ombre ──
(49, 'Qui a écrit « Le Chien qui lâche sa proie pour l''ombre » ?', 'Jean de La Fontaine', 'Charles Perrault', 'Jean de La Bruyère', 'Nicolas Boileau'),
(49, 'À quel type d''œuvre appartient cette fable de La Fontaine ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(49, 'À quelle période appartient cette fable de La Fontaine ?', 'Classicisme (XVIIe)', 'Renaissance', 'Lumières', 'Romantisme'),
(49, 'En quelle année cette fable a-t-elle été publiée ?', '1668', '1660', '1678', '1694'),
(49, 'Quelle morale tire-t-on de cette fable ?', 'Ne pas sacrifier le réel pour l''illusion', 'La prudence évite les dangers', 'L''amitié vaut plus que les biens', 'La force prime sur la ruse'),

-- ── 50. Les Oies cendrées ──
(50, 'Qui a écrit Les Oies cendrées ?', 'Konrad Lorenz', 'Karl von Frisch', 'Nikolaas Tinbergen', 'Jane Goodall'),
(50, 'À quel type d''œuvre appartiennent Les Oies cendrées ?', 'Autre', 'Littérature', 'Cinéma', 'Peinture'),
(50, 'À quelle période appartiennent Les Oies cendrées ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(50, 'En quelle année Les Oies cendrées ont-elles été publiées ?', '1988', '1973', '1982', '1995'),
(50, 'Quelle discipline illustrent Les Oies cendrées de Lorenz ?', 'L''éthologie (étude du comportement animal)', 'La zoologie systématique', 'La paléontologie', 'La génétique animale'),

-- ── 51. Deux têtes physiognomoniques ──
(51, 'Qui a réalisé les Deux têtes physiognomoniques ?', 'Charles Le Brun', 'Nicolas Poussin', 'Charles de La Fosse', 'Philippe de Champaigne'),
(51, 'À quel type d''œuvre appartiennent les Deux têtes physiognomoniques ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(51, 'À quelle période appartiennent les Deux têtes physiognomoniques ?', 'Classicisme (XVIIe)', 'Renaissance', 'Lumières', 'Romantisme'),
(51, 'En quelle année cette étude de Charles Le Brun a-t-elle été réalisée ?', '1671', '1680', '1656', '1692'),
(51, 'Quelle est la méthode de Charles Le Brun dans cette étude ?', 'Comparer traits humains et animaux pour analyser le caractère', 'Représenter des animaux mythologiques', 'Étudier l''anatomie interne des animaux', 'Montrer des animaux dans des scènes de chasse'),

-- ── 52. Comme une bête ──
(52, 'Qui a écrit Comme une bête ?', 'Joy Sorman', 'Marie Darrieussecq', 'Lydie Salvayre', 'Virginie Despentes'),
(52, 'À quel type d''œuvre appartient Comme une bête ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(52, 'À quelle période appartient Comme une bête ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(52, 'En quelle année Comme une bête a-t-il été publié ?', '2012', '2007', '2016', '2019'),
(52, 'Quel métier exerce le protagoniste fasciné dans Comme une bête ?', 'Boucher', 'Chasseur', 'Éleveur', 'Cuisinier étoilé'),

-- ── 53. L''Intelligence de l''animal ──
(53, 'Qui a écrit L''Intelligence de l''animal ?', 'Jacques Vauclair', 'Frans de Waal', 'Boris Cyrulnik', 'Konrad Lorenz'),
(53, 'À quel type d''œuvre appartient L''Intelligence de l''animal ?', 'Autre', 'Littérature', 'Cinéma', 'Peinture'),
(53, 'À quelle période appartient L''Intelligence de l''animal ?', 'Époque contemporaine', 'Après-guerre', 'Belle Époque', 'Romantisme'),
(53, 'En quelle année L''Intelligence de l''animal a-t-il été publié ?', '2017', '2010', '2022', '2014'),
(53, 'Quelle thèse défend Jacques Vauclair ?', 'Les animaux sont capables d''apprentissage et de raisonnement', 'Les animaux n''ont pas de conscience', 'L''instinct suffit à expliquer tous les comportements', 'Les animaux sont inférieurs en tout point à l''homme'),

-- ── 54. Le Bœuf écorché ──
(54, 'Qui a peint Le Bœuf écorché ?', 'Rembrandt', 'Johannes Vermeer', 'Frans Hals', 'Jan Steen'),
(54, 'À quel type d''œuvre appartient Le Bœuf écorché ?', 'Peinture', 'Cinéma', 'Littérature', 'Sculpture'),
(54, 'À quelle période appartient Le Bœuf écorché ?', 'Classicisme (XVIIe)', 'Renaissance', 'Romantisme', 'Belle Époque'),
(54, 'En quelle année Le Bœuf écorché a-t-il été peint ?', '1655', '1642', '1668', '1636'),
(54, 'Que représente Le Bœuf écorché de Rembrandt ?', 'La carcasse d''un bœuf suspendue après l''abattage', 'Un bœuf au pâturage', 'Une scène de sacrifice religieux', 'Un bœuf combattant dans une arène'),

-- ── 55. La Foire aux chats à Ypres ──
(55, 'Qui a écrit « La Foire aux chats à Ypres » ?', 'Adolphe Dinaux', 'Adolphe Thiers', 'Adolphe Adam', 'Adolphe Appia'),
(55, 'À quel type d''œuvre appartient ce texte ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(55, 'À quelle période appartient « La Foire aux chats à Ypres » ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Lumières'),
(55, 'En quelle année ce texte a-t-il été publié ?', '1847', '1838', '1862', '1831'),
(55, 'Quelle pratique ce texte décrit-il ?', 'Des chats jetés du haut d''une tour lors d''une fête', 'Des chats utilisés dans des courses', 'Des chats exposés dans un marché', 'Des chats sacrés dans un temple'),

-- ── 56. Bouvard et Pécuchet ──
(56, 'Qui a écrit Bouvard et Pécuchet ?', 'Gustave Flaubert', 'Émile Zola', 'Guy de Maupassant', 'Alphonse Daudet'),
(56, 'À quel type d''œuvre appartient Bouvard et Pécuchet ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(56, 'À quelle période appartient Bouvard et Pécuchet ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Après-guerre'),
(56, 'En quelle année Bouvard et Pécuchet a-t-il été publié ?', '1881', '1869', '1892', '1874'),
(56, 'Comment les deux personnages abordent-ils le savoir ?', 'Ils accumulent des savoirs sans vraiment les comprendre', 'Ils deviennent de vrais experts reconnus', 'Ils abandonnent toute curiosité intellectuelle', 'Ils critiquent violemment la science'),

-- ── 57. Alice au pays des merveilles ──
(57, 'Qui a écrit Alice au pays des merveilles ?', 'Lewis Carroll', 'Charles Dickens', 'Robert Louis Stevenson', 'William Makepeace Thackeray'),
(57, 'À quel type d''œuvre appartient Alice au pays des merveilles ?', 'Littérature', 'Cinéma', 'Peinture', 'Philosophie'),
(57, 'À quelle période appartient Alice au pays des merveilles ?', 'Romantisme & Réalisme', 'Belle Époque', 'Classicisme', 'Après-guerre'),
(57, 'En quelle année Alice au pays des merveilles a-t-il été publié ?', '1865', '1872', '1851', '1879'),
(57, 'Quel est l''animal le plus emblématique qui guide Alice dans son aventure ?', 'Le Lapin blanc', 'Le Chat du Cheshire', 'La Chenille bleue', 'La Reine de cœur');

-- ─────────────────────────────────────────
--  QUESTIONS VRAI / FAUX (3 par œuvre — 171 au total)
--  mauvaise_2 et mauvaise_3 vides intentionnellement
-- ─────────────────────────────────────────

INSERT INTO question (id_fiche, enonce, bonne_reponse, mauvaise_1, mauvaise_2, mauvaise_3) VALUES

(1, 'Mickey Mouse est un personnage créé par Warner Bros.', 'Faux', 'Vrai', '', ''),
(1, 'Les cartoons humanisent les animaux pour faire rire et transmettre des valeurs.', 'Vrai', 'Faux', '', ''),
(1, 'Bugs Bunny est un personnage de Disney.', 'Faux', 'Vrai', '', ''),

(2, 'Le Roman de Renart a été écrit par Jean de La Fontaine.', 'Faux', 'Vrai', '', ''),
(2, 'Le Roman de Renart appartient à la littérature médiévale.', 'Vrai', 'Faux', '', ''),
(2, 'Dans le Roman de Renart, le personnage principal est un ours.', 'Faux', 'Vrai', '', ''),

(3, 'Colette met en scène deux chats dans Dialogues de bêtes.', 'Faux', 'Vrai', '', ''),
(3, 'Dialogues de bêtes a été publié au début du XXe siècle.', 'Vrai', 'Faux', '', ''),
(3, 'Dans Dialogues de bêtes, Kiki-la-Doucette est le nom du chien.', 'Faux', 'Vrai', '', ''),

(4, 'Gregor Samsa se transforme en oiseau dans La Métamorphose.', 'Faux', 'Vrai', '', ''),
(4, 'La Métamorphose a été écrite par Franz Kafka.', 'Vrai', 'Faux', '', ''),
(4, 'La Métamorphose a été publiée en 1922.', 'Faux', 'Vrai', '', ''),

(5, 'Princesse Mononoké a été réalisé par Isao Takahata.', 'Faux', 'Vrai', '', ''),
(5, 'Dans Princesse Mononoké, la nature s''oppose à la violence industrielle des hommes.', 'Vrai', 'Faux', '', ''),
(5, 'Princesse Mononoké est sorti en 2001.', 'Faux', 'Vrai', '', ''),

(6, 'La Terre a été écrit par Guy de Maupassant.', 'Faux', 'Vrai', '', ''),
(6, 'Dans La Terre, le bœuf et le cheval sont à la fois outils de travail et compagnons.', 'Vrai', 'Faux', '', ''),
(6, 'La Terre appartient au mouvement classique.', 'Faux', 'Vrai', '', ''),

(7, 'Dans Cannibale, les Kanaks sont exhibés lors de l''Exposition universelle de 1889.', 'Faux', 'Vrai', '', ''),
(7, 'Cannibale a été écrit par Didier Daeninckx.', 'Vrai', 'Faux', '', ''),
(7, 'Cannibale a été publié en 1985.', 'Faux', 'Vrai', '', ''),

(8, 'Le Lion de Joseph Kessel se déroule en Inde.', 'Faux', 'Vrai', '', ''),
(8, 'Le Lion met en scène l''amitié entre une petite fille et un lion apprivoisé.', 'Vrai', 'Faux', '', ''),
(8, 'Le Lion a été publié en 1945.', 'Faux', 'Vrai', '', ''),

(9, 'Croc-Blanc a été écrit par Rudyard Kipling.', 'Faux', 'Vrai', '', ''),
(9, 'Le personnage principal de Croc-Blanc est un loup hybride.', 'Vrai', 'Faux', '', ''),
(9, 'Croc-Blanc a été publié en 1920.', 'Faux', 'Vrai', '', ''),

(10, 'Flow a été réalisé par Hayao Miyazaki.', 'Faux', 'Vrai', '', ''),
(10, 'Dans Flow, un chat solitaire navigue un monde englouti.', 'Vrai', 'Faux', '', ''),
(10, 'Flow est sorti en 2022.', 'Faux', 'Vrai', '', ''),

(11, 'Dans Le Règne animal, des animaux apprennent à parler.', 'Faux', 'Vrai', '', ''),
(11, 'Le Règne animal a été réalisé par Thomas Cailley.', 'Vrai', 'Faux', '', ''),
(11, 'Le Règne animal est sorti en 2020.', 'Faux', 'Vrai', '', ''),

(12, 'Melancholia (1853) de Victor Hugo dénonce l''esclavage colonial.', 'Faux', 'Vrai', '', ''),
(12, 'Melancholia (1853) appartient au mouvement romantique.', 'Vrai', 'Faux', '', ''),
(12, 'Melancholia (1853) a été publié en 1862.', 'Faux', 'Vrai', '', ''),

(13, 'Les fresques de Lascaux représentent principalement des dauphins.', 'Faux', 'Vrai', '', ''),
(13, 'Les fresques de Lascaux sont des peintures préhistoriques.', 'Vrai', 'Faux', '', ''),
(13, 'Les fresques de Lascaux ont été réalisées vers 3 000 av. J.-C.', 'Faux', 'Vrai', '', ''),

(14, 'La Ferme des animaux a été écrit par Aldous Huxley.', 'Faux', 'Vrai', '', ''),
(14, 'La Ferme des animaux est une allégorie politique sur la corruption du pouvoir.', 'Vrai', 'Faux', '', ''),
(14, 'La Ferme des animaux a été publiée en 1949.', 'Faux', 'Vrai', '', ''),

(15, 'Grizzly Man est un documentaire réalisé par Michael Moore.', 'Faux', 'Vrai', '', ''),
(15, 'Dans Grizzly Man, Timothy Treadwell vivait parmi les grizzlys.', 'Vrai', 'Faux', '', ''),
(15, 'Grizzly Man est sorti en 1999.', 'Faux', 'Vrai', '', ''),

(16, 'Les Fables de La Fontaine sont inspirées uniquement d''Homère.', 'Faux', 'Vrai', '', ''),
(16, 'Les Fables de La Fontaine appartiennent au classicisme du XVIIe siècle.', 'Vrai', 'Faux', '', ''),
(16, 'Les Fables de La Fontaine ont été publiées en 1700.', 'Faux', 'Vrai', '', ''),

(17, 'Isabelle Taubes présente l''âne comme un animal dangereux.', 'Faux', 'Vrai', '', ''),
(17, 'L''âne est présenté comme médiateur du bien-être humain dans cet article.', 'Vrai', 'Faux', '', ''),
(17, 'L''article appartient à la période du Romantisme.', 'Faux', 'Vrai', '', ''),

(18, 'Stevenson décrit son âne comme docile et rapide.', 'Faux', 'Vrai', '', ''),
(18, 'Voyage avec un âne dans les Cévennes est un récit de voyage.', 'Vrai', 'Faux', '', ''),
(18, 'Ce livre de Stevenson a été publié en 1888.', 'Faux', 'Vrai', '', ''),

(19, 'Dans Antoinette dans les Cévennes, la protagoniste est accompagnée d''un cheval.', 'Faux', 'Vrai', '', ''),
(19, 'Antoinette dans les Cévennes est un film de Caroline Vignal.', 'Vrai', 'Faux', '', ''),
(19, 'Antoinette dans les Cévennes est sorti en 2018.', 'Faux', 'Vrai', '', ''),

(20, 'Selon Kiko Herrero, la sirène est un personnage exclusivement masculin.', 'Faux', 'Vrai', '', ''),
(20, 'Selon cette étude, la sirène reflète nos fantasmes et nos peurs.', 'Vrai', 'Faux', '', ''),
(20, 'La sirène à travers les âges appartient à la Belle Époque.', 'Faux', 'Vrai', '', ''),

(21, 'Le Bestiaire divin de Guillaume appartient à la période de la Renaissance.', 'Faux', 'Vrai', '', ''),
(21, 'Dans Le Bestiaire divin, chaque animal symbolise une leçon religieuse.', 'Vrai', 'Faux', '', ''),
(21, 'Le Bestiaire divin a été écrit par Thomas de Cantimpré.', 'Faux', 'Vrai', '', ''),

(22, 'La Sirène argentine d''Ève Bertini montre une sirène combattant un monstre marin.', 'Faux', 'Vrai', '', ''),
(22, 'Sirène argentine est une illustration fantastique contemporaine.', 'Vrai', 'Faux', '', ''),
(22, 'Sirène argentine a été réalisée en 2020.', 'Faux', 'Vrai', '', ''),

(23, 'Baudelaire décrit le chat comme un animal craintif et solitaire dans ce poème.', 'Faux', 'Vrai', '', ''),
(23, '« Le Chat » appartient au recueil Les Fleurs du mal de Baudelaire.', 'Vrai', 'Faux', '', ''),
(23, 'Les Fleurs du mal ont été publiées en 1875.', 'Faux', 'Vrai', '', ''),

(24, 'L''article « Dans la tête des chats » a été publié dans Science & Vie.', 'Faux', 'Vrai', '', ''),
(24, 'Cet article présente le chat comme un être conscient et autonome.', 'Vrai', 'Faux', '', ''),
(24, 'L''article « Dans la tête des chats » a été publié en 2015.', 'Faux', 'Vrai', '', ''),

(25, 'Le Chat blanc de Bonnard a été peint en 1911.', 'Faux', 'Vrai', '', ''),
(25, 'Dans Le Chat blanc, le chat occupe une place centrale et disproportionnée.', 'Vrai', 'Faux', '', ''),
(25, 'Le Chat blanc a été peint par Henri Matisse.', 'Faux', 'Vrai', '', ''),

(26, 'Sans famille a été écrit par Jules Verne.', 'Faux', 'Vrai', '', ''),
(26, 'Les animaux dans Sans famille jouent le rôle de compagnons affectifs et partenaires de survie.', 'Vrai', 'Faux', '', ''),
(26, 'Sans famille a été publié en 1865.', 'Faux', 'Vrai', '', ''),

(27, 'Les Mémoires d''un dompteur se déroulent dans la savane africaine.', 'Faux', 'Vrai', '', ''),
(27, 'Les Mémoires d''un dompteur est un récit autobiographique de François Bidel.', 'Vrai', 'Faux', '', ''),
(27, 'Les Mémoires d''un dompteur ont été publiés en 1875.', 'Faux', 'Vrai', '', ''),

(28, 'L''affiche Monsieur Charles présente des tigres dressés.', 'Faux', 'Vrai', '', ''),
(28, 'Cette affiche vise à humaniser l''animal pour divertir le public.', 'Vrai', 'Faux', '', ''),
(28, 'L''affiche Monsieur Charles appartient à la période classique.', 'Faux', 'Vrai', '', ''),

(29, 'L''animal et son biographe a été écrit par Stéphanie Janicot.', 'Faux', 'Vrai', '', ''),
(29, 'Cet essai questionne la manière dont les écrivains racontent la vie des animaux.', 'Vrai', 'Faux', '', ''),
(29, 'L''animal et son biographe a été publié en 2015.', 'Faux', 'Vrai', '', ''),

(30, 'Les Contes du chat perché mettent en scène un garçon et son chat magique.', 'Faux', 'Vrai', '', ''),
(30, 'Les Contes du chat perché ont été écrits par Marcel Aymé.', 'Vrai', 'Faux', '', ''),
(30, 'Les Contes du chat perché ont été publiés en 1942.', 'Faux', 'Vrai', '', ''),

(31, 'Le Marché aux chevaux a été peint par Eugène Delacroix.', 'Faux', 'Vrai', '', ''),
(31, 'Le Marché aux chevaux se déroule à Paris.', 'Vrai', 'Faux', '', ''),
(31, 'Le Marché aux chevaux a été peint en 1869.', 'Faux', 'Vrai', '', ''),

(32, 'Dans ce poème, Hugo dénonce la souffrance des chiens abandonnés.', 'Faux', 'Vrai', '', ''),
(32, 'Les Contemplations de Victor Hugo appartiennent au romantisme.', 'Vrai', 'Faux', '', ''),
(32, 'Les Contemplations ont été publiées en 1847.', 'Faux', 'Vrai', '', ''),

(33, 'Articles bêtes a été écrit par Jean-Jacques Rousseau.', 'Faux', 'Vrai', '', ''),
(33, 'Voltaire s''interroge sur la frontière entre l''homme et la bête dans Articles bêtes.', 'Vrai', 'Faux', '', ''),
(33, 'Articles bêtes a été publié en 1751.', 'Faux', 'Vrai', '', ''),

(34, 'Croire aux fauves a été publié en 2022.', 'Faux', 'Vrai', '', ''),
(34, 'Le fauve inspire fascination et peur selon Nastassja Martin.', 'Vrai', 'Faux', '', ''),
(34, 'Croire aux fauves a été écrit par Nathalie Sarraute.', 'Faux', 'Vrai', '', ''),

(35, 'Les grottes de Chauvet ont été peintes vers 10 000 av. J.-C.', 'Faux', 'Vrai', '', ''),
(35, 'Les peintures de Chauvet sont parmi les plus anciennes formes d''art connues.', 'Vrai', 'Faux', '', ''),
(35, 'On trouve principalement des oiseaux dans les grottes de Chauvet.', 'Faux', 'Vrai', '', ''),

(36, 'Chien et renard a été peint par Carl Larsson.', 'Faux', 'Vrai', '', ''),
(36, 'Chien et renard représente une scène de prédation dans un paysage nordique.', 'Vrai', 'Faux', '', ''),
(36, 'Chien et renard a été peint en 1900.', 'Faux', 'Vrai', '', ''),

(37, 'La grande Ourse est un roman policier.', 'Faux', 'Vrai', '', ''),
(37, 'La grande Ourse a été écrit par Maêlys Adhémar.', 'Vrai', 'Faux', '', ''),
(37, 'La grande Ourse appartient à la période Après-guerre.', 'Faux', 'Vrai', '', ''),

(38, 'Dans Un animal doué de raison, des chimpanzés communiquent avec les hommes.', 'Faux', 'Vrai', '', ''),
(38, 'Un animal doué de raison est un roman de science-fiction.', 'Vrai', 'Faux', '', ''),
(38, 'Un animal doué de raison a été publié en 1974.', 'Faux', 'Vrai', '', ''),

(39, 'La présence du pigeon apporte la joie au protagoniste du Pigeon.', 'Faux', 'Vrai', '', ''),
(39, 'Le Pigeon a été écrit par Patrick Süskind.', 'Vrai', 'Faux', '', ''),
(39, 'Le Pigeon a été publié en 1981.', 'Faux', 'Vrai', '', ''),

(40, 'Les Animaux dénaturés ont été écrits par Jean Paulhan.', 'Faux', 'Vrai', '', ''),
(40, 'Dans Les Animaux dénaturés, la découverte d''une espèce intermédiaire relance le débat homme/animal.', 'Vrai', 'Faux', '', ''),
(40, 'Les Animaux dénaturés ont été publiés en 1960.', 'Faux', 'Vrai', '', ''),

(41, 'Le Coq a été peint par Pablo Picasso.', 'Faux', 'Vrai', '', ''),
(41, 'Dans la peinture de Chagall, le coq symbolise fierté, identité et puissance.', 'Vrai', 'Faux', '', ''),
(41, 'Le Coq de Chagall a été peint en 1937.', 'Faux', 'Vrai', '', ''),

(42, 'L''entretien « Avec ou sans viande ? » a la forme d''un documentaire.', 'Faux', 'Vrai', '', ''),
(42, 'Cette œuvre aborde l''animal comme enjeu alimentaire et éthique.', 'Vrai', 'Faux', '', ''),
(42, 'L''entretien « Avec ou sans viande ? » appartient à la Belle Époque.', 'Faux', 'Vrai', '', ''),

(43, 'Élisée Reclus défend le végétarisme sur la base de la performance sportive.', 'Faux', 'Vrai', '', ''),
(43, '« À propos du végétarisme » a été publié au début du XXe siècle.', 'Vrai', 'Faux', '', ''),
(43, '« À propos du végétarisme » a été écrit par Élise Rivet.', 'Faux', 'Vrai', '', ''),

(44, 'La Hure de sanglier en églantine a été écrite par Auguste Escoffier.', 'Faux', 'Vrai', '', ''),
(44, 'Dans cette œuvre, l''animal est traité comme un objet gastronomique et esthétique.', 'Vrai', 'Faux', '', ''),
(44, 'La Hure de sanglier en églantine a été publiée en 1845.', 'Faux', 'Vrai', '', ''),

(45, 'Montaigne affirme que l''homme est supérieur à l''animal dans ce texte.', 'Faux', 'Vrai', '', ''),
(45, 'L''Apologie de Raymond Sebond appartient à la Renaissance.', 'Vrai', 'Faux', '', ''),
(45, 'L''Apologie de Raymond Sebond a été rédigée en 1600.', 'Faux', 'Vrai', '', ''),

(46, 'L''Animal que donc je suis a été écrit par Michel Foucault.', 'Faux', 'Vrai', '', ''),
(46, 'Derrida critique la réduction des animaux à une catégorie inférieure dans ce texte.', 'Vrai', 'Faux', '', ''),
(46, 'L''Animal que donc je suis a été publié en 1999.', 'Faux', 'Vrai', '', ''),

(47, 'Le Jardin des délices a été peint par Pieter Bruegel.', 'Faux', 'Vrai', '', ''),
(47, 'Le panneau de l''Enfer du Jardin des délices est peuplé de créatures hybrides et fantastiques.', 'Vrai', 'Faux', '', ''),
(47, 'Le Jardin des délices a été peint en 1503.', 'Faux', 'Vrai', '', ''),

(48, 'La fable du Chien et son image a été écrite par Phèdre.', 'Faux', 'Vrai', '', ''),
(48, 'La leçon de cette fable est que l''avidité mène à la perte.', 'Vrai', 'Faux', '', ''),
(48, 'Ésope a vécu au IIIe siècle av. J.-C.', 'Faux', 'Vrai', '', ''),

(49, 'La fable « Le Chien qui lâche sa proie pour l''ombre » a été écrite par Charles Perrault.', 'Faux', 'Vrai', '', ''),
(49, 'La morale de cette fable est de ne pas sacrifier le réel pour l''illusion.', 'Vrai', 'Faux', '', ''),
(49, 'Cette fable de La Fontaine a été publiée en 1694.', 'Faux', 'Vrai', '', ''),

(50, 'Les Oies cendrées de Lorenz illustrent la zoologie systématique.', 'Faux', 'Vrai', '', ''),
(50, 'Les Oies cendrées de Lorenz ont été publiées en 1988.', 'Vrai', 'Faux', '', ''),
(50, 'Les Oies cendrées ont été écrites par Karl von Frisch.', 'Faux', 'Vrai', '', ''),

(51, 'Les Deux têtes physiognomoniques ont été réalisées par Nicolas Poussin.', 'Faux', 'Vrai', '', ''),
(51, 'Charles Le Brun compare traits humains et animaux pour analyser le caractère.', 'Vrai', 'Faux', '', ''),
(51, 'Ces études physiognomoniques ont été réalisées en 1692.', 'Faux', 'Vrai', '', ''),

(52, 'Le protagoniste de Comme une bête est un chasseur.', 'Faux', 'Vrai', '', ''),
(52, 'Comme une bête a été écrit par Joy Sorman.', 'Vrai', 'Faux', '', ''),
(52, 'Comme une bête a été publié en 2019.', 'Faux', 'Vrai', '', ''),

(53, 'Jacques Vauclair affirme que les animaux sont incapables d''apprentissage.', 'Faux', 'Vrai', '', ''),
(53, 'L''Intelligence de l''animal est un essai scientifique de Jacques Vauclair.', 'Vrai', 'Faux', '', ''),
(53, 'L''Intelligence de l''animal a été publié en 2014.', 'Faux', 'Vrai', '', ''),

(54, 'Le Bœuf écorché a été peint par Johannes Vermeer.', 'Faux', 'Vrai', '', ''),
(54, 'Le Bœuf écorché représente la carcasse d''un bœuf suspendue après l''abattage.', 'Vrai', 'Faux', '', ''),
(54, 'Le Bœuf écorché a été peint en 1668.', 'Faux', 'Vrai', '', ''),

(55, 'Le texte décrit des chats exposés dans un marché.', 'Faux', 'Vrai', '', ''),
(55, 'Cette pratique décrite dans le texte n''existe plus aujourd''hui.', 'Vrai', 'Faux', '', ''),
(55, 'Ce texte a été publié en 1862.', 'Faux', 'Vrai', '', ''),

(56, 'Bouvard et Pécuchet a été écrit par Émile Zola.', 'Faux', 'Vrai', '', ''),
(56, 'Dans Bouvard et Pécuchet, les deux personnages accumulent des savoirs sans vraiment les comprendre.', 'Vrai', 'Faux', '', ''),
(56, 'Bouvard et Pécuchet a été publié en 1892.', 'Faux', 'Vrai', '', ''),

(57, 'Alice au pays des merveilles a été écrit par Charles Dickens.', 'Faux', 'Vrai', '', ''),
(57, 'Le Lapin blanc est l''animal le plus emblématique qui guide Alice dans son aventure.', 'Vrai', 'Faux', '', ''),
(57, 'Alice au pays des merveilles a été publié en 1872.', 'Faux', 'Vrai', '', '');
