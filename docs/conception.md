# Forever RP : note de conception

Addon RP pour WoW Forever (1.60.1, `## Interface: 16001`), nommé « Forever RP ». La « légende » désigne la couche de récits automatiques (section 3.2).

Rédigée le 21/12/2026 à partir d'un premier récapitulatif d'idées et d'une analyse de faisabilité. MSP, TRP3 et MyRolePlay sont volontairement laissés de côté : l'addon a sa propre identité et son propre protocole. Une passerelle MSP pourra venir plus tard.

Statut des faits techniques : ils viennent des dumps d'API de la branche `forever` (Gethe/wow-ui-source, Ketho/BlizzardInterfaceResources), de la KB `ericosg/wow-forever-addons` et du code de TRP3 et Chomp. Une première sonde en jeu (le 21/12/2026, Forgefer, royaume Normal) a confirmé ou corrigé une partie de ces faits ; la conception en tient compte. La section 11 donne les résultats et ce qui reste à vérifier.

---

## 1. Intention

Donner à chaque personnage une **légende** : ce qu'il dit de lui, ce que ses actes racontent, ce que les autres en disent. Et l'aider à **jouer ses interactions** avec naturel.

L'addon doit :
- servir le RP sans le remplacer : il suggère, le joueur décide ;
- marcher sans rien configurer : un personnage qui n'a rien saisi a déjà une légende et des gestes ;
- rester simple : une info-bulle, une fiche, un panneau de gestes ;
- s'adresser à tous, du rôliste confirmé au joueur qui veut juste « faire un peu de RP » ;
- produire un **rendu crédible dans le monde** : aucun chiffre, aucun terme de jeu dans ce qu'on lit en RP (section 4) ;
- **valoir quelque chose même seul** : sur un royaume Normal, comme celui de la sonde, peu de joueurs autour auront l'addon. La légende de son propre personnage, les gestes et le registre des rencontres doivent suffire à lui donner de l'intérêt ; la couche communautaire est un bonus qui grandit avec le nombre d'utilisateurs.

Hors périmètre : classements, notes chiffrées affichées, texte libre écrit sur autrui, diffusion à tout le royaume.

## 2. Contraintes Forever qui façonnent la conception

| Contrainte | Conséquence |
|---|---|
| `SendChatMessage` en SAY, YELL, EMOTE et les emotes exigent un événement matériel hors instance | L'addon ne parle jamais seul : tout geste part d'un clic ou d'une touche. **Mesuré** : un clic sur un bouton simple suffit pour une emote suivie d'une ligne `/e`, sans macro sécurisée (hors combat, hors instance). Une scène plus longue avance d'une étape par clic. |
| Pas de diffusion globale : les canaux nommés sont coupés en royaumes internes, et TRP3 a abandonné cette voie sur Forever. **Mesuré** : YELL est refusé aux messages addon (`InvalidChatType`) | Aucune diffusion, même de proximité. Transports : WHISPER, PARTY/RAID, GUILD. On découvre les autres en les ciblant ou en les survolant, et en groupe ou en guilde. |
| Un whisper adressé au prénom seul est accepté mais n'arrive pas (mesuré) | Toujours adresser un whisper à « Prénom Nom », tel que le donnent `UnitNameUnmodified` ou l'émetteur d'un message reçu. Jamais au prénom seul : il pourrait atteindre un homonyme. |
| Messages addon : 255 octets, préfixe de 16 octets au plus, interdits aux comptes d'essai, bloqués pendant les blocages du chat (`AddOnMessageLockdown`, mesuré en simulation, avec un message en route visiblement perdu). Débit : une rafale de 30 petits messages passe sans refus | Charges utiles courtes, codées. File d'attente pendant les blocages. Toujours lire le code retour de `C_ChatInfo.SendAddonMessage`. Toute demande attend une réponse avec un délai, et se renvoie une fois. |
| Journal de combat fermé | Aucun suivi fin des combats. La légende se nourrit de réputations, de quêtes, de rencontres et de JcJ. |
| Valeurs secrètes (santé, auras en combat, texte du chat pendant les blocages). **Mesuré en simulation** : sous la restriction de carte (donjons, raids), le nom et le GUID des autres joueurs deviennent secrets, et `C_Secrets.ShouldUnitIdentityBeSecret(unit)` le prédit | Rien ne se décide sur une valeur secrète. Le panneau de gestes se masque en combat. On interroge `ShouldUnitIdentityBeSecret` avant de lire une identité. Les compagnons de groupe sont enregistrés quand leur identité est lisible (formation du groupe en ville), et ce qui se passe en donjon est traité à la sortie. |
| Pas de suffixe de royaume (`GetRealmName()` est vide), noms uniques par région avec un nom de famille séparé par une espace. Des joueurs de royaumes internes différents (numéro de royaume différent dans leurs GUID) se croisent dans la même ville | Clé de personnage = **GUID**. Le nom ne sert qu'à l'affichage et à l'adresse des whispers. Le whisper entre royaumes internes reste à vérifier (section 11). |
| Royaume de la sonde en ruleset Normal | Peu de pairs équipés : l'addon doit valoir seul (section 1). |
| SavedVariables écrites au `/reload` ou à la déconnexion, perdues si le jeu plante | Garder peu de données, rien d'irremplaçable. Tout ce qui se recalcule est recalculé. |

Outils natifs utilisés : `C_EncodingUtil` (CBOR, compression, Base64) pour les charges utiles. Pour l'envoi : **Chomp** (licence ISC, déclare 16001), qui découpe les messages de plus de 255 octets et embarque ChatThrottleLib. Le débit mesuré laisse de la marge ; Chomp sert surtout au découpage. Pas besoin de LibSerialize ni de LibDeflate.

## 3. Les quatre couches

### 3.1 Identité (ce que le joueur dit de lui)

Trois champs, tous facultatifs :
- **Nom d'usage** : par défaut, le prénom et le nom de famille du personnage ;
- **Titre** : « Sergent de la Garde », « Herboriste ambulante » ;
- **À première vue** : une phrase sur ce qu'on remarque en le croisant (« Un nain massif, la barbe tressée de fils de cuivre »). 120 caractères au plus.

S'y ajoute un **statut** : en RP, hors RP, ou « ouvert à la conversation ».

L'identité est le seul texte libre de l'addon. Elle n'engage que son auteur.

### 3.2 Légende (ce que ses actes racontent)

Le jeu observe des faits et les écrit sous forme de **rumeurs et de souvenirs**, jamais sous forme de bilan.

**Les faits**

Un fait est une entrée d'un catalogue écrit à la main (section 5.2). Il contient une condition observable, des formulations au masculin et au féminin, une **notoriété** et une contribution aux axes moraux. Exemples :

| Condition observée | Ce qu'on lit |
|---|---|
| Exalté auprès de l'Aube d'argent | « On le compte parmi les champions de l'Aube d'argent. » |
| Haï par Baie-du-Butin, amical avec la Voile sanglante | « Les gens de Baie-du-Butin ne prononcent pas son nom sans cracher. » |
| Chaîne des Défias terminée | « On raconte qu'il était là quand Van Cleef est tombé. » |
| Révéré auprès des Grumegueules | « Les Grumegueules le laissent traverser leurs terres. » |
| En guerre déclarée avec une faction (`atWarWith`) | « Il a choisi de se faire un ennemi des Grumegueules. » |
| Victoires déshonorantes (PNJ civils tués) | « Certains l'accusent d'avoir levé la main sur des innocents. » |
| Rang JcJ élevé | « Un vétéran des escarmouches contre la Horde. » |
| Grand maître d'un métier | « Ses lames se reconnaissent au premier coup d'œil. » |

**La légende affichée** se compose de deux éléments :
- au plus **trois faits**, choisis parmi les plus marquants : notoriété la plus haute, et les plus rares d'abord (règle remplacée dans la prochaine version, section 13) ;
- une **épithète** tirée du fait dominant (« le Défenseur de la Marche », « l'Ami des furbolgs »).

Les faits banals que tout le monde partage (avoir tué Hogger) ne s'affichent jamais.

**Le caractère** (sections 5.3 et 5.4) ne s'affiche jamais comme une position sur une grille. Il colore le ton des phrases : « Un homme de devoir », « Une âme imprévisible », « On le dit sans scrupules ».

**Le joueur garde la main** : il peut masquer n'importe quel fait ou épithète. Il ne peut pas en écrire : la légende reste ce que le monde raconte.

### 3.3 Témoignages (ce que les autres en disent)

Un témoignage est **un trait** choisi dans une liste fermée, donné après une vraie rencontre.

**Les traits** : environ 30, au masculin et au féminin, tous des traits de personnage RP et jamais des jugements sur le joueur.
- Lumineux : fiable, généreux, honorable, courageux, loyal, bienveillant, drôle, sage, discret, charismatique.
- Ombreux : inquiétant, imprévisible, froid, rancunier, arrogant, sournois, impulsif, cupide.
- Neutres : taciturne, curieux, superstitieux, bavard, solitaire, fier.

Pas de « toxique », pas de « nul », pas de note.

**Quand proposer un témoignage**, de façon discrète, avec la possibilité d'ignorer :
- un groupe qui se sépare après au moins 10 minutes ensemble (pour un groupe de donjon, la proposition attend la sortie de l'instance, où l'identité redevient lisible) ;
- un échange commercial terminé (`TRADE_CLOSED` avec échange réel) ;
- des gestes échangés dans les deux sens (section 3.4).

La proposition se formule en RP : « Vous avez fait route avec Aldric. Quel souvenir en gardez-vous ? »

**Règles :**
- un témoignage actif par auteur et par cible, modifiable et révocable ;
- au plus 10 témoignages émis par jour ;
- seuls comptent les témoignages **reçus directement de leur auteur** (l'émetteur fixé par le serveur doit être l'auteur déclaré) ;
- un trait ne s'affiche qu'au-delà d'un seuil : borne basse de Wilson sur la part des témoins qui le citent, au moins 3 témoins.

**Affichage** : « Ceux qui ont voyagé avec lui le disent fiable et généreux. » Le nombre de témoins devient un mot (« quelques-uns », « beaucoup ») ; le chiffre n'apparaît que dans la vue hors RP.

### 3.4 Gestes (aide aux interactions)

Un panneau qui propose des gestes adaptés au moment présent. Ce n'est pas une palette fixe d'emotes.

**Le contexte**, lu hors combat :

| Élément | Source |
|---|---|
| Lien avec la cible : inconnu, déjà croisé, compagnon de route | Registre local des rencontres |
| Nom d'usage de la cible | Son identité, si elle a l'addon |
| Genre de la cible, pour les accords | `UnitSex` |
| Lieu : auberge, ville, nature | `IsResting()`, `GetSubZoneText()` |
| Heure | `GetGameTime()`, corrigée par `C_DateAndTime.IsDayTime()` : le ciel de Forever décide du jour et de la nuit, et son cycle peut changer |
| En groupe ensemble | `UnitInParty`, `UnitInRaid` |
| Faction, race | `UnitFactionGroup`, `UnitRace` |
| Caractère de son propre personnage | Légende (section 3.2) |

**Quatre usages :**

1. **Aborder.** En ciblant un joueur, le panneau propose 4 à 6 gestes : se présenter à un inconnu, saluer chaleureusement un compagnon de route, lever son verre à l'auberge, se méfier de l'autre camp.
2. **Répondre.** Quand quelqu'un fait une emote vers vous (`CHAT_MSG_TEXT_EMOTE`) ou écrit votre nom dans un `/e` (`CHAT_MSG_EMOTE`), une suggestion apparaît : « Aldric vous salue — rendre le salut · s'incliner · ignorer ». C'est l'usage le plus important. Elle disparaît seule après 20 secondes. Ces événements donnent l'émetteur en « Prénom Nom » et son GUID, lisibles en monde ouvert (mesuré sur ses propres emotes).
3. **Jouer une petite scène.** Un enchaînement de gestes et de phrases (emote, puis `/e`, puis `/dire`) : chaque clic joue l'étape suivante.
4. **Saluer les PNJ.** À `GOSSIP_SHOW` ou `QUEST_DETAIL`, un geste envers l'interlocuteur (« s'incline devant le capitaine »), pour jouer aussi en solo.

**La bibliothèque de phrases :**
- rangée par **situation** : rencontre, taverne, commerce, avant le combat, après le combat, adieu, remise de quête, PNJ ;
- quatre **tons de départ** : noble, rustre, mystérieux, jovial. Le joueur choisit un ton, puis modifie ou ajoute ses phrases ;
- des variables : `{cible}` (prénom de la cible), `{salutation}` (bonjour ou bonsoir selon l'heure du jeu), `{lieu}` ; les accords s'écrivent `{masculin|féminin}` pour la cible et `[masculin|féminin]` pour son propre personnage ;
- plusieurs phrases par situation, tirées sans répétition : la même phrase n'est pas reproposée à la même personne avant 30 minutes.

**Lien avec les autres couches** : une interaction jouée dans les deux sens enregistre une rencontre, peut ouvrir un témoignage et, à la longue, le lien « compagnon de route ». Les gestes **ne modifient pas** le caractère : ils sont déclaratifs, donc pas une preuve.

**Envoi** : des boutons simples. Un geste est **soit** une emote du jeu (`C_ChatInfo.PerformEmote(jeton, "Prénom Nom")`, dont le texte du jeu suffit), **soit** une phrase de l'addon, accompagnée ou non d'un mouvement (section 8, « Mouvements »). Les réponses proposent des emotes du jeu et une ligne du ton du joueur.

**Reconnaissance des emotes reçues** : les textes exacts du client (« %s vous fait signe. »), tirés des tables `EmotesText` et `EmotesTextData` de WoW Forever (produit `wowf`, export wago.tools), versions dirigées vers « vous » seulement. `dev/gen_emote_texts.py` les écrit en motifs Lua (`Languages/<langue>/EmoteTexts.lua`).

**Correspondance des réponses** (`Phrases.lua`) : les 238 emotes que le client peut diriger vers vous sont classées en 22 catégories (salutations, respect, adieux, sourires, plaisanteries, moqueries, éloges, remerciements, tendresse, détresse, réconfort, danse, hostilité, grossièretés, peur, regards, discussion, désaccord, demandes, pitreries, boissons, autres). Chaque catégorie propose deux emotes du jeu et, parfois, un geste de la bibliothèque. Dans la fiche (Gestes), le joueur crée ses propres gestes et coche, pour n'importe quel geste, les catégories où il est aussi proposé en réponse. Dans la fiche (Réponses), le joueur choisit les emotes du jeu proposées (6 au plus, parmi toutes celles du client) et les phrases, pour une catégorie entière ou pour une emote reçue précise ; le niveau le plus fin l'emporte, « Rétablir » revient au niveau au-dessus. Les jetons absents du client (`TOAST` sur Forever) sont retirés au chargement. Le registre des rencontres ne garde que des joueurs (GUID `Player-`).

### 3.5 Générateur de phrases

Les gestes ne puisent plus dans des phrases entières mais les composent (`Generator.lua`), dans chaque langue du jeu (section 3.7). Les phrases du joueur restent prioritaires. Les salutations (saluer, se présenter, aborder un PNJ) partagent les listes de `Pieces.lua` ; les six autres gestes ont chacun les leurs dans `PiecesGestures.lua`, pour qu'un bonjour ne se glisse pas dans un adieu.

- Une ligne = **un geste**, parfois **une manière**, parfois **une parole**, rarement les trois.
- Chaque morceau dit dans quelle situation il convient, dans laquelle il ne convient pas, et ce qu'il occupe (main, voix, regard…) : deux morceaux d'une ligne n'occupent jamais la même chose et ne répètent pas un mot voisin.
- Une manière a toujours le personnage pour sujet (« en bâillant », « sans lâcher sa pioche »), jamais un groupe nominal ambigu.
- Un morceau déjà dit laisse la place aux autres ; une même ligne ne revient pas à la même personne avant 30 minutes.

- Un geste qui ne dit pas tout par lui-même (« s'arrête devant… » pour saluer, « incline la tête » pour remercier) est toujours suivi d'une parole ; un geste de départ (« tourne les talons ») ne l'est jamais.
- Rien n'affirme ce que l'addon ne peut pas savoir : ni butin, ni blessure, ni raison du remerciement.

**Relecture.** Les tests ne voient que la forme ; le sens se relit. `node dev/sample.mjs 288 <graine> [gestes] [race]` tire des lignes dans des situations variées, chaque ton, chaque geste et chaque peuple à tour de rôle. Seuil retenu avant de publier une nouvelle série de morceaux : au plus 3 lignes fausses sur 200 (ou 6 sur 288), jugées par quelqu'un d'autre que leur auteur (borne basse de Wilson à 95 %).

La situation tient compte :
- **de soi** : race, sexe, classe, métiers appris, monture, nom d'usage ;
- **du joueur ciblé** : race, sexe, classe, écart de niveau, même guilde, rencontres passées ;
- **du PNJ ciblé** : sa fonction (ligne sous son nom : aubergiste, forgeron, marchand, garde, écuries, maître, pêcheur, banquier) et l'accueil qu'il réserve au personnage (réputation) ;
- **du lieu et de l'heure** : auberge, ville, nature, froid, chaleur, terres maudites, matin, jour, soir, nuit.

Les métiers et les réputations d'un **autre joueur** ne sont pas lisibles par un addon : ils ne pourront servir qu'avec l'échange de légendes entre joueurs équipés (section 6).

### 3.6 La voix des peuples

Le personnage parle comme les siens (voix des packs de langue), sans que le joueur ait rien à régler. La voix ne touche que ce qui est entre guillemets, jamais le geste, les noms ni les phrases du joueur.

- **Des paroles du peuple**, pour chaque geste : jurons, saluts et images (« Ishnu-alah », « Throm-Ka », « Que la Terre-mère vous garde », « Khaz Modan »). Elles font une parole sur deux (trois sur dix à l'essai, et l'on n'entendait pas les peuples), une dizaine de choix par geste pour ne pas tourner au tic.
- **Une façon de parler que l'on entend** : « et dit en roulant les r », « et gronde », « et dit d'une voix caverneuse ».
- **Un accent**, léger, qui doit rester lisible :

| Peuple | Accent |
|---|---|
| Trolls | aux tons rustre et jovial : « Z'avez », « j' », plus de « ne » |
| Nains | au ton rustre : plus de « ne », « j' », « v'là », « p'tit » ; au ton jovial, seulement un « j' » |
| Elfes de la nuit, Éolides | rien d'élidé, même au ton rustre : « Tu n'es pas du coin, toi. » |
| Taurens, morts-vivants | jamais d'exclamation, même au ton jovial |
| Humains, gnomes, orcs | vocabulaire et images seulement |

**D'où viennent ces voix.** De la lecture d'environ 9 700 textes français de PNJ, triés par race (`dev/npc_voices.py`). Seuls les nains et les trolls y avalent leurs mots (3 et 6 % des « je », contre moins de 1 % ailleurs) ; les gnomes s'exclament le plus (27 % des phrases), les elfes et les taurens le moins (10 %) ; les morts-vivants sont secs (« Décevant. »). Les formules rituelles sont celles du jeu. Les Éolides, propres à Forever, n'y figurent pas : leurs phrases suivent les quelques-unes connues en anglais. Rien n'est recopié : on s'imprègne, puis on écrit.

### 3.7 Les langues

Le client de Forever existe en anglais, français, allemand, espagnol (Espagne et Amérique latine), portugais du Brésil, russe, coréen, chinois simplifié et traditionnel ; l'italien y reste en anglais. **Aucun texte n'est écrit dans le code** : chaque langue a son pack, un dossier de `ForeverRP/Languages/` (`Interface.lua`, `Legend.lua`, `Pieces.lua`, `EmoteTexts.lua`, et `Journal.lua` quand elle a des brouillons), chargé seulement par le client concerné (l'anglais, langue de repli, toujours). Le code garde les conditions, les identifiants et les règles ; `dev/check_texts.mjs`, lancé avec les tests, refuse tout texte ailleurs. Le français, plus long, est réparti en davantage de fichiers ; l'espagnol sert aux deux clients, seuls les textes d'emotes du Mexique sont à part.

- **Écrite, pas traduite.** Un accent, une blague ou un juron ne se traduisent pas (le nain anglais dit « ye » et « lass »). On lit d'abord les PNJ de la langue (`python3 -I dev/npc_voices.py <langue> <dossier>`), sauf en portugais, absent de cette base. Les noms de lieux, de peuples et de factions sont ceux du client.
- **La grammaire est réglable** (`Languages.lua`) : guillemets, ordre du geste et de la manière (coréen, chinois), particules coréennes, cas russes, contractions, dates, répétitions sans espaces entre les mots.
- **Seuil.** Une langue est retenue quand un lecteur qui ne l'a pas écrite trouve au plus 6 lignes fausses sur 288. Quand l'auteur ne voit plus ses fautes, un éditeur neuf reprend le fichier entier, pas un tirage.
- Marche à suivre : `dev/LANGUAGES.md`.

## 4. Règles de rendu RP

C'est ce qui décide de la qualité perçue. Chaque texte produit par l'addon doit les respecter, et les tests le vérifient (section 10).

1. **Le point de vue d'un habitant du monde.** On n'écrit que ce qu'un témoin dans le monde pourrait savoir ou avoir entendu. Jamais de termes de jeu : ni niveau, ni exalté, ni quête, ni donjon, ni points, ni XP, ni « victoire honorable ». Les réputations se disent en rapports humains (« le laissent traverser leurs terres », « le reçoivent comme l'un des leurs »).
2. **La certitude suit la confiance.** Peu d'indices : modalité prudente (« On murmure que… », « Certains disent… »). Beaucoup d'indices : affirmation (« Tout le monde sait que… »). Pas assez : « On ne sait pas grand-chose de lui par ici. »
3. **Proportion.** Un personnage débutant n'a pas de légende épique. Les faits ont une notoriété minimale pour être affichés, et l'épithète n'apparaît qu'à partir d'une notoriété suffisante. Sinon : « Un visage encore inconnu. »
4. **Accords et pronoms justes.** Masculin et féminin pour chaque phrase et chaque trait, selon `UnitSex` ou le genre transmis dans l'identité. Pronoms plutôt que répétition du nom.
5. **Stabilité.** Pour un même fait et une même personne, la formulation choisie reste la même d'un survol à l'autre (tirage fixé par GUID et fait). La légende ne doit pas « clignoter ».
6. **Le temps qui passe.** Seuls les **événements** (quêtes, actes) ont une forme au passé (champ `past` du catalogue), racontée quand le fait a plus de deux mois (« On raconte qu'autrefois, il… »). Les **états** (réputations, métiers) restent au présent. Un fait sans date (connu avant l'addon) se raconte sans repère temporel.
7. **Sobriété.** Trois faits au plus, une épithète, deux traits. Phrases courtes. Pas de superlatifs en série.
8. **Les gestes commencent par un verbe.** `/e` préfixe le nom du personnage : on écrit « porte deux doigts à son front, l'air las », pas « Borin porte… ». Présent, troisième personne.
9. **Ton cohérent avec le caractère.** Un personnage au caractère sombre ne se voit pas proposer de gestes niais par défaut. Le ton choisi par le joueur l'emporte toujours.
10. **Deux vues séparées.** La vue RP (info-bulle, fiche) n'a que du texte. La vue hors RP (bouton « Pourquoi ? » sur la fiche) donne les sources, dates et chiffres, pour l'explicabilité.

Exemple d'info-bulle :

```
Aldric Ventegris, le Défenseur de la Marche
« Un homme au regard fatigué, toujours armé. »
On le compte parmi les champions de l'Aube d'argent.
Ceux qui ont voyagé avec lui le disent fiable et taciturne.
```

## 5. Le moteur de légende

### 5.1 Sources

| Source | API | Moment |
|---|---|---|
| Réputations : palier, `atWarWith` | `C_Reputation.GetFactionDataByIndex` / `GetFactionDataByID` | Photo à chaque connexion |
| Reculs et gains de réputation | `FACTION_STANDING_CHANGED`, `CHAT_MSG_COMBAT_FACTION_CHANGE` (non secrets) | En direct |
| Quêtes rendues | `C_QuestLog.GetAllCompletedQuestIDs` (historique complet, sans dates), `QUEST_TURNED_IN` | Photo et direct |
| JcJ | `GetPVPLifetimeStats` (victoires honorables, rang), `GetPVPSessionStats` (dont `dishonorableKills`) | Écart de session à chaque déconnexion |
| Rencontres de boss | `ENCOUNTER_END` | En direct |
| Métiers | `C_SkillInfo` / API des métiers Forever (à confirmer) | Photo |

À écarter : le journal de combat, `PARTY_KILL` sur les PNJ (GUID de créature brouillés, peut-être secrets en combat), les emotes comme preuve morale.

### 5.2 Catalogue de faits

Un fichier Lua de données, écrit à la main, versionné avec l'addon. Pour chaque fait :

```lua
{ id = 12, cond = { faction = 529, minReaction = 8 },           -- Aube d'argent, exalté
  notoriety = 4, axes = { good = 3, law = 2 },
  m = { "On le compte parmi les champions de l'Aube d'argent." },
  f = { "On la compte parmi les championnes de l'Aube d'argent." },
  epithet = { m = "le Champion de l'Aube", f = "la Championne de l'Aube" } }
```

Ordre de grandeur pour la première version : 30 lignes de factions, 30 à 50 chaînes de quêtes marquantes, une dizaine de faits JcJ, de métiers et de boss. Aucune donnée tirée de Questie, qui est sous GPLv3. Les identifiants de faction et de quête sont à vérifier sur Forever.

### 5.3 Caractère (deux axes internes)

- **Bien ↔ Mal** et **Loyal ↔ Chaotique**, chacun dans [−1, 1] : `tanh(Σ contributions / k)`.
- Les réputations comptent par **palier atteint**, pas en points bruts, pour qu'un long farm ne domine pas.
- Les quêtes pèsent surtout sur l'axe Loyal (servir une autorité), peu sur l'axe moral : en Vanilla, presque toutes sont héroïques du point de vue de son camp.
- Signaux Mal forts : reculs de réputation volontaires, `atWarWith`, victoires déshonorantes.
- **Confiance** = somme des poids absolus observés. Sous un seuil, le caractère n'est pas affiché.

Repères de départ pour les factions, à caler sur des données réelles :

| Faction | Bien ↔ Mal | Loyal ↔ Chaotique |
|---|---|---|
| Aube d'argent | + bien | + loyal |
| Capitales de son camp | neutre | + loyal |
| Cercle cénarien, Grumegueules | + bien (léger) | neutre |
| Cartel Gentepression | neutre | chaotique (léger) |
| Ravenholdt | mal (léger) | + chaotique |
| La Voile sanglante | + mal | + chaotique |

### 5.4 Calcul

- Le caractère et la légende **ne sont pas stockés** : on les recalcule à chaque connexion à partir de la photo et du catalogue. Corriger un poids ou une phrase s'applique tout de suite.
- L'historique enregistré se limite aux **écarts entre deux photos** et aux événements en direct (date, fait, contribution). C'est ce qui permet de dater les faits et d'alimenter la vue « Pourquoi ? ».

## 6. Communication

### 6.1 Transport

- Préfixe addon unique, par exemple `FOREVERRP1`. Le chiffre est la version majeure du protocole.
- **WHISPER** à la demande, en ciblage ou au survol d'un joueur, adressé à « Prénom Nom ». **PARTY**/**RAID** et **GUILD** pour une annonce de présence légère. Ni canal nommé, ni YELL (refusé).
- Chomp pour le découpage et le débit. Charges utiles en CBOR, compressées, en Base64 (`C_EncodingUtil`).
- Avant chaque envoi : `C_ChatInfo.InChatMessagingLockdown()`. Si c'est bloqué, mise en file d'attente pour après.
- Une demande `Q` sans réponse au bout de 5 secondes est renvoyée une fois, puis abandonnée : un message en route au moment d'un blocage peut être perdu.

### 6.2 Messages

| Code | Sens | Contenu |
|---|---|---|
| `Q` | Demande de légende | version du protocole, révision connue de la cible |
| `L` | Légende | révision, identité (nom d'usage, titre, à première vue, statut, genre), identifiants des faits affichés, épithète, caractère arrondi en tons |
| `N` | Rien de neuf | révision inchangée |
| `T` | Témoignage | auteur (= émetteur), cible (GUID), trait, contexte (groupe, commerce, gestes), date, ou révocation |
| `H` | Présence | version, révision (en groupe ou en guilde) |

On transmet des **identifiants de faits**, pas des phrases : c'est le client qui lit qui les rédige, dans sa langue, avec ses accords. Le catalogue est donc le même partout, et une légende tient en quelques dizaines d'octets.

Limites : au plus une demande `Q` par personnage toutes les 5 minutes. Cache local des légendes reçues, avec leur révision.

### 6.3 Témoignages : propagation

- **Première version** : l'auteur envoie son témoignage directement à la cible (WHISPER). La cible le garde et le joint à sa légende (`L`), avec l'auteur.
- Côté lecteur, un témoignage relayé par la cible n'a pas la garantie d'origine : la cible pourrait inventer des témoins flatteurs. Il est donc affiché comme « on raconte… », avec une confiance plus faible, et ne compte dans le seuil de Wilson que si le lecteur l'a lui-même reçu directement de son auteur, ou s'il vient de membres de sa guilde.
- **Plus tard**, éventuellement : réplication entre membres d'une même guilde (`GUILD`), avec inventaire des identifiants et demande des manquants.

C'est une limite connue et assumée : sans autorité centrale, le système réduit les abus, il ne les empêche pas.

## 7. Persistance

- `ForeverRPDB` (compte) : catalogue local de phrases du joueur, réglages, cache des légendes reçues (purgé après 60 jours sans rencontre), registre des rencontres (GUID, dates, nombre de rencontres, dernier contexte).
- `ForeverRPDB.settings` : réglages de la page Options > AddOns > Forever RP (`Options.lua`, contrôles natifs du jeu), seulement ceux que le joueur a changés. Statut et ton restent propres au personnage.
- `ForeverRPCharDB` (personnage) : identité, faits masqués, historique daté des faits, témoignages reçus et émis.
- Volumes visés : quelques centaines de personnages en cache, une centaine de témoignages. Au-delà, on supprime les plus anciens.

## 8. Interface

- **Info-bulle** au survol d'un joueur qui a l'addon : 3 ou 4 lignes (section 4). Pour un joueur qui ne l'a pas, une seule ligne tirée du registre local des rencontres, s'il y en a une (« Déjà rencontré : Forgefer, il y a 3 jours. »).
- **Fiche** (`/frp`) : légende, identité, et le bouton « Pourquoi ? » pour la vue hors RP. Ni la fiche ni le journal n'ont de réglage : tout est dans les options.
- **Gestes** : une seule source à la fois est proposée, dans cet ordre : réponse à une emote reçue (20 secondes), PNJ qui vous parle, cible (`GestureFrames.lua`). Le joueur choisit où elle s'affiche (`GestureViews.lua`), et chaque placement a ses options :
  - **au-dessus des barres d'action** (par défaut) : une barre au milieu de la rangée du bas (barre principale, menu, sacs), posée sur la plus haute des barres qu'elle rencontre et sur la barre d'incantation si elle est à sa place d'origine, décalée si elle couvrait la discussion ; elle suit le Mode Édition ;
  - **contre la discussion** : la même barre, au-dessus, en dessous (s'il y a la place) ou en colonne à droite ;
  - **bouton sur la cible** : un bouton rond, un menu ;
  - **roue** : rien à l'écran, une touche à maintenir (ou à presser) ouvre une roue autour de la souris.
- Avec le bouton ou la roue, les réponses et le PNJ qui n'est pas la cible gardent une barre : celui qui vous fait signe n'est pas toujours votre cible. Sans touche attribuée, la roue laisse place à la barre.
- La barre est masquée en combat et quand il n'y a rien à faire. Elle ne change pas sous la souris, et rien ne s'affiche pendant une seconde après une réponse : un clic n'atteint jamais une autre personne que celle visée.
- **Mouvements** (`Moves.lua`) : sur Forever, seules les emotes du jeu font bouger le personnage (93 sur 255, tables `Emotes` et `EmotesText`), et chacune écrit sa propre ligne, qu'un addon ne peut ni changer ni masquer chez les autres. Un geste donne donc, au choix du joueur, en général ou geste par geste : le mouvement et la phrase entière en /e (par défaut) ; le mouvement et les seules paroles en /dire ; la phrase entière sans mouvement. Le mouvement est celui qui convient aux mots de la phrase (tête, révérence, verre levé…), sinon celui du geste ; le joueur peut en choisir d'autres, tirés au sort s'il y en a plusieurs. Chez celui qui reçoit, le mouvement et la phrase qui le suit comptent pour un seul geste.
- **Touches** (`Bindings.xml`) : roue, gestes 1 à 6, fiche, journal. Aucune n'est attribuée d'avance.
- **Réglages** (Options > AddOns > Forever RP) : page générale (statut, ton, fenêtres), puis Identité, Gestes, Phrases, Mouvements, Réponses, Légende, Infobulles, Journal. Les pages à cases et à listes sont celles du jeu (`Options.lua`) ; les textes et les listes changeantes ont les leurs (`OptionsPages.lua`), enregistrées en quittant le champ.

## 9. Consentement, vie privée, abus

- Chaque couche peut être **masquée aux autres** : identité, légende, témoignages. Par défaut, tout est visible sauf les témoignages reçus, que le joueur active lui-même.
- **Ignorer** quelqu'un : on ne voit plus ses témoignages et on ne lui envoie plus rien.
- Un joueur peut **effacer** un témoignage reçu de sa propre légende. Il reste chez son auteur, mais n'est plus relayé.
- Traits négatifs limités à des traits de personnage. Pas de texte libre sur autrui.
- Statut « hors RP » : aucune suggestion de geste, aucune proposition de témoignage.
- L'interface le dit clairement : témoignages non vérifiables, système sans autorité centrale.

## 10. Tests

Dans `dev/` : fengari sous Node, faux client strict, `check_globals.py`.
- **Catalogue** : chaque fait a une version masculine et une féminine. Aucun terme de jeu (liste : niveau, exalté, révéré, quête, donjon, réputation, XP, points, « victoire honorable »… ; le mot « honorable » seul reste permis, c'est un trait de la section 3.3). Les identifiants de faction et de quête existent dans les dumps Forever.
- **Moteur** : photo de réputations, puis liste de faits et caractère attendus. Stabilité des formulations par GUID.
- **Protocole** : chaque message codé tient dans le budget prévu. Aller-retour d'encodage. Refus d'un `T` dont l'auteur n'est pas l'émetteur.
- **Gestes** : substitution des variables et accords. Pas de répétition dans la fenêtre de 30 minutes.

## 11. Hypothèses sondées en jeu

La sonde de l'addon (`/frp probe`, `rate`, `ping`, `click`, `simulate`) a été lancée le 21/12/2026. Questions de départ :
1. Ruleset du royaume (`C_GameRules`), qui fixe la densité de rôlistes, et `C_ChatInfo.AreOutgoingAddonChatMessagesRestricted()`.
2. Messages addon en WHISPER entre deux comptes payants (attendu : ça marche, d'après les tickets TRP3), et débit réel avant `AddonMessageThrottle`.
3. `InChatMessagingLockdown()` en donjon à 5, en dehors des boss.
4. Le GUID et le nom des autres joueurs deviennent-ils secrets en contexte restreint ?

   Sans accès à un donjon, `/frp simulate` force tour à tour les restrictions Chat, Encounter, Combat et Map (réglages `addon*RestrictionsForced`, non conservés par le client) pour les questions 3 et 4. C'est une approximation : les résultats sont notés comme simulés.
5. Un clic permet-il une emote puis un `/e`, ou un seul appel par clic ?
6. Format de `CHAT_MSG_TEXT_EMOTE` et de `CHAT_MSG_EMOTE` depuis la suppression des noms de royaume. Comment reconnaître quelle emote a été reçue (comparaison aux chaînes `EMOTE*` localisées) ?
7. Les victoires déshonorantes existent-elles sur Forever ?
8. Identifiants de faction et de quête de Vanilla valides sur Forever.
9. API des métiers disponible pour le niveau de compétence.

### Résultats de la sonde du 21/12/2026

Un paladin nain de niveau 15 à Forgefer, hors groupe et hors guilde. Les points 3 et 4 sont **simulés** (réglages `addon*RestrictionsForced`).

| Question | Résultat |
|---|---|
| 1. Ruleset | Normal (ni RP, ni JcJ, ni Hardcore). `GetRealmName()` est vide. `AreOutgoingAddonChatMessagesRestricted()` vaut vrai, mais le `/e` envoyé au clic passe : son sens reste flou. |
| 2. WHISPER | À soi-même par « Prénom Nom » : accepté, reçu, aller-retour 480 ms. Par le prénom seul : accepté mais jamais reçu, **ne jamais l'utiliser** (le message peut partir vers un homonyme). Entre deux comptes : pas encore testé. Rafale de 30 messages : tous acceptés et reçus, aucun refus de débit. |
| YELL | **Refusé** (`InvalidChatType`) en monde ouvert : pas de diffusion de proximité par les messages addon. Restent WHISPER, PARTY/RAID et GUILD. |
| 3. Blocage du chat (simulé) | Restriction Chat forcée : `InChatMessagingLockdown()` vrai, envoi refusé (`AddOnMessageLockdown`), et un message en route juste avant semble perdu. Restrictions Combat, Encounter et Map forcées seules : envoi et réception normaux. |
| 4. Identité des autres (simulé) | Restriction Map forcée : GUID et nom de la cible **secrets**, et `C_Secrets.ShouldUnitIdentityBeSecret("target")` le prédit. Combat et Encounter forcées : rien de secret. Vrai combat en monde ouvert : pas encore mesuré. |
| 5. Un clic | Un **bouton simple** envoie l'emote (`PerformEmote` renvoie `false`, mais l'emote est jouée) puis la ligne `/e`, sans blocage. La macro sécurisée fait de même. Les gestes n'ont pas besoin de boutons sécurisés, du moins hors combat et hors instance. |
| 6. Emotes reçues | Émetteur au format « Prénom Nom », GUID lisible, cible vide ou « Prénom Nom ». Seules ses propres emotes ont été vues ; celles des autres restent à observer. |
| 7. Victoires déshonorantes | `GetPVPSessionStats` répond (0, 0) : l'API existe, la valeur n'est pas observée. |
| 8. Identifiants de faction | 469 (Alliance), 69 (Darnassus), 54 (Gnomeregan), 47 (Forgefer), 72 (Hurlevent) : identiques à Vanilla. 117 quêtes rendues lues. |
| 9. Métiers | `C_SkillInfo.GetSkillLineInfo` donne nom, rang et rang maximal (Forge 60, Secourisme 57…). |

Autre constat : le GUID d'un joueur croisé porte un autre numéro de royaume que celui du personnage. Des royaumes internes différents cohabitent donc dans la même zone.

### Reste à vérifier

1. Whisper addon vers **un autre joueur** qui a l'addon (`/frp ping`), dont un joueur d'un autre royaume interne.
2. Identité d'une cible pendant un **vrai combat** en monde ouvert.
3. **Emotes d'autres joueurs** : vérifié le 23/12/2026. « Prénom Nom vous remercie. », reconnues par le texte du client ; la bulle de réponse s'est ouverte et `PerformEmote` a visé le bon joueur.
4. Ce que bloque réellement `AreOutgoingAddonChatMessagesRestricted()`, qui vaut vrai sans empêcher le `/e` au clic.
5. Comportement réel en donjon, si l'occasion se présente : la simulation force les restrictions une par une, alors qu'un donjon les combine.

## 12. Étapes

1. **Légende locale** : catalogue de départ, moteur, info-bulle et fiche sur son propre personnage, vue « Pourquoi ? ». Faite dans la 0.1.0 : `Catalog.lua` (capitales, factions marquantes, métiers, JcJ, deux quêtes ; textes fr et en avec accords `{m|f}`), `Engine.lua`, `Sheet.lua` (`/frp`). Une ville natale honorée est trop banale pour être racontée ; le palier le plus haut d'un même sujet l'emporte. 
2. **Gestes** : réponses en un clic aux emotes reçues, puis bibliothèque de phrases et tons, puis panneau contextuel. Fait dans la 0.1.0 avec l'identité (3.1), le statut, le registre des rencontres et la fin de l'étape 1 (variantes, passé des événements) ; pas encore les petites scènes (usage 3). À vérifier en jeu : le nom de cible de `PerformEmote`, et les emotes reçues d'autres joueurs.
3. **Légende enrichie, gestes situés et journal** (prochaine version publiée) : sections 13 et 14.
4. **Échange entre deux clients** (repoussé : pas de second joueur pour l'essai) : `/frp ping` avec un second joueur (section 11, « Reste à vérifier »), puis `Q`/`L`/`N` en WHISPER, cache, info-bulle des autres.
5. **Témoignages** : propositions après rencontre, `T`, seuil de Wilson, consentement.
6. **Plus tard** : réplication en guilde, liens « compagnon de route », passerelle MSP.

## 13. Prochaine version : légende enrichie et gestes situés

Décidé le 22/12/2026. L'addon s'adresse à des inconnus et doit intéresser un joueur seul à l'avoir ; l'échange et les témoignages attendent.

**Légende** : plus de 200 faits, contre une quarantaine. Si la portée est trop grande, c'est ce nombre qui cède (100 à 150 faits bien écrits).
- Grandes quêtes des deux camps, y compris à bas niveau ; quêtes de classe et de peuple ; factions ; paliers de métiers.
- Voyages : lieux lointains ou dangereux, capitales ennemies, coins reculés, palier de grand voyageur. Pas les zones de départ.
- Donjons, raids et boss : par les statistiques du jeu (dernier boss de chaque donjon, victoires passées comprises) et par les quêtes rendues. La victoire enregistrée en direct s'y ajoute, signalée comme non essayée.
- Trois faits montrés : le plus renommé, le plus récent, puis un sujet différent des deux autres. Remplace la règle de la section 3.2.

**Gestes** : ils tiennent compte
- de l'équipement : capuche, cape, gants, arme ou bouclier ne sont cités que portés et affichés ;
- de la météo ;
- de l'état du personnage : sortant d'un combat, revenant d'entre les morts (la santé est secrète) ;
- de sa propre légende : environ une parole sur dix, jamais un fait masqué.

**Ordre** : sonde ; gestes situés ; quêtes et factions ; métiers, voyages et donjons ; allusions à la légende. Chaque lot est essayé en jeu en français. Les neuf autres langues ne sont écrites qu'une fois le contenu figé.

**Relecture** : chaque fait est lu par un relecteur indépendant, dans chaque langue. Les gestes gardent le seuil de 6 lignes fausses au plus sur 288.

**Publication** : après quelques soirées de jeu en français sans erreur au journal, sur GitHub et CurseForge, à la main. Les langues non relues par des natifs sont signalées.

### Lot 1, gestes situés

`Languages/frFR/PiecesSituation.lua` ajoute aux gestes des actes, des manières et des paroles liés au moment ; `Generator.lua` fournit les drapeaux :
- **temps**, dehors seulement : `pluie`, `neige`, `sable` ;
- **moment** : `aprescombat` (une minute), `revenant` (dix minutes après le retour à la vie) ;
- **équipement porté** : `cape`, `capuche` (coiffe de tissu ou de cuir), `casque` (mailles ou plaques), `coiffe`, `gants`, `ceinture`, `bottes`, `metal` (torse), `arme`, `epee`, `hache`, `masse`, `dague`, `baton`, `bouclier`.

Un acte ou une manière qui cite une pièce d'équipement exige son drapeau, et un test le vérifie en français. Depuis le 23/12/2026, les dix langues ont leurs morceaux situés, et un test exige que chaque moment et chaque équipement soit servi.

Relu par deux agents indépendants : 12 lignes fausses sur 288, puis 6 sur 288 après corrections ; les dernières remarques ont été appliquées. Pas encore essayé en jeu.

### Lots 2 à 4, légende enrichie (français)

`Deeds.lua` ajoute environ 240 faits à ceux de `Catalog.lua` : actes, donjons, classes, métiers, factions, voyages, habitudes. Les quêtes ont été contrôlées dans la table `QuestV2` du client Forever ; les données d'AzerothCore n'ont servi qu'à les trouver et à savoir de quoi elles parlent.

**Conditions nouvelles** (`Engine.lua`) : `stat` (statistiques du jeu : morts des derniers boss, vols, duels…), `map` et `zones` (au moins trois morceaux de carte découverts), `city` (capitale ennemie où l'on est entré, notée à l'arrivée), et `any` (un même acte prouvé par une quête ou par une statistique, avec un seul sujet à masquer).

**Date** : un fait n'est daté que s'il a été cherché auparavant et ne tenait pas. Un fait apporté par une nouvelle édition du catalogue (`edition`), ou prouvé par des statistiques arrivées en retard, est ancien : ni date, ni brouillon. `ForeverRPCharDB.lookedFor` garde, par source, la dernière édition examinée.

**Trois faits racontés** : le plus renommé, le dernier daté, puis un d'un autre genre (`kind`). À renom égal, l'ordre est propre au personnage et stable.

**Allusions** (`Journal.lua` de chaque langue, `Generator.lua`) : une parole sur dix dans les saluts, retrouvailles et toasts cite un acte racontable (`matter`), jamais un fait masqué ni trop grand pour le personnage.

### Troisième édition et autres langues (23/12/2026)

À la demande de l'utilisateur, sans attendre la validation complète du français : le plus de variété possible, tirée de tout le contenu du jeu.

- **258 histoires de plus** (`edition = 3`), réparties par région et par camp, plus les classes et les métiers. Chacune vient du texte de sa quête, présente dans `QuestV2` ; ni quête répétable, ni simple course. L'édition 3 évite qu'un acte ancien, inconnu de l'édition 2, soit pris pour un acte du jour.
- **Toutes les langues** racontent les trois éditions, ont leurs brouillons et leurs allusions. Un test refuse une langue incomplète (`FRP.untold`). Les gestes situés aussi (`PiecesSituation.lua`).
- **Noms** : tables du client (`AreaTable`, `Faction`, `Achievement` pour les maîtres de donjon), puis textes des quêtes (AzerothCore), puis Wowhead pour le portugais, le coréen et une partie du chinois traditionnel. En allemand, le client de Forever mêle noms traduits et noms anglais : certains noms de personnages peuvent différer de ceux du jeu.

### Quatrième édition, personnages et lieux (23/12/2026)

Demande de l'utilisateur : exploiter toutes les quêtes et ressources du jeu, dans toutes les langues.

- **Registre** : les 5 636 quêtes du client ont été lues et classées (à raconter, déjà racontée, étape, doublon, simple lieu, à écarter).
- **906 histoires de plus** (`edition = 4`), quêtes propres à Forever comprises : 1 494 faits en tout. Une histoire que plusieurs quêtes peuvent prouver (`any`) doit être vraie avec chacune prise seule : variantes de camp ou de classe, jamais les étapes d'une suite.
- **Caractère** : à partir de la troisième édition, un acte bienveillant pèse un quart, et tous ensemble 1,5 au plus (`ORDINARY`, `Engine.lua`) : ils ne suffisent jamais à rendre « bon et généreux ». Sur 60 personnages simulés avec 50 histoires, 18 le sont, contre 56 avec le quart seul.
- **717 personnages** (`People.lua`) : des paroles écrites pour eux, reconnus par leur identifiant de créature, dites environ six fois sur dix ; sinon les paroles ordinaires.
- **604 lieux nommés** (`Spots.lua`) : un brouillon quand on y reste 20 secondes, deux par jour au plus, gardés ou non, une fois par lieu. En combat, il attend la fin.
- **Fêtes** du calendrier : gestes, paroles et un brouillon par fête, selon la date de l'ordinateur.
- **Noms** : ceux du client Forever (tables et infobulles de la version Forever de Wowhead, dans chaque langue), y compris ceux qu'il laisse en anglais. Aucun texte de quête n'est dans le dépôt.
- **Méthode** : chaque texte écrit par un agent, relu par un autre face aux données du jeu. Pas de relecture par des locuteurs natifs. Certaines quêtes de Forever ne sont connues que par leur titre et leur objectif.

### À sonder : livres et objets célèbres

`/frp probe` et les relevés passifs (`Probe.lua`) disent désormais quel livre on lit (`ITEM_TEXT_READY`), ce qu'on porte, ce qu'on ramasse et si l'équipement d'un autre joueur est lisible. Selon les résultats : un brouillon à la lecture d'un des quelque 380 livres et écriteaux connus, et une centaine d'objets célèbres dans la légende et les gestes.

### Résultats de la sonde du 23/12/2026

Paladin nain de niveau 16, Loch Modan. `/frp probe` et une demi-heure de jeu, sans erreur au journal.

| Question | Résultat |
|---|---|
| Équipement porté | Lisible : objet, matière (tissu, mailles…) et type d'arme de chaque emplacement. |
| Heaume et cape affichés | `ShowingHelm()` et `ShowingCloak()` répondent faux tous les deux, alors que la cape portée se voit à l'écran : réponse fausse, l'addon s'en tient à ce qui est porté. |
| Météo | `WEATHER_CHANGED` se déclenche, type et intensité lisibles. Neige relevée à Dun Morogh et à Loch Modan (type 2) ; pluie et sable restent à observer. |
| Lieux découverts avant l'addon | Lisibles par zone (Dun Morogh 18 morceaux de carte, Loch Modan 11). Quatre zones donnent 1, dont Reflet-de-Lune, sans doute jamais visitée : un seul morceau ne prouve rien. Les capitales donnent toujours 0. |
| Boss vaincus avant l'addon | **Oui** : une statistique par donjon, celle de son dernier boss (VanCleef 63570, Arugal 1092, Archaedas 6142, Drakkisath 1096, Onyxia 1098…), et les nouveaux donjons de Forever. `--` tant qu'il n'est pas vaincu. |
| Autres statistiques | 197 en tout : morts, quêtes, trajets aériens, coups fatals, duels, poissons pêchés, métiers, champs de bataille… |
| Santé | Toujours secrète, même hors combat : **« blessé » est abandonné**. |
| Mort et résurrection | `PLAYER_DEAD`, `PLAYER_UNGHOST` et l'état mort sont lisibles. |
| Boss vaincus en direct | Pas essayé (aucun donjon). |

## 14. Journal du personnage

Décidé le 23/12/2026. Un livre à part (`/frp journal`, bouton de la fiche et de la page d'options), à l'allure des livres du jeu : `Journal.lua` (données, textes) et `JournalFrame.lua` (fenêtre).

- **Page** : un jour de jeu où quelque chose a été écrit, avec un titre facultatif et plusieurs entrées situées (« Au soir, Thelsamar »). Les pages se comptent, pas les jours écoulés : « Douzième jour » est la douzième page. Le jour change à 5 h, pour qu'une soirée reste sur sa page. La vraie date est dans l'infobulle.
- **Auteur** : le joueur. L'addon ajoute des **brouillons** à la première personne, dans le ton du personnage, en encre pâle tant qu'ils ne sont ni gardés ni jetés ; aucun en statut hors RP.
- **Sorties** : tout copier en texte ; lire une entrée aux autres, une ligne par clic, en /dire par défaut (précédé d'un geste), en /e, au groupe ou à la guilde selon l'option ; sans groupe ni guilde, rien n'est dit ailleurs.
- **Pertes** : le jeu n'enregistre qu'au `/reload` ou à la déconnexion. Le livre le rappelle tant que des pages ne sont pas enregistrées, avec un bouton, et propose de recharger l'interface quand on le ferme (option). Le texte en cours de frappe est gardé à la déconnexion. Supprimer, ou quitter un texte modifié, demande un second clic.

**Brouillons** (`Drafts.lua`, textes dans `Journal.lua` et `Places.lua` de chaque langue) :
- mort et retour : un seul brouillon par jour, complété tant qu'on n'y a pas touché ;
- région parcourue pour la première fois, sauf en vol ; capitale de son camp, sans prétendre que c'est la première fois, et celle de son propre peuple, où l'on est chez soi ; capitale ennemie. Deux fois sur trois, un texte écrit pour ce lieu, s'il en a ;
- joueurs avec qui les gestes sont allés dans les deux sens : un seul brouillon par jour, avec tous les prénoms ; compagnon de route, une fois ;
- fait de légende daté (acte, métier, faction, guerre) : trois petits actes par jour au plus, les grands toujours ;
- prologue, une fois, sur un journal vierge, quand la légende est connue.

Un brouillon gardé, changé ou jeté appartient au joueur : l'addon n'y revient pas. Les brouillons ne sont ni copiés ni lus à voix haute, et ne font pas proposer d'enregistrer. Une option les coupe, une autre par sujet.

**Phrase du moment** (`Moments.lua` de chaque langue, `withMoment` dans `Drafts.lua`) : sept brouillons sur dix reçoivent, avant ou après leur texte, une phrase vraie à cet instant : météo, heure, auberge, ville, climat, combat tout juste fini, monture, équipement, groupe, journée chargée, fête. Un sujet une fois par jour, jamais une phrase qui répète un mot du brouillon. Le prologue et les fêtes n'en ont pas.

**Bouton de la minicarte** : ouvre et ferme le livre, se déplace autour du cercle, se masque dans les options.

**Partage** (`Share.lua`), jamais sans un clic ni avec les brouillons non gardés :
- **d'addon à addon** : `SHARE` (proposition), `YES` / `NO`, `PAGE` (morceaux de 200 octets, 60 au plus, en clair par le canal journalisé `SendAddonMessageLogged`, prévu pour les textes de joueurs), `DONE`. Le lecteur accepte dans une fenêtre ; ce qu'il n'a pas accepté est ignoré. Une option refuse tout. Les pages reçues sont rangées à part (`ForeverRPCharDB.shelf`, 30 au plus) et affichées dans la langue du lecteur pour les jours et les moments ;
- **par lettre** : à la boîte aux lettres, l'addon remplit le courrier du jeu (480 signes par lettre, 500 au plus dans le client) ; le joueur choisit le destinataire et envoie. La « Lettre simple » que le destinataire peut garder est liée : elle ne se transmet pas.
- **À essayer** : aucun message d'addon n'a encore été échangé entre deux joueurs, et le débit réel du canal journalisé n'est pas connu.

**Cause de la mort** : lue dans le récapitulatif du client (`C_DeathRecap`), voir plus bas.

### Sonde du 23 au 24/12/2026 (23 h 13 à 0 h 40)

| Question | Résultat |
|---|---|
| Équipement porté | Lisible : identifiant, nom et qualité de chaque pièce. |
| Butin | Lisible, y compris en combat ; l'enregistrement est retiré, il remplissait le relevé. |
| Changement d'équipement | `PLAYER_EQUIPMENT_CHANGED` donne la pièce. |
| Vol de griffon | Les zones changent en vol ; à l'atterrissage aucune zone ne change : l'addon regarde à nouveau sur `PLAYER_CONTROL_GAINED`. |
| Noms de lieux | Le client français écrit « Marche de l'Ouest (Westfall) » pour sept régions. |
| Équipement d'un autre joueur | Lisible trois secondes après `NotifyInspect` : identifiants toujours, noms parfois plus tard. |
| Cause de la mort | Lisible une seconde après : accident (`environmentalType`), ou nom et GUID de la créature ; le coup fatal est le premier. |
| Livres et plaques | Lisibles : titre, texte, page, et l'objet (`UnitGUID("npc")`). |

### Morts, livres, objets (24/12/2026)

- **Morts** (`Drafts.lua`, `Deaths.lua`) : huit causes, et huit genres de créatures tant que le client voit encore le tueur. Un récapitulatif déjà raconté n'est pas repris. Joueur, familier ou totem de joueur : jamais nommé. Si rien n'est lisible, les textes généraux. La phrase du moment est celle de l'instant de la mort, sans le combat.
- **Livres** (`FRP.bookFor`, `Books.lua`) : 89 ouvrages, reconnus par l'objet, sinon par le titre ; une fois chacun, trois par jour.
- **Équipement** (`Gear.lua`, `GearTexts.lua`) : 285 pièces célèbres, et toute pièce rare ou épique selon son type. Au journal, une page à la première fois, pour la plus remarquable ; ni ce qu'on portait en se connectant, ni ce qui dormait dans les sacs. À la légende, tant qu'elle est portée, sans date. Sur un autre joueur : inspection de la cible, proche, hors combat, une fois par personne, jamais quand le joueur inspecte ; seules les pièces célèbres ou épiques sont remarquées.
- **Variété** (`FRP.framed`, `Frames.lua`) : douze entrées et douze chutes par ton et par sujet, tirées au sort autour du texte.
- **Suivi du jeu** : `dev/update/`, guide dans `dev/UPDATING.md`.
