local _, FRP = ...

-- German: the way one follows within one's class (Ways.lua of the addon). legend: a witness, whole sentence; note: the journal, any tone;
-- say: rough, polite (or the four tones); alone: think and tend, third person, lower case, no comma, no mark. taken and changed: the page of the day, by tone.
-- Nothing names a talent, a tree, a number or a class: the addon adds the way's name.

FRP.addLanguage("de", { ways = {
    taken = {
        noble = { "Was ich tue und wer ich bin, stimmt nun überein. Das erfüllt mich mit stillem Frieden.", "Lange habe ich getastet. Nun greife ich zu und weiß, was ich in Händen halte.", "Ohne Fanfare ist es geschehen: Ich habe zu meiner eigenen Art gefunden.", "Ich brauche nicht länger nachzuahmen, was andere tun. Ich habe nun etwas Eigenes." },
        rough = { "Endlich liegt mir die Sache. Fühlt sich verdammt gut an.", "Hat gedauert, aber jetzt sitzt es. So mach ich das, und nicht anders.", "Kein Herumprobieren mehr. Ich weiß, was ich kann.", "Auf einmal geht's mir leicht von der Hand. Hätt ich nicht gedacht." },
        mysterious = { "Ein Schloss ist aufgesprungen. Ich ahne, dass dahinter weitere warten.", "Nicht ich habe gewählt, scheint mir. Etwas hat auf mich gewartet.", "Etwas in mir hat seinen Namen gefunden. Ich spreche ihn noch nicht aus.", "Was lange nur ein Schemen war, hat nun Umrisse. Ich sehe genau hin." },
        jovial = { "Na endlich! Ich hab was gefunden, das mir steht, und es kneift nirgends.", "Wer hätte das gedacht: Ich weiß tatsächlich, was ich tue!", "Tusch und Trommelwirbel: Ich habe meinen Dreh gefunden!", "Passt wie ein eingelaufener Stiefel. Den geb ich so schnell nicht wieder her." },
    },
    changed = {
        noble = { "Ich halte es nun anders als bisher und will prüfen, ob es mich trägt.", "Eine Wendung, die ich vor Kurzem nicht erwartet hätte. Ich nehme sie mit Ernst an.", "Das Gewohnte lege ich behutsam ab. Ich bin ihm nicht gram.", "Noch einmal von vorn zu beginnen, verlangt Demut. Ich will sie aufbringen." },
        rough = { "Hab umgesattelt. Muss mich erst dran gewöhnen.", "Jetzt pack ich's anders an. Mal sehen, was dabei rumkommt.", "Alte Gewohnheiten sitzen tief. Die neuen müssen erst noch rein.", "Schluss mit dem Alten, her mit dem Neuen. Ohne großes Gerede." },
        mysterious = { "Die Spur hat sich gegabelt, und ich habe die andere Abzweigung genommen.", "Eine Tür schließt sich leise. Eine andere stand wohl schon länger offen.", "Ich häute mich. Was darunter zum Vorschein kommt, wird sich zeigen.", "Das Blatt hat sich gewendet. Noch lese ich die neue Seite nur halb." },
        jovial = { "Einmal alles umgekrempelt! Jetzt muss ich nur noch wissen, wo oben ist.", "Neuer Kniff, neues Glück. Meine alten Gewohnheiten schmollen noch.", "Ich hab's mir anders überlegt. Das darf man, ich hab nachgesehen.", "Eben noch alles gekonnt, jetzt wieder am Üben. Na, wenigstens wird's nicht langweilig." },
    },
    arms = {
        legend = { "{Er|Sie} führt die Waffe ohne Hast, und jedem Hieb sieht man an, wie oft er geübt wurde.", "An {ihm|ihr} ist keine Bewegung zu viel, und gerade das beeindruckt die anderen." },
        note = {
            "Denselben Hieb zum hundertsten Mal, und erst dann gefällt er mir. Mit weniger gebe ich mich nicht zufrieden.",
            "Ein fester Stand hält länger als jeder Zorn. Darauf baue ich.",
            "Mir gefällt, wenn eine Bewegung stimmt. Niemand muss es sehen.",
            "Ruhm ist rasch verraucht. Was die eigene Hand gelernt hat, bleibt.",
        },
        say = {
            { "Sauber zuschlagen ist mir lieber als laut brüllen.", "Ein sauberer Hieb ist mir lieber als lautes Gebrüll." },
            { "Eine Klinge ist nur so gut wie die Hand, die sie führt.", "Eine Klinge taugt nur so viel wie die Hand, die sie führt." },
            { "Üben, üben, üben. Ein Geheimnis gibt's da nicht.", "Übung, nichts als Übung. Ein Geheimnis gibt es dabei nicht." },
        },
        alone = {
            think = {
                { "zieht mit der Spitze der Waffe eine schnurgerade Linie in den Staub", "weapon", "mounted", "hand eyes" },
                { "wiegt die Waffe prüfend in der Hand und peilt an ihr entlang", "weapon", nil, "hand eyes" },
            },
            tend = {
                { "reibt den Stahl Handbreit um Handbreit blank", "weapon", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "salutiert {target} knapp mit zwei Fingern an der Stirn", nil, nil, "hand head" },
                { "hebt zum Gruß die Hand und hält den Blick auf {target} gerichtet", nil, nil, "hand eyes" },
            },
            battle = {
                { "stellt sich breitbeinig neben {target} und zieht den Gürtel fest", nil, "mounted", "body hand" },
            },
        },
    },
    fury = {
        legend = { "Wenn {er|sie} losstürmt, hält {ihn|sie} nichts mehr, und wer im Weg steht, merkt es rasch.", "{Sein|Ihr} Zorn kommt wie ein Gewitter, und niemand bei Verstand stellt sich {ihm|ihr} entgegen." },
        note = {
            "Die Wut ist immer da, dicht unter der Haut. Sie gehört zu mir wie der eigene Name.",
            "Ganz oder gar nicht. Halbheiten liegen mir nicht.",
            "Wenn ich loslasse, wird alles in mir einfach und klar. Das mag ich mehr, als ich sollte.",
            "Stillhalten kostet mich mehr Kraft als jedes Zuschlagen.",
        },
        say = {
            { "Halbe Sachen gibt's bei mir nicht!", "Halbe Sachen gibt es bei mir nicht!" },
            { "Wenn mir der Kragen platzt, wird's laut. Dauert aber nie lang.", "Wenn mich der Zorn packt, wird es laut. Lange dauert es aber nie." },
            { "Geduld? Davon hat jemand anderes meinen Anteil bekommen.", "Geduld? Meinen Anteil daran hat wohl jemand anderes erhalten." },
        },
        alone = {
            think = {
                { "ballt die Fäuste und lässt die Knöchel knacken", nil, nil, "hand" },
                { "stapft ungeduldig auf und ab und knurrt leise vor sich hin", nil, "mounted", "body voice" },
            },
            tend = {
                { "wischt die Waffe mit harten und kurzen Strichen ab", "weapon", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "wirft den Kopf zurück und ruft {target} ein kräftiges Hallo zu", nil, nil, "head voice" },
                { "stemmt die Hände in die Hüften und grüßt {target} mit breitem Grinsen", nil, nil, "hand face" },
            },
            battle = {
                { "haut {target} derb auf den Rücken und lacht kampflustig", nil, "mounted outofreach", "hand contact voice" },
            },
        },
    },
    bulwark = {
        legend = { "{Er|Sie} steht da wie eine Mauer und weicht keinen Schritt, wenn andere längst zurückgewichen wären.", "Die Schläge, die den anderen gelten, fängt {er|sie} ab, als wäre nichts dabei." },
        note = {
            "Lieber trifft es mich als jemanden neben mir. Darüber denke ich nicht lange nach.",
            "Standhalten ist leiser als Angreifen. Mir liegt das Leise.",
            "Manchmal schmerzt mir der Rücken von all dem, was ich abfange. Tauschen möchte ich trotzdem nicht.",
            "Die Angst darf ruhig da sein. Meine Füße bleiben, wo sie sind.",
        },
        say = {
            { "Mich wirft so schnell nichts um.", "So leicht wirft mich nichts um." },
            { "Einer muss vorne stehen. Dann lieber ich.", "Jemand muss vorne stehen. Dann will ich es sein." },
            { "Ein blauer Fleck mehr oder weniger, was soll's.", "Eine Schramme mehr oder weniger, was macht das schon." },
        },
        alone = {
            think = {
                { "senkt die Schulter wie vor einem Anprall und prüft den eigenen Stand", nil, "mounted", "body" },
                { "prüft den Halt des Schildes am Arm und hebt ihn ein Stück an", "shield", nil, "hand body" },
            },
            tend = {
                { "zieht die Riemen der Rüstung einen nach dem anderen fest", "metal", nil, "hand body" },
            },
        },
        toward = {
            greet = {
                { "nickt {target} zu und rührt sich dabei nicht vom Fleck", nil, nil, "head" },
                { "lächelt {target} breit zu und verschränkt die Arme vor der Brust", nil, nil, "face body" },
            },
            battle = {
                { "stellt sich Schulter an Schulter mit {target} und weicht keinen Fingerbreit", nil, "mounted outofreach", "body contact shoulder" },
            },
        },
    },
    light = {
        legend = { "Wer Kummer hat, geht zu {ihm|ihr}, und meist geht man ruhiger wieder fort.", "Wo {er|sie} die Hand auflegt, heißt es, wird einem warm ums Herz." },
        note = {
            "Das Licht fragt nicht, wer es verdient hat. So will ich es auch halten.",
            "Ein fremder Schmerz lässt mich nicht los, bis ich wenigstens versucht habe, ihn zu lindern.",
            "An dunklen Tagen ist das Licht schwerer zu finden. Fort ist es deshalb nicht.",
            "Manchmal heilt ein gutes Wort, was keine Kraft erreicht. Daran will ich öfter denken.",
        },
        say = {
            { "Das Licht gibt's umsonst. Ich reich's nur weiter.", "Das Licht wird uns geschenkt. Ich reiche es nur weiter." },
            { "Wer flicken kann, soll flicken. Also flick ich.", "Wer heilen kann, soll heilen. Danach richte ich mich." },
            { "Auch nach der längsten Nacht wird's wieder hell.", "Auch auf die längste Nacht folgt wieder das Licht." },
        },
        alone = {
            think = {
                { "legt sich die flache Hand auf die Brust und spricht stumm ein Gebet", nil, nil, "hand" },
                { "hebt das Gesicht und schließt die Augen für einen stillen Dank", nil, nil, "face eyes head" },
            },
            tend = {
                { "säubert sorgsam die Handflächen und betrachtet sie", nil, nil, "hand eyes" },
            },
        },
        toward = {
            greet = {
                { "grüßt {target} und legt dabei die Hand aufs Herz", nil, "selfundead", "hand" },
                { "öffnet die Hände und lächelt {target} sanft zu", nil, nil, "hand face" },
            },
            battle = {
                { "fasst {target} beim Unterarm und hält den Griff einen Herzschlag lang", nil, "mounted outofreach selfundead", "hand contact" },
            },
        },
    },
    aegis = {
        legend = { "Niemand, den {er|sie} unter {seinen|ihren} Schutz genommen hat, muss über die eigene Schulter schauen.", "{Er|Sie} fragt nicht lange, wer angefangen hat, sondern wer Schutz braucht." },
        note = {
            "Ein Versprechen wiegt schwerer als jede Rüstung. Meines lege ich nicht ab.",
            "Unwillkürlich suche ich den Platz, von dem aus ich alle im Blick habe.",
            "Schutz ist keine große Geste. Meist heißt er nur, wach zu bleiben.",
            "Nicht jeden kann ich bewahren. Das schmerzt, und doch versuche ich es wieder.",
        },
        say = {
            { "Hinter mir ist noch Platz, falls es brenzlig wird.", "Hinter mir ist stets Platz, falls Gefahr droht." },
            { "Ich schlaf mit einem offenen Auge. Gewohnheit.", "Ich schlafe mit einem offenen Auge. Eine Gewohnheit." },
            { "Versprochen ist versprochen. Da rüttelt keiner dran.", "Ein gegebenes Wort gilt. Daran ist nicht zu rütteln." },
        },
        alone = {
            think = {
                { "stellt den Schild aufrecht vor sich ab und stützt beide Hände darauf", "shield", "mounted", "hand body" },
                { "lässt den wachsamen Blick einmal ringsum gehen", nil, nil, "eyes head" },
            },
            tend = {
                { "poliert mit dem Ärmel den Rand des Schildes blank", "shield", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "begrüßt {target} mit ruhiger klarer Stimme", nil, nil, "voice" },
                { "nickt {target} zu und lässt den Blick einmal über die Umgebung wandern", nil, nil, "head eyes" },
            },
            battle = {
                { "rückt näher an {target} heran und hält schützend den Arm bereit", nil, "mounted", "body hand" },
            },
        },
    },
    retribution = {
        legend = { "Wer Unrecht tut, bekommt es mit {ihm|ihr} zu tun, und Ausreden helfen dann wenig.", "{Er|Sie} sieht nicht weg, wo Schwächere getreten werden, und {sein|ihr} Eifer ist gefürchtet." },
        note = {
            "Unrecht lässt mir keine Ruhe. Es brennt, bis ich etwas dagegen tue.",
            "Gerecht will ich sein, nicht grausam. Die Grenze ist schmaler, als mir lieb ist.",
            "Vergeben fällt mir schwer. Vielleicht ist das die härtere Prüfung.",
            "Bevor ich richte, will ich sicher sein. Ein falsches Urteil lässt sich nicht zurückholen.",
        },
        say = {
            { "Wer Schwächere tritt, kriegt's mit mir zu tun.", "Wer Schwächere tritt, bekommt es mit mir zu tun." },
            { "Wegschauen? Das hab ich nie gelernt.", "Wegzusehen habe ich nie gelernt." },
            { "Jede Schuld wird mal fällig. Manche schneller, wenn ich helfe.", "Jede Schuld wird einmal fällig. Manche früher, wenn ich nachhelfe." },
        },
        alone = {
            think = {
                { "zieht das Schwert ein Stück aus der Scheide und stößt es entschlossen zurück", "sword", nil, "hand" },
                { "presst die Kiefer zusammen und starrt finster vor sich hin", nil, nil, "face eyes" },
            },
            tend = {
                { "fährt mit dem Daumen prüfend an der Schneide des Schwertes entlang", "sword", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "legt die Faust an die Brust und sieht {target} offen an", nil, nil, "hand eyes" },
                { "verbeugt sich knapp und ernst vor {target}", nil, "mounted", "body head" },
            },
            battle = {
                { "nickt {target} fest zu und strafft die Schultern", nil, nil, "head body" },
            },
        },
    },
    beasts = {
        legend = { "Selbst scheue Tiere halten still, wenn {er|sie} näher kommt.", "{Er|Sie} redet mit dem Vieh wie mit {seinesgleichen|ihresgleichen}, und es scheint zuzuhören." },
        note = {
            "Ein Tier verstellt sich nicht. Vielleicht bin ich deshalb so gern unter Tieren.",
            "Vertrauen lässt sich nicht befehlen. Man muss es sich verdienen, jeden Tag aufs Neue.",
            "Ohne es zu merken, achte ich auf Ohren und Ruten. Sie sagen mehr als Worte.",
            "Allein fühle ich mich selten. Irgendwo raschelt, piept oder schnaubt immer jemand.",
        },
        say = {
            { "Tiere lügen nicht. Das kann man nicht von jedem sagen.", "Tiere lügen nicht. Das lässt sich nicht von jedem sagen." },
            { "Erst füttern, dann selber essen. So gehört sich das.", "Erst die Tiere versorgen, dann selbst essen. So gehört es sich." },
            { "Ein guter Gefährte braucht vier Pfoten und kein großes Gerede.", "Die besten Gefährten haben oft vier Pfoten und machen wenig Worte." },
        },
        alone = {
            think = {
                { "ahmt leise einen Vogelruf nach und horcht auf Antwort", "outdoors", nil, "voice head" },
                { "legt den Kopf schief und lauscht auf ein Rascheln", nil, nil, "head" },
            },
            tend = {
                { "zupft sich ein paar Tierhaare vom Ärmel", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "wendet {target} langsam das Gesicht zu und hebt die Hand", nil, nil, "face hand" },
                { "lächelt {target} schief an und reibt sich den Nacken", nil, nil, "face hand" },
            },
            battle = {
                { "pfeift {target} leise und ermunternd zu", nil, nil, "voice" },
            },
        },
    },
    marksman = {
        legend = { "{Er|Sie} wartet, ohne zu zucken, und wenn {er|sie} dann schießt, braucht es keinen zweiten Versuch.", "Man sagt, {er|sie} sehe eine Fliege an der Wand, lange bevor andere die Wand sehen." },
        note = {
            "Kurz vor dem Schuss ist alles still. Dort fühle ich mich zu Hause.",
            "Die Hand will früher als das Auge. Ich lasse sie nicht.",
            "Aus der Ferne sieht vieles anders aus. Manchmal klarer, manchmal nur kleiner.",
            "Ertappt: Schon wieder habe ich Entfernungen geschätzt, ganz ohne Anlass.",
        },
        say = {
            { "Ein guter Schuss reicht. Zehn schlechte nützen nix.", "Ein guter Schuss genügt. Zehn schlechte nützen nichts." },
            { "Nur keine Hast. Was ich sehe, seh ich gründlich.", "Nur keine Hast. Was ich ansehe, sehe ich mir gründlich an." },
            { "Von weitem sieht man oft mehr als mittendrin.", "Aus der Ferne erkennt man oft mehr als aus der Mitte." },
        },
        alone = {
            think = {
                { "kneift ein Auge zu und schätzt über den Daumen eine Entfernung", nil, nil, "eyes hand" },
                { "fixiert eine ferne Stelle und atmet ganz langsam aus", nil, "selfundead", "eyes body" },
            },
            tend = {
                { "blinzelt die Müdigkeit aus den Augen und massiert die Lider", nil, nil, "eyes hand" },
            },
        },
        toward = {
            greet = {
                { "sucht ohne Eile den Blick von {target} und lächelt knapp", nil, nil, "eyes face" },
                { "zieht die Brauen hoch und grüßt {target} mit einem kurzen Nicken", nil, nil, "head" },
            },
            battle = {
                { "deutet {target} mit dem Kinn die Richtung und späht in die Ferne", nil, nil, "head eyes" },
            },
        },
    },
    survival = {
        legend = { "Setzt man {ihn|sie} irgendwo in der Wildnis aus, ist {er|sie} vor den anderen wieder daheim.", "{Er|Sie} liest Spuren, wo andere nur Dreck sehen." },
        note = {
            "Der Boden erzählt immer etwas. Ich kann gar nicht anders, als es zu lesen.",
            "Wenig Gepäck, wenig Sorgen. Was fehlt, findet sich unterwegs oder wird eben gebaut.",
            "Ein gutes Nachtlager erkenne ich auf den ersten Blick. Ein weiches Bett macht mich eher misstrauisch.",
            "Die Wildnis schenkt nichts, aber sie betrügt auch nicht.",
        },
        say = {
            { "Ein Stück Schnur, ein Stock, der Rest findet sich.", "Mit etwas Schnur und einem Stock findet sich der Rest." },
            { "Ich guck immer zuerst, wo ich hintrete.", "Ich achte stets zuerst darauf, wohin ich trete." },
            { "Essbar ist mehr, als man glaubt. Schmecken muss es ja nicht.", "Essbar ist mehr, als man meint. Schmecken muss es freilich nicht." },
        },
        alone = {
            think = {
                { "geht in die Hocke und mustert den Boden nach Spuren", "outdoors", "mounted", "eyes body" },
                { "hält einen nassen Finger in die Luft und prüft den Wind", "outdoors", nil, "hand" },
            },
            tend = {
                { "kratzt getrockneten Schlamm von den Stiefeln", "boots", "mounted selftauren", "hand" },
            },
        },
        toward = {
            greet = {
                { "zeigt {target} die leeren Hände und lächelt", nil, nil, "hand face" },
                { "klopft sich den Staub von der Kleidung und grüßt {target} mit trockenem Lächeln", nil, nil, "hand face" },
            },
            battle = {
                { "gibt {target} lautlos mit der Hand das Zeichen zum Zusammenbleiben", nil, nil, "hand" },
            },
        },
    },
    assassin = {
        legend = { "Bei {ihm|ihr} prüft man den Becher lieber zweimal.", "{Er|Sie} kann lange warten, und wenn {er|sie} handelt, genügt ein einziger Stich." },
        note = {
            "Der richtige Augenblick kommt zu dem, der nicht nach ihm greift.",
            "Ein Tropfen zu viel, ein Tropfen zu wenig: In meinem Handwerk zählt das Maß.",
            "Zorn macht die Hand unsicher. Also lege ich ihn ab, bevor ich etwas anfasse.",
            "Ungewollt merke ich mir, wer wo sitzt und wer mit dem Rücken zur Tür.",
        },
        say = {
            { "Eile ist was für Pfuscher.", "Eile ist etwas für Stümper." },
            { "Ich red selten über meine Arbeit. Ist besser für die Stimmung.", "Über meine Arbeit spreche ich selten. Das ist der Stimmung zuträglich." },
            { "Ich koch selbst. Sicher ist sicher.", "Ich koche lieber selbst. Sicher ist sicher." },
        },
        alone = {
            think = {
                { "dreht den Dolch langsam zwischen den Fingern und betrachtet die Spitze", "dagger", nil, "hand eyes" },
                { "reibt nachdenklich Daumen und Zeigefinger aneinander", nil, nil, "hand" },
            },
            tend = {
                { "wischt mit spitzen Fingern und einem Lappen behutsam die Klinge ab", "dagger", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "verlagert lässig das Gewicht und grüßt {target} mit einem stillen Lächeln", nil, "mounted", "body face" },
                { "grüßt {target} beiläufig mit einem kaum sichtbaren Wink", nil, nil, "hand" },
            },
            battle = {
                { "wartet ruhig atmend und mit unbewegter Miene neben {target}", nil, "selftauren selfundead", "body face" },
            },
        },
    },
    combat = {
        legend = { "Wird es irgendwo handgreiflich, ist {er|sie} mittendrin und grinst noch dabei.", "{Er|Sie} hat flinke Hände, flinke Füße und ein Mundwerk, das beiden in nichts nachsteht." },
        note = {
            "Am wohlsten ist mir, wenn alles schnell gehen muss. Dann grüble ich nicht.",
            "Frechheit hat mich schon weiter gebracht als jede Vorsicht.",
            "Die Angst kommt bei mir immer erst hinterher. Dann allerdings gründlich.",
            "Beim Gegenüber schaue ich zuerst auf die Füße. Sie schwindeln seltener als der Mund.",
        },
        say = {
            { "Zwei flinke Hände und ein loses Maul, mehr brauch ich nicht.", "Zwei flinke Hände und eine lose Zunge, mehr brauche ich nicht." },
            { "Ich lass mich nicht lange bitten, wenn's rundgeht.", "Ich lasse mich nicht lange bitten, wenn es hoch hergeht." },
            { "Wer nix wagt, sitzt bloß rum.", "Wer nichts wagt, kommt nicht vom Fleck." },
        },
        alone = {
            think = {
                { "wirft den Dolch in die Luft und fängt ihn lässig wieder auf", "dagger", nil, "hand" },
                { "wippt auf den Fußballen und täuscht mit der Schulter einen Ausfall an", nil, "mounted selftauren", "body" },
            },
            tend = {
                { "zieht die Stiefelriemen stramm und federt prüfend nach", "boots", "mounted selftauren", "hand body" },
            },
        },
        toward = {
            greet = {
                { "deutet vor {target} mit Schwung eine Verbeugung an", nil, "mounted", "body" },
                { "hebt die Hand und lächelt {target} verwegen zu", nil, nil, "face hand" },
            },
            battle = {
                { "stupst {target} mit dem Ellbogen an und zählt lautlos bis drei", nil, "mounted outofreach", "body contact" },
            },
        },
    },
    subtlety = {
        legend = { "Man bemerkt {ihn|sie} erst, wenn {er|sie} schon neben einem steht.", "Eben war {er|sie} noch da, und keiner kann sagen, wann {er|sie} gegangen ist." },
        note = {
            "Niemand hat mich kommen hören. So ist es mir am liebsten.",
            "Im Schatten ist Platz für vieles, auch für einen Gedanken, den keiner sehen soll.",
            "Ich setze mich dorthin, wo ich alles sehe und kaum jemand mich. Das geschieht schon von selbst.",
            "Manchmal wünschte ich, jemand würde mich trotzdem bemerken.",
        },
        say = {
            { "Leise Sohlen sind mir lieber als große Auftritte.", "Leise Sohlen sind mir lieber als ein großer Auftritt." },
            { "Zuhören bringt mehr ein als Reden.", "Zuhören bringt mehr ein als das Reden." },
            { "Je weniger man von mir weiß, desto besser schlaf ich.", "Je weniger man von mir weiß, desto besser schlafe ich." },
        },
        alone = {
            think = {
                { "blickt kurz über die Schulter und rückt unauffällig zur Seite", nil, nil, "eyes head body" },
                { "setzt prüfend die Zehen auf und geht ein paar lautlose Schritte", nil, "mounted selftauren", "body" },
            },
            tend = {
                { "zieht die Kapuze tiefer ins Gesicht und richtet den Kragen", "hood", nil, "hand face" },
            },
        },
        toward = {
            greet = {
                { "macht {target} mit einem leichten Kopfnicken Platz", nil, "mounted", "head body" },
                { "neigt fast unmerklich den Kopf vor {target}", nil, nil, "head" },
            },
            battle = {
                { "tritt dicht an {target} heran und dämpft die Stimme", nil, "mounted", "body voice" },
            },
        },
    },
    discipline = {
        legend = { "Selbst wenn ringsum alles durcheinandergeht, bleibt {er|sie} gesammelt.", "{Er|Sie} hält zuerst sich selbst im Zaum, und dann nimmt {er|sie} andere in Schutz." },
        note = {
            "Ein geordneter Geist ist wie eine gefegte Stube. Nur muss man jeden Tag neu fegen.",
            "Ich darf fühlen, was ich will. Was ich davon zeige, bestimme ich.",
            "Wer andere schirmen will, darf selbst nicht wanken. Daran messe ich mich.",
            "Ein Gedanke schert immer wieder aus der Reihe. Vielleicht sollte ich ihm einmal zuhören.",
        },
        say = {
            { "Erst durchatmen, dann reden. So der Plan.", "Erst sammeln, dann sprechen. So halte ich es gern." },
            { "Vorbeugen ist mir lieber als Verbände wickeln.", "Vorbeugen ist mir lieber als heilen." },
            { "Mein Kopf ist aufgeräumt. Mein Gepäck nicht.", "In meinem Kopf herrscht Ordnung. In meinem Gepäck weniger." },
        },
        alone = {
            think = {
                { "faltet die Hände und verharrt in gesammeltem Schweigen", nil, nil, "hand body" },
                { "strafft die Schultern und glättet jede Regung im Gesicht", nil, nil, "face body" },
            },
            tend = {
                { "zupft Ärmel und Kragen ordentlich zurecht", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "faltet die Hände vor dem Bauch und grüßt {target} mit gesenkter Stimme", nil, nil, "hand voice" },
                { "richtet den Blick sanft auf {target} und lächelt gefasst", nil, nil, "eyes face" },
            },
            battle = {
                { "sammelt sich und nickt {target} ruhig zu", nil, nil, "head body" },
            },
        },
    },
    holy = {
        legend = { "{Er|Sie} bleibt bei den Kranken sitzen, wenn alle anderen schon schlafen gegangen sind.", "In {seiner|ihrer} Nähe fassen selbst Verzagte wieder ein wenig Mut." },
        note = {
            "Mein Glaube ist kein festes Haus. Ich baue jeden Tag ein wenig daran.",
            "Trost braucht wenig Worte. Meist genügt es, zu bleiben.",
            "Andere richte ich auf. Wer das bei mir tut, habe ich mich lange nicht gefragt.",
            "Ein Atemzug ohne Schmerz ist ein Geschenk. Man vergisst das so leicht.",
        },
        say = {
            { "Wer was auf dem Herzen hat, findet mich.", "Wer etwas auf dem Herzen hat, findet bei mir Gehör." },
            { "Hoffnung kostet nix. Ich verteil sie großzügig.", "Hoffnung kostet nichts. Ich teile sie gern aus." },
            { "Glauben heißt für mich: weitermachen und gut bleiben.", "Glauben heißt für mich, weiterzugehen und gütig zu bleiben." },
        },
        alone = {
            think = {
                { "bewegt stumm die Lippen in einem kurzen Gebet", nil, nil, "face voice" },
                { "legt eine Hand aufs Herz und senkt andächtig den Kopf", nil, nil, "hand head" },
            },
            tend = {
                { "massiert sich die müden Finger einen nach dem anderen", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "lächelt {target} warm an und hebt die Hand zum Gruß", nil, nil, "hand face" },
                { "legt den Kopf schief und lächelt {target} aufmunternd zu", nil, nil, "head face" },
            },
            battle = {
                { "drückt {target} kurz die Hand und lächelt dabei", nil, "mounted outofreach", "hand contact face" },
            },
        },
    },
    shadow = {
        legend = { "Wenn {er|sie} einen ansieht, fragt man sich, was {er|sie} schon alles weiß.", "{Er|Sie} spricht leise, und doch hallen {seine|ihre} Worte noch lange im Kopf nach." },
        note = {
            "Der Glaube wirft auch einen Schatten. Dort sehe ich Dinge, die im Hellen verborgen bleiben.",
            "Das Flüstern ist wieder da. Zuhören darf ich, gehorchen muss ich nicht.",
            "Fremde Gedanken liegen oft offener, als ihre Besitzer ahnen. Ich tue, als merkte ich nichts.",
            "Vor dem Dunkel fürchte ich mich weniger als davor, wie vertraut es mir geworden ist.",
        },
        say = {
            { "Jeder hat was Dunkles in sich. Ich red halt mit meinem.", "Ein jeder birgt etwas Dunkles. Ich spreche mit dem meinen." },
            { "Still ist es in meinem Kopf selten.", "In meinem Kopf ist es selten still." },
            { "Im Dunkeln hört man Sachen. Manche sogar nützlich.", "Das Dunkel erzählt manches. Einiges davon ist sogar nützlich." },
        },
        alone = {
            think = {
                { "neigt den Kopf zur Seite und lauscht auf eine Stimme ohne Mund", nil, nil, "head" },
                { "starrt misstrauisch auf den eigenen Schatten", nil, nil, "eyes" },
            },
            tend = {
                { "reibt sich gegen das innere Raunen die Schläfen", nil, nil, "hand head" },
            },
        },
        toward = {
            greet = {
                { "neigt den Kopf zur Seite und lächelt {target} kaum merklich zu", nil, nil, "head face" },
                { "verneigt sich höflich und sehr langsam vor {target}", nil, nil, "body" },
            },
            battle = {
                { "beugt sich zu {target} hinüber und raunt ein paar ruhige Silben", nil, "mounted", "body voice" },
            },
        },
    },
    elements = {
        legend = { "Wenn {er|sie} die Arme hebt, frischt der Wind auf, so sagt man jedenfalls.", "{Er|Sie} fragt die Erde und das Feuer um Rat, ehe {er|sie} jemanden sonst fragt." },
        note = {
            "Blitz, Glut und Stein gehorchen nicht. Sie lassen sich bitten, und manchmal sagen sie nein.",
            "Noch ehe die erste Wolke aufzieht, kribbelt es mir in den Fingern.",
            "Die Erde ist geduldig, das Feuer nie. In mir streiten beide.",
            "Ich bitte um viel. Darum vergesse ich das Danken nicht.",
        },
        say = {
            { "Die Luft riecht nach Ärger. Oder nach Gewitter.", "Etwas liegt in der Luft. Vielleicht nur ein Gewitter." },
            { "Mit dem Feuer muss man höflich sein, sonst beißt es.", "Dem Feuer begegnet man mit Höflichkeit, sonst beißt es." },
            { "Ein ordentlicher Donner, und mir geht's gleich besser.", "Ein kräftiger Donner, und mir wird gleich wohler." },
        },
        alone = {
            think = {
                { "streckt eine offene Hand in den Wind und horcht", "outdoors", nil, "hand head" },
                { "legt die Handfläche auf die Erde und wartet auf eine Antwort", "outdoors", "mounted", "hand body" },
            },
            tend = {
                { "fettet den Stab ein und prüft die Maserung", "staff", nil, "hand eyes" },
            },
        },
        toward = {
            greet = {
                { "lächelt {target} freundlich zu und hebt eine Augenbraue", nil, nil, "face" },
                { "stellt sich aufrecht vor {target} und grüßt mit fester Stimme", nil, "mounted", "body voice" },
            },
            battle = {
                { "lässt einen winzigen Funken zwischen den Fingern springen und nickt {target} zu", nil, nil, "hand eyes" },
            },
        },
    },
    enhancement = {
        legend = { "{Er|Sie} sucht das Getümmel, und man meint, den Sturm in jedem {seiner|ihrer} Hiebe zu hören.", "Wo andere die Elemente aus der Ferne rufen, trägt {er|sie} sie mitten ins Handgemenge." },
        note = {
            "Wind in den Armen, Stein in den Beinen. So fühle ich mich ganz.",
            "Aus der Ferne zu bitten, ist nichts für mich. Ich will spüren, was ich rufe.",
            "Manchmal knistert es mir noch in den Fingern, wenn längst alles still ist.",
            "Die Kraft ist geliehen. Gut, dass mich die Elemente gelegentlich daran erinnern.",
        },
        say = {
            { "Ich steh lieber dicht dran als weit hinten.", "Ich stehe lieber nah am Geschehen als weit zurück." },
            { "Vorsicht beim Händeschütteln, manchmal funkt's.", "Gebt acht beim Händedruck, bisweilen springt ein Funke über." },
            { "Der Sturm sitzt mir in den Knochen. Will raus.", "Der Sturm sitzt mir in den Knochen und will hinaus." },
        },
        alone = {
            think = {
                { "lässt die Waffe kreisen und fängt ihren Schwung mit dem Handgelenk ab", "weapon", nil, "hand" },
                { "schnippt mit den Fingern und sieht den kleinen Funken nach", nil, nil, "hand eyes" },
            },
            tend = {
                { "wickelt frisches Leder Windung für Windung um den Griff der Waffe", "weapon", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "tritt auf {target} zu und grüßt mit einem kurzen Lachen", nil, "mounted", "body voice" },
                { "klopft sich grinsend auf die Brust und grüßt {target}", nil, nil, "hand" },
            },
            battle = {
                { "legt {target} die Hand auf die Schulter und nickt entschlossen", nil, "mounted outofreach", "hand contact shoulder" },
            },
        },
    },
    waters = {
        legend = { "Bei {ihm|ihr} legt sich die Unruhe wie ein See nach dem Sturm.", "{Seine|Ihre} heilende Hand, so sagt man, sei kühl und sanft wie Quellwasser." },
        note = {
            "Wasser zwingt nichts und kommt doch überall hin. So möchte ich heilen.",
            "Die Kraft strömt nicht an jedem Tag gleich. Dagegen anzukämpfen ist sinnlos.",
            "Das Plätschern eines Bachs genügt, und meine Sorgen werden leiser.",
            "Nicht alles lässt sich fortspülen. Manches bleibt liegen wie ein Kiesel am Grund.",
        },
        say = {
            { "Trink erst mal was. Das hilft öfter, als man denkt.", "Trinkt zunächst einen Schluck. Das hilft öfter, als man meint." },
            { "Immer schön fließen lassen. Stauen macht bloß Ärger.", "Man muss die Dinge fließen lassen. Was sich staut, bringt Verdruss." },
            { "Regen stört mich nicht. Der ist auf meiner Seite.", "Regen stört mich nicht. Er ist auf meiner Seite." },
        },
        alone = {
            think = {
                { "wiegt sich leise hin und her wie im Takt der Wellen", nil, "mounted", "body" },
                { "formt die Hand zur Schale und betrachtet sie versonnen", nil, nil, "hand face" },
            },
            tend = {
                { "spült sich mit etwas Wasser die Hände und schüttelt die Tropfen ab", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "grüßt {target} mit einer langsamen fließenden Handbewegung", nil, nil, "hand" },
                { "lässt die Schultern sinken und lächelt {target} entgegen", nil, nil, "body face" },
            },
            battle = {
                { "atmet tief und ruhig und lädt {target} mit einer Geste zum Mitatmen ein", nil, "selftauren selfundead", "body hand" },
            },
        },
    },
    arcane = {
        legend = { "{Er|Sie} erklärt einem die Magie so lange, bis man entweder klüger geworden oder eingeschlafen ist.", "Über den Büchern vergisst {er|sie} Essen, Schlaf und manchmal den eigenen Besuch." },
        note = {
            "Jede Antwort bringt drei neue Fragen mit. Fertig werde ich damit nie.",
            "Hinter dem Zauber steckt eine Ordnung. Sie zu verstehen, reizt mich mehr, als sie zu nutzen.",
            "Mitten im Gespräch ertappe ich mich beim Rechnen.",
            "Manches Wissen lässt sich nicht wieder vergessen. Daran sollte ich denken, bevor ich weiterblättere.",
        },
        say = {
            { "Magie ist halb Kopfrechnen, halb Sturheit.", "Magie besteht zur Hälfte aus Rechnen und zur Hälfte aus Beharrlichkeit." },
            { "Ich hab da eine Theorie. Keine Angst, ich behalt sie für mich.", "Ich hätte da eine Theorie. Seid unbesorgt, ich behalte sie für mich." },
            { "Lesen macht klug. Und krumm.", "Lesen macht klug, allerdings auch einen krummen Rücken." },
        },
        alone = {
            think = {
                { "malt Zeichen in die Luft und verbessert kopfschüttelnd eines davon", nil, nil, "hand head" },
                { "murmelt eine Formel vor sich hin und stockt an derselben Stelle wie zuvor", nil, nil, "voice" },
            },
            tend = {
                { "reibt an einem alten Tintenfleck auf den Fingern", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "taucht wie aus tiefen Gedanken auf und lächelt {target} zerstreut zu", nil, nil, "eyes face" },
                { "grüßt {target} mit wachem Blick und einer kleinen Handbewegung", nil, nil, "eyes hand" },
            },
            battle = {
                { "überschlägt vor {target} halblaut die Möglichkeiten", nil, nil, "voice" },
            },
        },
    },
    fire = {
        legend = { "{Sein|Ihr} Gemüt ist wie Zunder, ein Funke genügt.", "Wo {er|sie} ist, wird selten gefroren und niemals lange gewartet." },
        note = {
            "Warten ist schlimmer als jede Verbrennung.",
            "Eine Flamme fragt nicht, ob sie darf. Ich sollte es gelegentlich tun.",
            "Im Feuer sehe ich immer Neues. Kalte Asche langweilt mich.",
            "Mein Eifer wärmt, solange ich ihn hüte. Sonst frisst er auch, was mir lieb ist.",
        },
        say = {
            { "Los, los! Vom Rumstehen wird nix warm.", "Nur zu! Vom Herumstehen wird nichts warm." },
            { "Kalt? Kenn ich bloß vom Hörensagen.", "Kälte kenne ich nur vom Hörensagen." },
            { "Meine Augenbrauen wachsen immer wieder nach. Meistens.", "Meine Augenbrauen sind noch jedes Mal nachgewachsen." },
        },
        alone = {
            think = {
                { "trommelt ungeduldig mit den Fingern", nil, nil, "hand" },
                { "starrt gebannt ins Leere mit einem Flackern im Blick", nil, nil, "eyes" },
            },
            tend = {
                { "befühlt versengte Haarspitzen und zupft sie ab", nil, nil, "hand body" },
            },
        },
        toward = {
            greet = {
                { "winkt {target} eilig zu und grinst", nil, nil, "hand face" },
                { "begrüßt {target} mit einem flinken Blick und reibt sich vergnügt die Hände", nil, nil, "hand eyes" },
            },
            battle = {
                { "stößt {target} munter mit der Schulter an und grinst dazu", nil, "mounted outofreach", "body contact shoulder" },
            },
        },
    },
    frost = {
        legend = { "Je hitziger die anderen werden, desto ruhiger wird {er|sie}.", "{Sein|Ihr} Blick kühlt jeden Streit ab, noch ehe ein Wort fällt." },
        note = {
            "Erst denken, dann handeln. Kalt ist das nicht, nur klar.",
            "Unter dem Eis fließt es weiter. Das muss ja nicht jeder wissen.",
            "Stille, glatte Flächen und gemessene Schritte: So ordnet sich mir die Welt.",
            "Meine Ruhe halten manche für Gleichgültigkeit. Sie irren.",
        },
        say = {
            { "Immer mit der Ruhe. Hitzköpfe gibt's genug.", "Nur ruhig. Hitzige Köpfe gibt es schon genug." },
            { "Ein kühler Kopf hat noch keinem geschadet.", "Ein kühler Kopf hat noch niemandem geschadet." },
            { "Frieren? Ich nenn das frisch.", "Frieren? Ich nenne das erfrischend." },
        },
        alone = {
            think = {
                { "haucht auf die Fingerspitzen und betrachtet den Reif darauf", nil, "selfundead", "hand eyes" },
                { "verschränkt die Arme und mustert alles mit kühlem Blick", nil, nil, "body eyes" },
            },
            tend = {
                { "streift sich feine Eiskristalle vom Ärmel", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "lächelt {target} gelassen an", nil, nil, "face" },
                { "neigt grüßend und mit kühler Ruhe den Kopf vor {target}", nil, nil, "head face" },
            },
            battle = {
                { "mahnt {target} mit einer knappen Handbewegung zur Geduld", nil, nil, "hand" },
            },
        },
    },
    affliction = {
        legend = { "Wer {ihn|sie} kränkt, spürt zunächst nichts, und gerade das sollte ihm Sorge machen.", "{Er|Sie} vergisst keine Kränkung und hat es mit der Antwort nie eilig." },
        note = {
            "Was langsam wirkt, wirkt gründlich.",
            "Ein Fluch gleicht einer Saat: ausbringen, schweigen, abwarten.",
            "Groll hält sich bei mir erstaunlich gut. Ob ich darauf stolz sein soll, weiß ich nicht.",
            "Alles welkt einmal. Seit ich das weiß, sehe ich genauer hin.",
        },
        say = {
            { "Nur keine Eile. Faulen tut's von ganz allein.", "Nur keine Eile. Der Verfall erledigt das Seine von selbst." },
            { "Ich bin nicht nachtragend. Ich heb bloß alles auf.", "Nachtragend bin ich nicht. Ich bewahre nur alles gut auf." },
            { "Ich kann warten. Das ist mein halbes Handwerk.", "Ich vermag zu warten. Darin liegt meine halbe Kunst." },
        },
        alone = {
            think = {
                { "zählt lautlos an den Fingern alte Kränkungen auf", nil, nil, "hand" },
                { "lächelt dünn über einen Gedanken und behält ihn für sich", nil, nil, "face" },
            },
            tend = {
                { "streicht langsam die Falten aus den Ärmeln", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "hebt vor {target} langsam die Hand zum Gruß und hält sie in der Luft", nil, nil, "hand eyes" },
                { "legt die Fingerspitzen aneinander und grüßt {target} mit gedehnter Stimme", nil, nil, "hand voice" },
            },
            battle = {
                { "wartet geduldig neben {target} und schaut unbeirrt nach vorn", nil, nil, "body eyes" },
            },
        },
    },
    demons = {
        legend = { "Man sagt, {er|sie} lese in jedem Handel auch das, was nie geschrieben wurde.", "{Sein|Ihr} Wille ist hart genug, dass selbst Dämonen sich daran die Zähne ausbeißen." },
        note = {
            "Ein Dämon dient nur, solange mein Wille fester bleibt als seiner.",
            "Jeder Handel hat seinen Preis. Man sollte ihn kennen, bevor man einschlägt.",
            "Dämonen flüstern süße und großzügige Angebote. Ich lese zuerst das Ende.",
            "Befehlen ist leicht. Keinen Augenblick nachzulassen ist schwer.",
        },
        say = {
            { "Ich les jeden Vertrag zweimal. Auch die ganz kleine Schrift.", "Ich lese jeden Vertrag zweimal, auch die kleinste Zeile." },
            { "Wer bei mir dient, muckt nur einmal auf.", "Wer mir dient, begehrt nur ein einziges Mal auf." },
            { "Schlechte Gesellschaft? Kann sein. Aber sie pariert.", "Schlechte Gesellschaft? Mag sein. Doch sie gehorcht." },
        },
        alone = {
            think = {
                { "murmelt harte Silben in einer Sprache von anderswo", nil, nil, "voice" },
                { "hebt gebieterisch einen Finger und duldet keinen Widerspruch", nil, nil, "eyes" },
            },
            tend = {
                { "rückt den Kragen mit herrischer Geste zurecht", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "nickt {target} geschäftsmäßig zu", nil, nil, "head" },
                { "hebt zum Gruß die Augenbrauen und lächelt {target} schmal zu", nil, nil, "face" },
            },
            battle = {
                { "zieht den Mundwinkel hoch und nickt {target} siegesgewiss zu", nil, nil, "face head" },
            },
        },
    },
    destruction = {
        legend = { "Wo {er|sie} richtig zulangt, braucht hinterher niemand mehr aufzuräumen, weil nichts mehr da ist.", "Schatten und Glut gehorchen {ihm|ihr}, und zimperlich geht {er|sie} mit beiden nicht um." },
        note = {
            "Die Macht will hinaus, mit aller Gewalt. Ich entscheide, wann.",
            "Einreißen geht schnell. Manchmal betrachte ich danach länger, was übrig ist, als mir lieb ist.",
            "Zart ist meine Kunst nicht. Ehrlich ist sie schon.",
            "Nach dem großen Lodern kommt eine Leere. Die verschweigt einem jeder.",
        },
        say = {
            { "Was ich anzünd, bleibt nicht lange stehen.", "Was ich entzünde, bleibt nicht lange stehen." },
            { "Feinarbeit macht wer anders.", "Die Feinarbeit überlasse ich anderen." },
            { "Keine Bange, ich ziel meistens richtig.", "Keine Sorge, ich ziele meistens richtig." },
        },
        alone = {
            think = {
                { "knetet die Hände wie über einer widerspenstigen Glut", nil, nil, "hand" },
                { "schätzt mit schmalen Augen die Brennbarkeit der Umgebung", nil, nil, "eyes head" },
            },
            tend = {
                { "klopft Ruß aus den Handschuhen und zieht sie wieder straff", "gloves", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "hebt knapp das Kinn und grüßt {target} ohne Umschweife", nil, nil, "head voice" },
                { "grüßt {target} mit einem knappen Wink aus dem Handgelenk", nil, nil, "hand" },
            },
            battle = {
                { "tritt neben {target} und lässt die Schultern kreisen", nil, "mounted", "body shoulder" },
            },
        },
    },
    balance = {
        legend = { "{Er|Sie} liest am Himmel, was andere im Kalender nachschlagen müssen.", "Zankt man sich, wägt {er|sie} beide Seiten so lange, bis alle ruhiger sind." },
        note = {
            "Auf jede Ebbe folgt die Flut, auf jeden Mond eine Sonne. Das tröstet mich.",
            "Zu viel Licht blendet ebenso wie zu wenig. Die Mitte suche ich noch.",
            "Unter den Sternen schrumpfen meine Sorgen auf ihre wahre Größe.",
            "Ich gehöre zum großen Kreis, nicht darüber. Das vergesse ich ungern.",
        },
        say = {
            { "Sonne und Mond streiten auch nicht. Die wechseln sich ab.", "Sonne und Mond streiten nicht. Sie wechseln einander ab." },
            { "Alles zu seiner Zeit, sagen die Sterne. Und die irren selten.", "Alles hat seine Zeit. So jedenfalls lese ich es in den Sternen." },
            { "Zu viel von was ist nie gut. Gilt auch fürs Gute.", "Ein Übermaß tut selten gut, selbst beim Guten." },
        },
        alone = {
            think = {
                { "legt den Kopf in den Nacken und befragt stumm den Himmel", "outdoors", nil, "head eyes" },
                { "wiegt auf beiden Handflächen Licht gegen Dunkel ab", nil, nil, "hand" },
            },
            tend = {
                { "streicht Laub und Erde aus den Falten des Umhangs", "cloak", nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "grüßt {target} mit einem langsamen Lächeln und ruhigem Nicken", nil, nil, "face head" },
                { "breitet ein wenig die Arme aus und grüßt {target}", nil, nil, "body hand" },
            },
            battle = {
                { "tritt neben {target} und steht dort fest wie ein alter Baum", nil, "mounted", "body" },
            },
        },
    },
    feral = {
        legend = { "{Er|Sie} bewegt sich wie ein Raubtier, weich und lauernd, auch auf gepflastertem Boden.", "In {seinen|ihren} Augen blitzt manchmal etwas, bei dem Hunde den Schwanz einziehen." },
        note = {
            "Das Tier in mir schläft nie ganz. Ich habe aufgehört, das zu wollen.",
            "Meine Nase weiß oft schneller Bescheid als mein Verstand.",
            "Enge Mauern machen mich unruhig. Ich brauche Boden, auf dem man rennen kann.",
            "Wild heißt nicht grausam. Ein Raubtier nimmt nicht mehr, als es braucht.",
        },
        say = {
            { "Ich riech Ärger, bevor er um die Ecke kommt.", "Ärger wittere ich, noch ehe er um die Ecke biegt." },
            { "Manchmal möcht ich einfach nur knurren.", "Bisweilen möchte ich einfach nur knurren." },
            { "Krallen hat jeder. Ich zeig meine bloß ehrlicher.", "Krallen hat ein jeder. Ich zeige die meinen nur offener." },
        },
        alone = {
            think = {
                { "hebt witternd die Nase in den Wind", "outdoors", nil, "head face" },
                { "spannt sich wie zum Sprung und entspannt sich wieder", nil, "mounted", "body" },
            },
            tend = {
                { "fährt sich mit gekrümmten Fingern durch das Haar", nil, "hood helmet headgear", "hand head" },
            },
        },
        toward = {
            greet = {
                { "blinzelt {target} langsam zu und lässt den Blick dabei weich werden", nil, nil, "eyes face" },
                { "hebt den Kopf und grüßt {target} mit einem tiefen zufriedenen Brummen", nil, nil, "head voice" },
            },
            battle = {
                { "knurrt an der Seite von {target} tief und kampfbereit", nil, nil, "voice" },
            },
        },
    },
    restoration = {
        legend = { "Unter {seinen|ihren} Händen treibt selbst ein dürrer Zweig wieder aus, so erzählt man.", "{Er|Sie} geht mit allem, was lebt, so behutsam um, als wäre es eben erst gekeimt." },
        note = {
            "Nichts wächst schneller, weil ich daran ziehe.",
            "Ein neuer Trieb an totem Holz: Mehr braucht es nicht, um mich froh zu machen.",
            "Pflegen heißt auch zurückschneiden. Das fällt mir schwerer als das Gießen.",
            "Unter altem Laub regt sich oft schon Neues. Man muss nur behutsam nachsehen.",
        },
        say = {
            { "Erde unter den Nägeln? Gehört so.", "Erde unter den Nägeln gehört bei mir dazu." },
            { "Wird schon wieder. Braucht bloß seine Zeit.", "Es wird schon wieder. Manches braucht nur seine Zeit." },
            { "Ich tret ungern auf junges Grün.", "Auf junges Grün trete ich nur ungern." },
        },
        alone = {
            think = {
                { "streicht behutsam über ein Blatt und flüstert ihm etwas zu", "outdoors", "mounted", "hand voice" },
                { "zerreibt eine Prise Erde zwischen den Fingern und riecht daran", "outdoors", "mounted", "hand face" },
            },
            tend = {
                { "klaubt Samen und Kletten aus den Kleidern", nil, nil, "hand" },
            },
        },
        toward = {
            greet = {
                { "lächelt {target} offen an und neigt leicht den Kopf", nil, nil, "face head" },
                { "hält {target} die offene Hand hin mit der Handfläche nach oben", nil, nil, "hand" },
            },
            battle = {
                { "schaut {target} an und atmet einmal tief durch", nil, "selftauren selfundead", "eyes body" },
            },
        },
    },
} })
