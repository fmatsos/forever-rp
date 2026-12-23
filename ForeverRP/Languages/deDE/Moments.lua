local _, FRP = ...

-- German: the sentence of the moment, added to the drafts of the journal (Drafts.lua), by subject and tone.
FRP.addLanguage("de", { moments = {
pluie = {
    rustre = {
        "Regen, natürlich. Die Seite wellt sich schon.",
        "Es regnet, und ich steh mittendrin. Prima.",
        "Nass bis auf die Knochen. Die trocknen schon wieder.",
        "Mistwetter. Die Tinte läuft mir davon.",
        "Es tropft mir aufs Papier. Oben ist wohl was undicht.",
    },
    noble = {
        "Der Regen fällt stetig, und ich schütze die Seite mit der Hand.",
        "Unter grauem Guss schreibe ich diese Zeilen.",
        "Möge der Regen den Feldern gnädiger sein als meiner Tinte.",
        "Das Wasser rinnt mir über die Stirn. Ich trage es mit Fassung.",
        "Geduld, mahnt der Regen, und ich will auf ihn hören.",
    },
    mysterious = {
        "Der Regen verwischt Spuren. Manchen kommt das gelegen.",
        "Tropfen um Tropfen. Wer mitzählt, hört etwas anderes.",
        "Der Himmel hat etwas zu sagen. Er wiederholt sich.",
        "Im Rauschen ließe sich vieles sagen, ungehört.",
        "Pfützen zeigen ein zweites Gesicht. Meines, angeblich.",
    },
    jovial = {
        "Es regnet! Endlich wäscht mich mal jemand gründlich.",
        "Ich übe Ausweichen zwischen den Tropfen. Bisher ohne Erfolg.",
        "Platsch! Die Pfütze war deutlich tiefer, als sie aussah.",
        "Wer braucht schon trockene Sachen? Na gut: ich.",
        "Ich tropfe mit Würde. Also, ich tropfe.",
    },
},
neige = {
    rustre = {
        "Schneit. Die Finger werden steif, die Schrift krumm.",
        "Weißes Zeug von oben. Hört auch wieder auf, irgendwann.",
        "Flocken im Kragen. Genau da wollte ich sie nicht.",
        "Elendes Geflocke. Ich kritzel, solange die Tinte mitmacht.",
        "Alles wird weiß. Hübsch, aber das sag ich nicht laut.",
    },
    noble = {
        "Lautlos fällt der Schnee und gebietet Stille.",
        "Flocken sinken auf das Blatt. Ich wische sie behutsam fort.",
        "Möge bei solchem Schneefall jeder ein Obdach finden.",
        "Der Schnee deckt alles gleich, das Hohe wie das Geringe.",
        "Die Flocken fallen, und für eine Weile werde ich ganz still.",
    },
    mysterious = {
        "Neuer Schnee. Jede Fährte beginnt von vorn.",
        "Eine Flocke schmilzt auf dem letzten Wort. Als sollte es fort.",
        "Es schneit. Was eben noch deutlich war, wird zur Ahnung.",
        "So leise schneit es, dass ich die eigenen Gedanken belausche.",
        "Keine zwei Flocken gleichen sich, sagt man. Wer hat nachgesehen?",
    },
    jovial = {
        "Schnee! Ich habe eine Flocke gefangen. Sie ist mir zerronnen.",
        "Bleibe ich lange genug stehen, werde ich ein prächtiger Schneemann.",
        "Die Flocken landen alle auf meiner Nase, und zwar mit Absicht.",
        "Es schneit, und ich grinse wie ein Kind. Verratet nichts.",
        "Mein Tagebuch bekommt weiße Tupfen. Sehr schick, sehr feucht.",
    },
},
sable = {
    rustre = {
        "Sand überall. In den Augen, im Buch, zwischen den Zähnen.",
        "Sandsturm. Ich seh kaum die eigene Feder.",
        "Knirscht beim Kauen, knirscht beim Schreiben. Verfluchter Staub.",
    },
    noble = {
        "Der Sandsturm raubt die Sicht, nicht aber die Fassung.",
        "Ich neige das Haupt vor dem tobenden Sand und harre aus.",
        "Feiner Staub legt sich zwischen die Seiten, ein herber Gruß.",
    },
    mysterious = {
        "Im wirbelnden Sand verschwinden Umrisse. Und tauchen anders wieder auf.",
        "Der Sturm begräbt und enthüllt, ganz nach Laune.",
        "Sandkörner auf dem Blatt. Jedes war einmal ein Berg.",
    },
    jovial = {
        "Sandsturm! Ich nehme die halbe Wüste in den Taschen mit.",
        "Löschsand brauche ich keinen. Die Seite hat schon reichlich.",
        "Wer hat so viel Staub aufgewirbelt? Ich war's diesmal nicht!",
    },
},
matin = {
    rustre = {
        "Früh auf. Freiwillig war das nicht.",
        "Morgens komm ich schwer in Gang. Die Feder auch.",
        "Noch keine neun. Redet später mit mir.",
        "Der Morgen fängt ohne mich an. Ich komm nach.",
        "Erst in Schwung kommen, dann denken. Schreiben geht nebenher.",
    },
    noble = {
        "In der Frühe sind die Gedanken noch klar und unverbraucht.",
        "Ein junger Morgen liegt vor mir. Ich will ihn gut nutzen.",
        "Zu früher Stunde ordne ich, was mich bewegt.",
        "Möge dieser Morgen allen, die früh hinausmüssen, gewogen sein.",
        "Ich beginne beizeiten, wie es sich geziemt.",
    },
    mysterious = {
        "Frühe Stunden gehören denen, die nicht gefragt werden wollen.",
        "Die ersten Gedanken kommen ungebeten. Einen behalte ich.",
        "Der Morgen verspricht nichts. Gerade deshalb höre ich hin.",
        "Wer so früh wach ist, hat Gründe. Meine bleiben bei mir.",
        "Die erste Zeile des Morgens verrät am meisten.",
    },
    jovial = {
        "Guten Morgen, liebes Buch! Du siehst auch noch zerknittert aus.",
        "So früh schon auf den Beinen. Wer hat das erlaubt?",
        "Ich bin wach! Zumindest die Schreibhand ist es.",
        "Morgenstund hat Gold im Mund, heißt es. Ich finde bloß Krümel.",
        "Ein Morgenlied gefällig? Ich singe auch ungefragt.",
    },
},
jour = {
    rustre = {
        "Am Tag soll man schaffen. Ich hock über dem Geschreibsel.",
        "Mitten am Tag. Eigentlich gäb's Besseres zu tun.",
        "Kurz hingekritzelt, der Tag wartet nicht.",
        "Zwischen zwei Besorgungen geschrieben. Muss reichen.",
    },
    noble = {
        "Inmitten der Tagesgeschäfte gönne ich mir einige Zeilen.",
        "In vollem Gange ist der Tag. Ich halte dennoch inne.",
        "Solange der Tag währt, bleibt manches zu tun.",
        "Eine kurze Rast der Feder, mitten im Tagewerk.",
    },
    mysterious = {
        "Am helllichten Tag verbirgt man Dinge am besten.",
        "Die hellen Stunden. Klar ist deshalb noch lange nichts.",
        "Geschäftige Stunden. Niemand fragt, was ich notiere.",
        "Bei Tage sieht alles harmlos aus. Das täuscht.",
    },
    jovial = {
        "Schreiben zur besten Arbeitszeit! Wie fleißig ich aussehe.",
        "Noch viel vom Tag übrig, theoretisch. Platz für allerlei Unfug.",
        "Eigentlich wollte ich etwas Nützliches tun. Nun schreibe ich.",
        "Ein Päuschen! Ich habe es mir selbst genehmigt, sehr großzügig.",
    },
},
soir = {
    rustre = {
        "Feierabend wär jetzt recht.",
        "Abends wird alles schwerer. Sogar die Feder.",
        "Der Tag ist fast rum. Ich auch.",
        "Jetzt was Heißes im Napf, und gut ist.",
        "Spät genug, um die Klappe zu halten. Nur dem Papier erzähl ich noch was.",
    },
    noble = {
        "Am Abend wäge ich in Ruhe, was die Stunden brachten.",
        "Der Abend lädt zur Einkehr, und ich folge ihm gern.",
        "Möge dieser Abend den Ruhelosen Frieden schenken.",
        "Nun, da die Geschäfte ruhen, gehört die Stunde der Feder.",
        "Zum Abend hin werden die Worte bedächtiger.",
    },
    mysterious = {
        "Abends reden die Leute leiser und sagen mehr.",
        "Die Stunde der Heimkehr. Nicht jeder kommt an.",
        "Ein Abend wie ein halb geschlossenes Buch.",
        "Abends kommt manches zurück, das tagsüber geschwiegen hat.",
        "Jetzt wechseln manche das Gesicht. Ich schaue nur zu.",
    },
    jovial = {
        "Abendstunde! Mein Magen führt bereits eigene Gespräche.",
        "Die Beine wollen ruhen, das Mundwerk noch lange nicht.",
        "Abends bin ich am weisesten. Widerspruch bitte erst morgen.",
        "Ein Liedchen zum Ausklang? Die Feder singt leider schief.",
        "Heute Abend nehme ich mir fest vor, nichts mehr anzustellen.",
    },
},
nuit = {
    rustre = {
        "Nacht, und ich schreib Zeug auf. Bin ich eigentlich blöd?",
        "Nachts schreibt sich's krumm. Egal.",
        "Alles pennt, bloß ich kritzel.",
        "Späte Stunde. Die Buchstaben torkeln.",
        "Noch wach. Frag nicht, warum.",
    },
    noble = {
        "In der Stille der Nacht wiegt jedes Wort schwerer.",
        "Zu später Stunde halte ich Zwiesprache mit mir selbst.",
        "Möge die Nacht jenen milde sein, die wachen müssen.",
        "Während die Welt ruht, führe ich gewissenhaft dieses Buch.",
        "Die Nacht kennt Fragen, die der Tag nicht stellt.",
    },
    mysterious = {
        "Die Nacht liest mit.",
        "Um diese Zeit klopft nur, wer nicht gesehen werden will.",
        "Nachts bekommt jedes Knarren eine Absicht.",
        "Wenige sind wach. Ich kenne nicht alle ihre Gründe.",
        "Geschrieben, während andere träumen. Vielleicht von mir.",
    },
    jovial = {
        "Schlaf soll ja etwas sehr Nettes sein, habe ich gehört.",
        "Nächtliche Einfälle sind die besten, bis man sie wieder liest.",
        "Psst! Die Feder kratzt so laut, dass sie noch alle weckt.",
        "Ich unterhalte mich nachts mit einem Tintenfass. Es hört gut zu.",
        "Kleckern, wischen, kleckern. Meine nächtliche Kunst.",
    },
},
auberge = {
    rustre = {
        "Endlich ein Dach und ein Schemel. Mehr will ich nicht.",
        "Gasthaus. Hier rühr ich mich so schnell nicht weg.",
        "Wirtshausluft und Sitzfleisch. So lässt sich's aushalten.",
        "Sitzen! Was für eine gute Erfindung.",
        "Gaststube. Endlich mal nichts, wovor ich wegrennen muss.",
    },
    noble = {
        "Unter gastlichem Dach finde ich die Muße zum Schreiben.",
        "Ich raste in der Herberge und weiß diese Wohltat zu schätzen.",
        "Ein Tisch und ein wenig Ruhe: Mehr erbitte ich vorerst nicht.",
        "Dem Wirt gebührt Dank für eine Zuflucht auf langen Wegen.",
        "Hinter den Mauern der Herberge darf die Wachsamkeit ein wenig ruhen.",
    },
    mysterious = {
        "Im Gasthaus sitze ich mit dem Rücken zur Wand.",
        "Eine Herberge merkt sich ihre Gäste nicht. Angeblich.",
        "Dünne Wände. Ich schreibe leise.",
        "Am Ecktisch lässt sich gut lauschen und schlecht gesehen werden.",
        "Irgendwo knarrt eine Diele. Ich merke mir, wann.",
    },
    jovial = {
        "Ein Stuhl ganz für mich! Ich gebe ihn nie wieder her.",
        "In der Herberge werde ich sofort faul. Eine meiner Gaben.",
        "Mit Feder im Gasthaus sehe ich geradezu gelehrt aus. Hervorragend.",
        "Rasten ist Schwerstarbeit, und ich bin darin unermüdlich.",
        "Ich habe den besten Platz erwischt. Er wackelt nur ein bisschen.",
    },
},
ville = {
    rustre = {
        "Stadtleben. Teuer, eng und dauernd Lärm im Ohr.",
        "Große Stadt, lange Wege. Da latscht man sich die Haxen ab.",
        "Nichts als Mauern ringsum. Mir fehlt das offene Land.",
        "In der Stadt halt ich den Geldbeutel fest.",
    },
    noble = {
        "Diese große Stadt erzählt von vieler Hände Arbeit.",
        "Ich weile in einer mächtigen Stadt und bedenke ihre lange Geschichte.",
        "Vor so großem Werk fühle ich mich klein, und das ziemt sich.",
        "Eine Stadt will mit Umsicht durchschritten sein.",
    },
    mysterious = {
        "Eine so große Stadt hat mehr Türen als Antworten.",
        "Manche Wege führen im Kreis, für den, der nicht hinsieht.",
        "Unter jedem Pflaster liegt etwas Älteres. Man tritt darüber.",
        "Städte sind gute Verstecke. Ich sage nicht, für wen.",
    },
    jovial = {
        "Stadtluft! Ich habe mich nur zweimal verlaufen, ein Triumph.",
        "So viele Ecken, und hinter jeder sieht es gleich aus.",
        "In der großen Stadt nicke ich wissend vor jedem Wegweiser.",
        "Ich staune Bauwerke an und stolpere dabei über die eigenen Beine.",
    },
},
froid = {
    rustre = {
        "Saukalt. Die Tinte wird zäh.",
        "Schnee, wohin man tritt. Reicht langsam.",
        "Bei der Kälte schreib ich kurz. Fertig.",
        "Eisige Ecke. Freiwillig bleibt hier nur ein Yeti.",
    },
    noble = {
        "Das verschneite Land ringsum verlangt Ausdauer und klaren Sinn.",
        "In frostiger Weite schreibe ich mit klammen Fingern.",
        "Die Kälte ist streng, doch eine ehrliche Lehrmeisterin.",
        "Weithin liegt Schnee. Ich schreite bedächtig voran.",
    },
    mysterious = {
        "Unter dem alten Schnee ruht, was niemand gesucht hat.",
        "Der Frost bewahrt alles auf. Auch das Vergessene.",
        "Spuren im Schnee. Nicht alle stammen von mir.",
        "Weißes Land, scharfes Schweigen.",
    },
    jovial = {
        "Meine Zähne klappern im Takt. Ich nenne es Musik.",
        "Frostig hier! Sogar meine Einfälle haben Eiszapfen.",
        "Der Schnee knirscht so fröhlich. Er friert ja auch nicht.",
        "Ich reibe mir die Finger und tue, als hülfe das.",
    },
},
chaud = {
    rustre = {
        "Brüllhitze. Die Tinte trocknet schon an der Feder.",
        "Trocken wie alter Zwieback, die ganze Gegend.",
        "Sonne aufm Schädel, Staub im Hals. Ganz toll.",
        "Kein Schatten, der was taugt. Die Luft steht wie Brei.",
    },
    noble = {
        "Die Glut des dürren Landes prüft jede Geduld.",
        "Unter sengender Sonne gedenke ich dankbar jedes Brunnens.",
        "Das Land dürstet, und ich schreibe mit Bedacht.",
        "Die Hitze drückt schwer. Ich bewahre dennoch Haltung.",
    },
    mysterious = {
        "In der flimmernden Ferne steht etwas. Oder nichts.",
        "Dürres Land vergisst keinen Knochen.",
        "Die Hitze malt Trugbilder. Eines sah vertraut aus.",
        "Risse im Boden, wie eine Schrift ohne Leser.",
    },
    jovial = {
        "Ich brate gemächlich. Bitte einmal wenden!",
        "Diese Hitze! Selbst mein Schatten sucht einen Schatten.",
        "Wer hat bloß so kräftig eingeheizt?",
        "Für einen Eimer Wasser würde ich glatt ein Gedicht verfassen.",
    },
},
sombre = {
    rustre = {
        "Düstere Gegend. Gefällt mir, wenn ich nicht hinschau.",
        "Finstere Ecke. Die Hand bleibt nah an der Waffe.",
        "Alles grau und schief. Muss man mögen.",
        "Unheimliches Fleckchen. Pfeifen lass ich lieber.",
    },
    noble = {
        "Ein schwermütiges Land umgibt mich. Ich begegne ihm mit Achtung.",
        "Dieses karge Dunkel hat seine eigene, strenge Würde.",
        "Trübsinn liegt über den Fluren. Möge mein Mut standhalten.",
        "Selbst in finsteren Landen will ein Zuhause geachtet sein.",
    },
    mysterious = {
        "Hier hat sogar das Schweigen einen Unterton.",
        "Das Zwielicht des Landes steht mir nicht schlecht.",
        "Krumme Bäume zeigen in verschiedene Richtungen. Einer zeigt auf mich.",
        "Trübes Land, klare Ahnungen.",
    },
    jovial = {
        "Reizende Gegend! Nur die Farben sind wohl ausgegangen.",
        "So finster hier, dass ich aus Höflichkeit flüstere.",
        "Ich summe ein Liedchen, damit das Land ein wenig auftaut.",
        "Grusel gratis! Wo sonst bekommt man so etwas geschenkt?",
    },
},
foret = {
    rustre = {
        "Uralte Bäume. Da komm ich mir vor wie ein Käfer.",
        "Elfenwald. Ich tret lieber leise auf.",
        "Stämme dick wie Wachtürme. Da braucht man ewig drumrum.",
        "Grün bis obenhin. Riecht wenigstens gut.",
    },
    noble = {
        "Unter uralten Kronen ziemt sich ein gedämpftes Wort.",
        "Diese Wälder der Elfen atmen eine Ruhe, die ich ehren will.",
        "Die Stämme ragten schon, lange ehe man meinen Namen kannte.",
        "Ich wandle unter alten Bäumen und spüre ihre Würde.",
    },
    mysterious = {
        "Die alten Bäume hören zu. Sie haben Übung darin.",
        "Zwischen den Stämmen bewegt sich Licht, das niemand trägt.",
        "Ein Wald, älter als jede Ausrede.",
        "Im Moos verlieren sich die Schritte, auch fremde.",
    },
    jovial = {
        "Ich habe einen Baum gegrüßt. Er überlegt noch.",
        "So viel Grün! Meine Augen feiern ein Fest.",
        "Wetten, diese Wurzel stand vorhin noch nicht im Weg?",
        "Bei so alten Bäumen fühle ich mich herrlich jung.",
    },
},
aprescombat = {
    rustre = {
        "Mir brummt noch der Schädel vom Getöse. Gleich vorbei.",
        "Eben noch Gekloppe, jetzt Gekritzel.",
        "Immer mit der Ruhe, heißt es. Also Feder raus.",
        "Kaum die Waffe weg, schon die Tinte offen.",
        "Erst mal hinhocken. Der Kampf sitzt mir noch in den Armen.",
    },
    noble = {
        "Noch hallt der Kampf in mir nach.",
        "Die Waffen schweigen erst seit wenigen Augenblicken.",
        "Ich sammle mich, denn eben erst endete das Gefecht.",
        "Möge meine Hand nach dem Streit bald wieder ruhig werden.",
        "Vom Kampfe noch bewegt, wähle ich meine Worte mit Sorgfalt.",
    },
    mysterious = {
        "Nach dem Lärm ist die Stille beinahe verdächtig.",
        "Das Gefecht ist aus. Ich lausche auf das, was folgt.",
        "Frisch aus dem Gefecht. Die Schrift verrät es.",
        "Ruhe nach dem Kampf. Fragt sich, wie lange.",
        "Im Kampf denkt man nichts. Danach viel zu viel.",
    },
    jovial = {
        "Die Knie sind weich vor Aufregung. Nennen wir es Geschmeidigkeit!",
        "Kampf vorbei! Ich tue, als wäre jeder Hieb Absicht gewesen.",
        "Meine Buchstaben hüpfen noch. Die haben auch gekämpft.",
        "Wilde Fuchtelei beendet. Jetzt bitte etwas Ruhiges.",
        "Noch ganz außer mir, aber die Feder habe ich sofort gefunden!",
    },
},
revenant = {
    rustre = {
        "Frisch von den Toten zurück. Fühlt sich komisch an.",
        "Vorhin noch hinüber. Jetzt kann ich wieder meckern.",
        "Die Knochen sind noch beleidigt wegen dem Sterben.",
        "Wieder unter denen, die herumlaufen. Na also.",
    },
    noble = {
        "Erst kürzlich kehrte ich aus dem Tode zurück, und die Welt erscheint mir neu.",
        "Noch haftet mir die Kühle des Jenseits an.",
        "Die wiedergeschenkte Frist will ich nicht leichtfertig vertun.",
        "Vor wenigen Augenblicken war ich noch jenseits der Schwelle.",
    },
    mysterious = {
        "Ein Echo der anderen Seite klingt mir noch im Ohr.",
        "Eben erst zurück. Die Farben müssen sich noch besinnen.",
        "Drüben war es still. Zu freundlich still.",
        "Die Geistheiler wissen mehr, als sie sagen.",
    },
    jovial = {
        "Gerade wieder lebendig, oder was bei mir so dafür gilt!",
        "Kaum zurück von drüben, schon schreibe ich Reiseberichte.",
        "Ich prüfe rasch, ob alles noch dran ist. Scheint so!",
        "Auferstanden und bester Dinge. Der Tod nimmt es mir übel.",
    },
},
monte = {
    rustre = {
        "Im Sattel gekritzelt. Lesen kann das keiner.",
        "Das Reittier ruckelt, die Zeile auch.",
        "Besser schlecht geritten als gut gelatscht.",
        "Der Sattel ist hart wie ein Amboss. Gehört dazu.",
    },
    noble = {
        "Vom Sattel aus betrachtet, liegt der Weg freundlicher vor mir.",
        "Mein Reittier trägt mich getreulich, und ich danke es ihm.",
        "Hoch oben im Sattel halte ich diese Worte fest.",
        "Ein gutes Reittier verdient Schonung und freundlichen Zuspruch.",
    },
    mysterious = {
        "Mein Reittier zögert zuweilen. Ich frage nicht, weshalb.",
        "Im Sattel lässt man manches rascher hinter sich.",
        "Mein Reittier plaudert nichts aus. Ein idealer Vertrauter.",
        "Wer reitet, hinterlässt andere Spuren.",
    },
    jovial = {
        "Hoppla, hoppla! Jeder Buchstabe bekommt seinen eigenen Hüpfer.",
        "Mein Reittier und ich sind uns über die Richtung beinahe einig.",
        "Ich galoppiere! Also nicht ich, sondern mein Untersatz.",
        "Schreiben im Sattel: eine Kunst, die ich überhaupt nicht beherrsche.",
    },
},
metal = {
    rustre = {
        "Die Rüstung drückt an der Schulter. Wie immer.",
        "In dem ganzen Eisen kratzt man sich nirgends.",
        "Rüstung klappert, Feder kratzt. Schönes Konzert.",
    },
    noble = {
        "Die Last der Rüstung erinnert mich an meine Pflichten.",
        "Gewappnet beuge ich mich über die Seiten.",
        "Metall schützt den Leib. Das Gemüt muss selbst standhalten.",
    },
    mysterious = {
        "Unter Eisen verbirgt sich leicht eine Miene.",
        "Jedes Glied der Rüstung hat sein eigenes Schweigen.",
        "Kaltes Metall behält Geheimnisse besser als ich.",
    },
    jovial = {
        "Ich klirre, also bin ich!",
        "Anschleichen in diesem Scheppergewand? Sehr lustig.",
        "Meine Rüstung quietscht. Sie will wohl auch etwas sagen.",
    },
},
cape = {
    rustre = {
        "Der Umhang hängt mir wieder im Weg.",
        "Am Saum vom Umhang klebt der halbe Weg.",
        "Taugt als Decke, der Umhang. Und als Tintenlappen.",
    },
    noble = {
        "Ich raffe den Umhang und setze mein Tagebuch fort.",
        "Mein Umhang ist ein schlichter, treuer Begleiter.",
        "Die Falten des Umhangs liegen schwer und würdig um mich.",
    },
    mysterious = {
        "Ein Umhang verbirgt, was die Hände tun.",
        "Tief in den Umhang gehüllt, werde ich beinahe unsichtbar.",
        "Mein Umhang hat eine Innenseite. Die zeige ich nicht jedem.",
    },
    jovial = {
        "Mein Umhang macht alles dramatischer, sogar das Niesen.",
        "Schwungvoll den Umhang geworfen! Leider übers Tintenfass.",
        "Mit Umhang sehe ich aus wie jemand mit einem Plan.",
    },
},
groupe = {
    rustre = {
        "Nicht allein unterwegs. Mal sehen, wer trödelt.",
        "Gefährten hab ich grad. Allein wär's ruhiger.",
        "In der Truppe schreib ich heimlich. Geht keinen was an.",
        "Wir sind mehrere. Wehe, einer geht an meinen Proviant.",
        "Eine Bande am Hals. Gibt Schlimmeres.",
    },
    noble = {
        "Nicht allein ziehe ich umher, und das weiß ich zu schätzen.",
        "Gefährten teilen meinen Weg, und ich will ihrer würdig sein.",
        "Möge unser Bund so lange halten, wie er gebraucht wird.",
        "In gemeinsamer Fahrt trägt sich manche Bürde leichter.",
        "Verbunden mit anderen, achte ich nicht nur auf mich.",
    },
    mysterious = {
        "Ich reise in Gesellschaft. Jeder trägt etwas Ungesagtes.",
        "Weggefährten auf Zeit. Die Zeit verrät niemand.",
        "Mehrere Pfade laufen gerade nebeneinander.",
        "In der Gruppe fällt ein Schweigen weniger auf.",
        "Wir ziehen gemeinsam. Weshalb wirklich, weiß jeder für sich.",
    },
    jovial = {
        "Ich habe Gesellschaft! Endlich jemand für meine alten Witze.",
        "Eine Abenteurerschar, und ich gehöre dazu. Fein!",
        "Falls wir uns verlieren: Ich habe die Abzweigung nicht gewählt.",
        "Zu mehreren unterwegs heißt: Die Karte darf wer anders halten.",
        "Unsere Truppe hat große Pläne. Welche, erfahre ich sicher noch.",
    },
},
jourplein = {
    rustre = {
        "Die Seite wird voll. Was für ein Gerenne.",
        "Schon wieder was zu schreiben. Meine Hand streikt gleich.",
        "Viel los. Zu viel für einen Tag.",
        "Nicht mal in Ruhe blöd rumsitzen kann ich heute.",
    },
    noble = {
        "Selten füllt ein einziger Tag so viele Zeilen.",
        "Die heutige Seite ist bereits reich beschrieben.",
        "Ein Tag von großer Fülle. Ich komme kaum zum Innehalten.",
        "Meine Feder hat heute redlich Dienst getan.",
    },
    mysterious = {
        "So viele Einträge. Irgendein Faden verbindet sie.",
        "Die Seite füllt sich, als dränge die Zeit.",
        "Ein dichter Tag. Zwischen den Zeilen wird es eng.",
        "Wer diese Seite liest, findet darin vielleicht ein Muster.",
    },
    jovial = {
        "Das Blatt platzt bald! Ich schreibe schon an den Rand.",
        "Was für ein Tag! Meine Tinte verlangt Sonderlohn.",
        "Noch ein Eintrag, und ich gelte als [Dichter|Dichterin].",
        "Heute bin ich offenbar ungeheuer beschäftigt. Wer hätte das gedacht?",
    },
},
voiledhiver = {
    rustre = {
        "Winterhauch. Sogar ich werd weich.",
        "Geschenkezeit. Krieg ich auch eins?",
        "Zum Winterhauch wird nicht gemeckert. Kaum.",
    },
    noble = {
        "Zum Winterhauchfest wünsche ich Freund und Fremdem Frieden.",
        "Möge das Winterhauchfest jedes einsame Herz erreichen.",
        "Die Tage des Winterhauchs stimmen mich milde.",
    },
    mysterious = {
        "Winterhauch. Ein Päckchen ohne Namen wäre mir das liebste.",
        "Altvater Winter weiß, wer artig war. Woher eigentlich?",
        "In den Winterhauchtagen verschweigt jeder etwas, meist in Papier.",
    },
    jovial = {
        "Frohen Winterhauch, liebes Buch! Geschenk gibt's keins.",
        "Winterhauch! Ich übe schon mein überraschtes Gesicht.",
        "Ich summe Winterhauchlieder. Falsch, aber mit Inbrunst.",
    },
},
solstice = {
    rustre = {
        "Sonnenwendfest. Feuer gucken geht immer.",
        "Zur Sonnenwende darf gezündelt werden. Endlich mal.",
    },
    noble = {
        "Die Feuer der Sonnenwende mögen jedes Dunkel vertreiben.",
        "Zum Sonnenwendfest gedenke ich der Kraft des Lichtes im Jahreslauf.",
    },
    mysterious = {
        "Sonnenwende. Das Jahr dreht sich, fast unhörbar.",
        "In der Zeit der Sonnwendfeuer lese ich Zeichen in der Asche.",
    },
    jovial = {
        "Sonnenwende! Ich halte vorsorglich Abstand zu allem, was lodert.",
        "Überall Sonnwendfeuer, und mir fehlen noch die Würstchen!",
    },
},
sanssaint = {
    rustre = {
        "Schlotternächte. Kommt mir bloß nicht mit Buh.",
        "Überall Kürbisse, heißt es. Meinetwegen, solang keiner beißt.",
    },
    noble = {
        "In den Schlotternächten sei auch der Verstorbenen gedacht.",
        "Die Schlotternächte sind gekommen. Scherz und Ernst gehen Hand in Hand.",
    },
    mysterious = {
        "Schlotternächte. Die Masken sind ehrlicher als sonst die Gesichter.",
        "Eine Kürbisfratze grinst. Sie weiß, was sie weiß.",
    },
    jovial = {
        "Schlotternächte! Ich erschrecke am liebsten mich selbst.",
        "Süßes her! Saures kann jemand anders haben.",
    },
},
amour = {
    rustre = {
        "Überall Rosenkram. Ich halt mir die Nase zu.",
        "Liebe liegt in der Luft. Wetten, ich krieg wieder nichts?",
    },
    noble = {
        "Wo alle Welt von Liebe spricht, denke ich an ferne Freunde.",
        "Möge in diesen Tagen der Liebe kein Gruß ungesagt bleiben.",
    },
    mysterious = {
        "Manches Parfüm verspricht mehr, als sein Träger halten will.",
        "Ein Herz aus Zucker verrät nicht, wer es meint.",
    },
    jovial = {
        "Überall Liebesschwüre! Ich schwöre meinem Abendessen ewige Treue.",
        "Rosenduft, wohin man auch schnuppert. Ha... hatschi!",
    },
},
enfants = {
    rustre = {
        "Kinderwoche. Flucht mir heut keiner vor den Kleinen.",
        "Die Waisen haben ihre Woche. Verdient haben die's.",
    },
    noble = {
        "In der Kinderwoche gilt mein erster Gedanke den Waisen.",
        "Möge die Kinderwoche manchem Kind eine lichte Erinnerung schenken.",
    },
    mysterious = {
        "Kinderwoche. Kleine Ohren sind die schärfsten.",
        "Ein Waisenkind fragt selten das Erwartete.",
    },
    jovial = {
        "Kinderwoche! Endlich darf auch ich albern sein, ganz amtlich.",
        "Zur Kinderwoche beherrsche ich drei Grimassen. Meisterlich!",
    },
},
artifices = {
    rustre = {
        "Raketenwetter. Gleich knallt's wieder.",
        "Feuerwerk, viel Krach für bunte Funken. Ich guck trotzdem.",
    },
    noble = {
        "Das Feuerwerk möge allen ein Zeichen der Zuversicht sein.",
        "Zu Ehren des Festes steigen Lichter auf. Ich hebe den Blick.",
    },
    mysterious = {
        "Beim Feuerwerk schauen alle nach oben. Fast alle.",
        "Ein Knall deckt manch anderes Geräusch.",
    },
    jovial = {
        "Feuerwerk! Mein Aaah und mein Oooh liegen schon bereit.",
        "Bumm! Da hüpft sogar mein Tintenfass vor Freude.",
    },
},
jardin = {
    rustre = {
        "Nobelgartenfest. Ich such keine Eier, höchstens eins.",
        "Bunte Eier im Gestrüpp. Auf so was muss man erst mal kommen.",
    },
    noble = {
        "Das Nobelgartenfest bringt einen heiteren Ton in ernste Zeiten.",
        "Zum Nobelgartenfest wünsche ich jedem Suchenden Glück.",
    },
    mysterious = {
        "Nobelgartenfest. Manches Ei liegt zu offen, um harmlos zu sein.",
        "Wer versteckt, will gefunden werden. Meistens.",
    },
    jovial = {
        "Nobelgartenfest! Ich habe ein Ei gefunden, leider mein eigenes Frühstück.",
        "Eiersuche! Mein Spürsinn ist berühmt, zumindest bei mir.",
    },
},
lunaire = {
    rustre = {
        "Mondfest. Den Alten nick ich zu, das gehört sich.",
        "Zum Mondfest ein Gruß an die, die vor uns waren.",
    },
    noble = {
        "Das Mondfest ruft mich, die Ahnen in Ehren zu halten.",
        "Möge der Rat der Ältesten beim Mondfest Gehör finden.",
    },
    mysterious = {
        "Mondfest. Die Ahnen schweigen heute ein wenig lauter.",
        "Alte Namen werden wieder genannt. Manche antworten fast.",
    },
    jovial = {
        "Mondfest! Ich übe die Verbeugung, ohne umzukippen.",
        "Festklöße und Raketen, so lobe ich mir die Ahnen!",
    },
},
moissons = {
    rustre = {
        "Erntedankfest. Auf die, die nicht mehr mitessen.",
        "Zum Erntedank halt ich kurz die Klappe. Für die Gefallenen.",
    },
    noble = {
        "Am Erntedankfest neige ich mich vor den Opfern vergangener Kriege.",
        "Möge das Erntedankfest kein Heldenopfer vergessen lassen.",
    },
    mysterious = {
        "Erntedank. Ein Platz am Tisch bleibt mit Absicht frei.",
        "Gefallene hören gut, wenn man ihren Namen sagt.",
    },
    jovial = {
        "Erntedankfest! Ich danke besonders allem, was Kruste hat.",
        "Zum Erntedank esse ich für die Helden mit. Pflichtbewusst!",
    },
},
sombrelune = {
    rustre = {
        "Dunkelmond-Jahrmarkt. Haltet euer Kleingeld fest.",
        "Der Jahrmarkt läuft. Alles Nepp, und ich will hin.",
    },
    noble = {
        "Der Dunkelmond-Jahrmarkt verheißt Zerstreuung. Ich gönne sie jedem.",
        "Zur Zeit des Jahrmarkts darf selbst der Ernst einmal ruhen.",
    },
    mysterious = {
        "Der Dunkelmond steht günstig, raunt man. Für wen?",
        "Jahrmarktszeit. Die Karten liegen schon bereit.",
    },
    jovial = {
        "Jahrmarktszeit! Irgendwann gewinne ich bestimmt irgendwas.",
        "Auf zum Dunkelmond! Mein Magen fürchtet schon die Kanone.",
    },
},
} })
