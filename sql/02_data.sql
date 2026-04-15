SET NAMES utf8mb4;
-- Couleurs (liées aux périodes)
INSERT INTO couleur (id, nom, code_couleur) VALUES
(1,  'Préhistoire',                    '#8D6E63'),
(2,  'Antiquité',                      '#C4A265'),
(3,  'Moyen Âge',                      '#7B68EE'),
(4,  'Renaissance',                    '#E8853A'),
(5,  'Classicisme',                    '#4A90D9'),
(6,  'Lumières',                       '#F0B429'),
(7,  'Révolution & Empire',            '#E84545'),
(8,  'Romantisme & Réalisme',          '#52B788'),
(9,  'Belle Époque & Modernisme',      '#E066A8'),
(10, 'Après-guerre',                   '#5FA8D3'),
(11, 'Époque contemporaine',           '#6366f1');

-- Types d'œuvres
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

-- Périodes (dates stockées en texte dans app.js, non convertibles en DATE)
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

-- Œuvres (id, nom, auteur, description, dates, id_1=periode, id_2=type)
INSERT INTO fiche (id, nom, auteur, description, dates, id_1, id_2) VALUES
(1,  'La figuration animale dans les cartoons américains',
     'Divers (Disney, Warner Bros…)',
     'Les dessins animés comme Bugs Bunny, Mickey ou Tom & Jerry utilisent les animaux humanisés pour faire rire et transmettre des valeurs. L''animal devient un miroir de nos comportements humains.',
     '1940-01-01', 'apres-guerre', 2),

(2,  'Le Roman de Renart',
     'Anonyme',
     'Cycle médiéval où Renart, le goupil, rusé et trompeur, défie les puissants (souvent le lion). L''animal symbolise les vices et qualités humaines et sert à critiquer la société féodale.',
     '1180-01-01', 'moyen-age', 3),

(3,  'Dialogues de bêtes',
     'Colette',
     'Conversations entre son chien Toby et son chat Kiki-la-Doucette. Met en valeur la sensibilité animale et leur regard ironique sur l''homme.',
     '1904-01-01', 'belle-epoque', 3),

(4,  'La Métamorphose',
     'Franz Kafka',
     'Gregor Samsa se réveille transformé en insecte. L''animalité devient métaphore de l''exclusion sociale et du rejet familial et professionnel.',
     '1915-01-01', 'belle-epoque', 3),

(5,  'Princesse Mononoké',
     'Hayao Miyazaki',
     'Les esprits animaux et la nature s''opposent à la violence industrielle des hommes. L''animal incarne la force vitale et spirituelle de la nature.',
     '1997-01-01', 'contemporain', 2),

(6,  'La Terre',
     'Émile Zola',
     'Décrit la vie paysanne, où l''animal (le bœuf, le cheval) est outil de travail mais aussi compagnon. Montre la dépendance réciproque homme/animal dans le monde rural.',
     '1887-01-01', 'romantisme', 3),

(7,  'Cannibale',
     'Didier Daeninckx',
     'Des Kanaks racontent avoir été trompés et exhibés comme cannibales au côté d''animaux lors de l''Exposition coloniale. L''homme est réduit à l''état d''animal par le regard colonial.',
     '1998-01-01', 'contemporain', 3),

(8,  'Le Lion',
     'Joseph Kessel',
     'L''histoire d''une petite fille et de son lion apprivoisé en Afrique. L''amitié homme/animal, mais aussi la frontière fragile entre sauvagerie et domestication.',
     '1958-01-01', 'apres-guerre', 3),

(9,  'Croc-Blanc',
     'Jack London',
     'Le parcours d''un loup hybride, entre violence sauvage et apprivoisement par l''homme. Réflexion sur l''instinct animal face à la civilisation.',
     '1906-01-01', 'belle-epoque', 3),

(10, 'Flow',
     'Gints Zilbalodis',
     'Film d''animation où un chat solitaire navigue un monde englouti, accompagné d''autres animaux. Le chat devient un guide silencieux, symbole de résilience et de coopération interespèces.',
     '2024-01-01', 'contemporain', 2),

(11, 'Le Règne animal',
     'Thomas Cailley',
     'Des humains mutent en créatures hybrides animales dans une société en mutation. L''animalité devient métaphore de l''altérité, de la transformation et du lien familial.',
     '2023-01-01', 'contemporain', 2),

(12, 'Melancholia',
     'Victor Hugo',
     'Poème dénonçant le travail des enfants à l''ère industrielle. La machine dévore comme une bête, opposée à l''innocence enfantine.',
     '1853-01-01', 'romantisme', 3),

(13, 'Fresques de la grotte de Lascaux',
     'Artistes préhistoriques (anonymes)',
     'Peintures pariétales représentant aurochs, chevaux, cerfs et autres animaux préhistoriques. L''animalité est sacrée, source de vie, de spiritualité et de mémoire collective.',
     NULL, 'prehistoire', 5),

(14, 'La Ferme des animaux',
     'George Orwell',
     'Roman allégorique où les animaux se révoltent contre les humains, puis reproduisent les mêmes oppressions. L''animalité incarne la lutte sociale et la corruption du pouvoir.',
     '1945-01-01', 'apres-guerre', 3),

(15, 'Grizzly Man',
     'Werner Herzog',
     'Documentaire sur Timothy Treadwell, qui vivait parmi les grizzlys jusqu''à sa mort tragique. L''ours devient miroir de la nature sauvage, à la fois majestueuse et indomptable.',
     '2005-01-01', 'contemporain', 2),

(16, 'Fables',
     'Jean de La Fontaine',
     'Recueil de plus de 240 fables inspirées d''Ésope et de Phèdre. L''animal devient miroir de la société humaine : la ruse (le renard), la naïveté (l''agneau), la force (le lion).',
     '1668-01-01', 'classicisme', 3),

(17, 'Pourquoi les ânes nous font du bien',
     'Isabelle Taubes',
     'Article sur les bienfaits psychologiques et thérapeutiques de l''âne. L''âne comme médiateur du bien-être humain.',
     NULL, 'contemporain', 10),

(18, 'Voyage avec un âne dans les Cévennes',
     'R.L. Stevenson',
     'Récit de voyage où l''âne est un compagnon têtu mais attachant. L''animal incarne la patience, la lenteur et la proximité.',
     '1879-01-01', 'romantisme', 3),

(19, 'Antoinette dans les Cévennes',
     'Caroline Vignal',
     'Une femme en randonnée avec un âne dans un paysage naturel. L''âne comme compagnon de route, miroir des émotions humaines et symbole de liberté intérieure.',
     '2020-01-01', 'contemporain', 2),

(20, 'La sirène à travers les âges',
     'Kiko Herrero',
     'Étude sur l''évolution de cette créature hybride (femme/animal marin). La sirène est un animal imaginaire qui reflète nos fantasmes et nos peurs.',
     NULL, 'contemporain', 10),

(21, 'Le Bestiaire divin de Guillaume, clerc de Normandie',
     'Guillaume le Clerc / éd. M.C. Hippeau',
     'Compilation médiévale où chaque animal, réel ou imaginaire, symbolise une leçon religieuse. L''animal comme langage symbolique du divin.',
     '1210-01-01', 'moyen-age', 3),

(22, 'Sirène argentine',
     'Ève Bertini',
     'Illustration fantastique d''une sirène jouant de la musique sous l''eau. La sirène comme figure hybride entre animal et humain, révélatrice de notre imaginaire et de nos émotions.',
     '2025-01-01', 'contemporain', 5),

(23, 'Les Fleurs du mal — « Le Chat » (poème 34)',
     'Charles Baudelaire',
     'Poème lyrique où le chat est décrit comme un être mystérieux, sensuel et presque sacré. Le chat comme figure énigmatique, miroir du désir et de la beauté intérieure.',
     '1857-01-01', 'romantisme', 3),

(24, '« Dans la tête des chats » — Philosophie Magazine',
     'Octave Lamargnac-Matheron',
     'Article sur la perception, l''intelligence et les comportements des chats. Le chat comme être conscient, autonome et porteur d''une forme d''intelligence animale.',
     '2023-01-01', 'contemporain', 10),

(25, 'Le Chat blanc',
     'Pierre Bonnard',
     'Peinture humoristique où le chat occupe une place centrale, presque disproportionnée, dans un décor minimaliste. Le chat comme figure dominante et expressive.',
     '1894-01-01', 'belle-epoque', 5),

(26, 'Sans famille',
     'Hector Malot',
     'Roman sur les aventures d''un enfant accompagné d''animaux dressés dans un spectacle ambulant. L''animal comme compagnon affectif et partenaire de survie dans une vie nomade.',
     '1878-01-01', 'romantisme', 3),

(27, 'Les Mémoires d''un dompteur',
     'François Bidel',
     'Récit autobiographique sur le travail avec les fauves dans le monde du cirque. L''animal comme figure sauvage à dompter, entre fascination, maîtrise et mise en scène.',
     '1888-01-01', 'romantisme', 3),

(28, 'Affiche « Monsieur Charles avec ses merveilleux lions habillés »',
     'Ch. Krone et fils',
     'Affiche publicitaire montrant des lions costumés dans un spectacle. L''animal comme objet du spectacle, humanisé et détourné pour divertir le public.',
     NULL, 'belle-epoque', 10),

(29, 'L''animal et son biographe (3e partie)',
     'Stéphanie Hochet',
     'Essai contemporain qui interroge la manière dont les écrivains racontent la vie des animaux. L''animal comme sujet digne de mémoire, dont la biographie révèle une singularité propre.',
     '2020-01-01', 'contemporain', 3),

(30, 'Les Contes du chat perché',
     'Marcel Aymé',
     'Recueil de récits pour enfants où deux petites filles dialoguent avec des animaux qui parlent. L''animal comme figure familière et complice, humanisé pour transmettre une morale.',
     '1934-01-01', 'belle-epoque', 3),

(31, 'Le Marché aux chevaux',
     'Rosa Bonheur',
     'Grande toile réaliste représentant la vente de chevaux à Paris, saisissant la puissance et la nervosité des animaux au milieu des hommes. L''animal comme force brute et majestueuse.',
     '1853-01-01', 'romantisme', 5),

(32, 'Les Contemplations — « Mélancholia »',
     'Victor Hugo',
     'Poème dénonçant la souffrance des chevaux de trait, écrasés par le travail et la brutalité humaine. L''animal comme victime de l''exploitation, miroir de l''injustice sociale.',
     '1856-01-01', 'romantisme', 3),

(33, 'Articles bêtes — Dictionnaire philosophique',
     'Voltaire',
     'Voltaire s''interroge sur la condition animale et la frontière entre l''homme et la bête. L''animal comme être sensible, dont la souffrance oblige à repenser la morale humaine.',
     '1764-01-01', 'lumieres', 6),

(34, 'Croire aux fauves',
     'Nastassja Martin',
     'Récit autour des fauves, mettant en avant la fascination et la peur qu''ils inspirent. L''animal comme incarnation du sauvage, force indomptable qui confronte l''homme à ses limites.',
     '2019-01-01', 'contemporain', 3),

(35, 'Peintures des grottes de Chauvet',
     'Artistes préhistoriques (anonymes)',
     'Représentations pariétales de lions, chevaux, bisons et autres animaux tracés avec une maîtrise étonnante (~36 000 av. J.-C.). L''animal comme figure sacrée au cœur des premières formes d''art.',
     NULL, 'prehistoire', 5),

(36, 'Chien et renard',
     'Bruno Andreas Liljefors',
     'Peinture naturaliste montrant la tension entre un chien et un renard dans un paysage nordique. L''animal comme acteur d''une scène de prédation, inscrit dans la nature et ses lois.',
     '1885-01-01', 'romantisme', 5),

(37, 'La grande Ourse',
     'Maêlys Adhémar',
     'Texte où l''animal mythique de la constellation devient métaphore poétique et récit initiatique. L''animal comme figure cosmique et imaginaire, reliant l''humain au ciel et au mythe.',
     NULL, 'contemporain', 3),

(38, 'Un animal doué de raison',
     'Robert Merle',
     'Roman de science-fiction où des dauphins communiquent et raisonnent avec les hommes. L''animal comme intelligence autre, qui remet en cause la suprématie humaine.',
     '1965-01-01', 'apres-guerre', 3),

(39, 'Le Pigeon',
     'Patrick Süskind',
     'Nouvelle où un homme voit sa vie bouleversée par la présence d''un pigeon devant sa porte. L''animal comme révélateur existentiel, déclencheur d''angoisse et miroir des fragilités humaines.',
     '1987-01-01', 'contemporain', 3),

(40, 'Les Animaux dénaturés',
     'Vercors',
     'Roman philosophique sur la frontière entre l''homme et l''animal, à travers la découverte d''une espèce intermédiaire. L''animal comme question ontologique au centre du débat sur l''humanité.',
     '1952-01-01', 'apres-guerre', 3),

(41, 'Le Coq',
     'Marc Chagall',
     'Peinture représentant un coq flamboyant, animal récurrent dans son œuvre. Symbole de fierté, d''identité et de puissance. L''animal comme emblème porteur de valeurs collectives.',
     '1952-01-01', 'apres-guerre', 5),

(42, '« Avec ou sans viande ? Du végétarisme au régime paléolithique »',
     'Laure Belhassen / Eugénie Suner',
     'Entretien avec une diététicienne-nutritionniste sur les différents régimes alimentaires et leurs implications pour la santé et la société. L''animal comme enjeu alimentaire et éthique.',
     NULL, 'contemporain', 10),

(43, '« À propos du végétarisme »',
     'Élisée Reclus',
     'Le géographe et penseur défend le végétarisme comme un choix moral fondé sur le respect des animaux. L''animal comme être sensible appelant à une réflexion éthique.',
     '1901-01-01', 'belle-epoque', 6),

(44, 'Hure de sanglier en églantine — Le Cuisinier parisien',
     'Marie-Antoine Carême',
     'Description et illustration d''un plat sophistiqué de haute cuisine mettant en scène une tête de sanglier décorée artistiquement. L''animal comme objet gastronomique et esthétique.',
     '1828-01-01', 'romantisme', 10),

(45, 'Les Essais — « Apologie de Raymond Sebond »',
     'Michel de Montaigne',
     'Montaigne remet en question la supériorité de l''homme sur l''animal et souligne les ressemblances entre leurs comportements et capacités. L''animal comme miroir de l''homme.',
     '1572-01-01', 'renaissance', 6),

(46, 'L''Animal que donc je suis',
     'Jacques Derrida',
     'Derrida critique la réduction historique des animaux à une catégorie inférieure et interroge la frontière entre humanité et animalité. L''animal comme sujet philosophique révélant nos limites.',
     '2006-01-01', 'contemporain', 6),

(47, 'Le Jardin des délices — panneau de l''Enfer',
     'Hieronymus Bosch',
     'Peinture représentant un univers infernal peuplé de créatures hybrides et d''animaux symboliques participant aux supplices humains. L''animal comme figure fantastique associée aux peurs.',
     '1515-01-01', 'renaissance', 5),

(48, '« Le Chien et son image »',
     'Ésope',
     'Fable où un chien perd son morceau de viande en voulant saisir son reflet dans l''eau. L''animal comme personnage moral illustrant la critique de l''avidité et de la cupidité.',
     NULL, 'antiquite', 3),

(49, '« Le Chien qui lâche sa proie pour l''ombre »',
     'Jean de La Fontaine',
     'Adaptation d''Ésope où un chien perd sa proie en voulant attraper son reflet dans l''eau. L''animal comme instrument moral dénonçant l''illusion et la convoitise humaines.',
     '1668-01-01', 'classicisme', 3),

(50, 'Les Oies cendrées',
     'Konrad Lorenz',
     'Récit scientifique et personnel sur l''observation du comportement des oies, révélant leur intelligence et leurs relations sociales. L''animal comme être intelligent et social.',
     '1988-01-01', 'contemporain', 10),

(51, '« Deux têtes physiognomoniques inspirées par le cheval »',
     'Charles Le Brun',
     'Étude graphique comparant les traits du visage humain et animal pour montrer les correspondances entre physionomie et caractère. L''animal comme modèle d''analyse du visage humain.',
     '1671-01-01', 'classicisme', 5),

(52, 'Comme une bête',
     'Joy Sorman',
     'Roman sur l''obsession d''un apprenti boucher fasciné par la viande et la transformation des animaux en nourriture. L''animal comme corps exploité, révélant la violence de la consommation.',
     '2012-01-01', 'contemporain', 3),

(53, 'L''Intelligence de l''animal',
     'Jacques Vauclair',
     'Essai scientifique montrant les capacités cognitives de nombreuses espèces animales. L''animal comme être pensant, capable d''apprentissage et de raisonnement, remettant en cause la suprématie humaine.',
     '2017-01-01', 'contemporain', 10),

(54, 'Le Bœuf écorché',
     'Rembrandt',
     'Peinture représentant la carcasse d''un bœuf suspendue après l''abattage, dans une scène à la fois réaliste et saisissante. L''animal comme corps sacrifié, rappelant la violence de l''abattage.',
     '1655-01-01', 'classicisme', 5),

(55, '« La Foire aux chats à Ypres »',
     'Adolphe Dinaux',
     'Texte décrivant une fête traditionnelle où des chats étaient jetés du haut d''une tour, pratique aujourd''hui disparue. L''animal comme victime de traditions mêlant spectacle et cruauté.',
     '1847-01-01', 'romantisme', 3),

(56, 'Bouvard et Pécuchet',
     'Gustave Flaubert',
     'Roman satirique dans lequel deux personnages accumulent des savoirs sans vraiment les comprendre, y compris sur les animaux. L''animal comme objet de savoir mal maîtrisé, révélant la naïveté humaine.',
     '1881-01-01', 'romantisme', 3),

(57, 'Alice au pays des merveilles',
     'Lewis Carroll',
     'Roman où Alice rencontre des animaux parlants et fantastiques (le Lapin blanc, la Chenille, le Chat du Cheshire…). L''animal imaginaire comme projection des peurs et désirs de l''homme.',
     '1865-01-01', 'romantisme', 3);
