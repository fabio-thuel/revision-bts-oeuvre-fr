-- 5 questions par œuvre (285 au total)
-- Colonnes : (id_fiche, enonce, bonne_reponse, mauvaise_1, mauvaise_2, mauvaise_3)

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
