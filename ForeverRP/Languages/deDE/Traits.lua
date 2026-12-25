local _, FRP = ...

-- German: the traits of character (Traits.lua of the addon). label: the option's name. note: the journal, first person, true any day.
-- say: aloud to someone just greeted, { rough, polite }. alone: think, tend, rest, look, third person without a subject, lower case, no mark.

FRP.addLanguage("de", { traits = {
    gourmand = {
        label = "Freude am Essen",
        note = {
            "Ein gutes Mahl hebt mir die Laune, und dazu stehe ich.",
            "Ich weiß oft nicht mehr, wann etwas geschah. Aber was es dazu zu essen gab, das weiß ich noch.",
            "Manche Geschmäcker bringen ganze Jahre zurück. Ich hüte sie gut.",
            "Allein zu essen geht. Geteilt schmeckt alles nach mehr.",
            "Wenn mir das Herz schwer ist, koche ich. Die Hände wissen dann, wohin.",
            "Ein hastig verschlungener Bissen ist ein verlorener. Ich kaue mit Bedacht.",
        },
        say = {
            { "Beim Essen versteh ich keinen Spaß. Na ja, fast keinen.", "Die Tafel nehme ich, offen gestanden, sehr ernst." },
            { "Brot und Käse, mehr braucht's nicht. Gut müssen sie halt sein.", "Mir genügen Brot und Käse, sofern beides gut ist." },
            { "Ich koste lieber zweimal. Man will ja gerecht urteilen.", "Ich pflege zweimal zu kosten, ehe ich urteile." },
            { "Für eine gute Suppe lauf ich jeden Umweg.", "Für eine gute Suppe ist mir kein Umweg zu weit." },
            { "Über Gewürze kann ich reden, bis dir die Ohren abfallen.", "Über Gewürze vermag ich weit länger zu sprechen, als schicklich ist." },
        },
        alone = {
            think = {
                { "denkt an einen lang vermissten Geschmack und lächelt still", nil, nil, "face" },
                { "stellt im Kopf ein Festmahl Gang für Gang zusammen", nil, nil, "head" },
            },
            tend = { { "putzt liebevoll den eigenen Löffel blank", nil, nil, "hand" } },
            rest = { { "schließt die Augen und lässt in Gedanken eine gute Mahlzeit nachklingen", nil, "mounted", "eyes head" } },
            look = { { "schnuppert hoffnungsvoll in alle Richtungen", nil, "selfundead", "head face" } },
        },
    },
    diplomat = {
        label = "Taktgefühl",
        note = {
            "Ein unbedachtes Wort ist schnell gesagt und schwer zurückzuholen. Darum wäge ich.",
            "Streit liegt mir wie ein Stein im Magen, selbst wenn er mich nichts angeht.",
            "Meistens wollen zwei Streitende dasselbe und nennen es bloß verschieden.",
            "Ich kann freundlich nicken und anderer Meinung sein. Ob das klug ist oder feige, frage ich mich selbst.",
            "Manchmal ist Schweigen die beste Antwort. Es fällt mir schwerer, als man meint.",
            "Zuerst zuhören, bis der andere fertig ist. Oft erledigt sich damit schon die Hälfte.",
        },
        say = {
            { "Ich streit nicht gern. Reden geht fast immer.", "Dem Streit ziehe ich stets das Gespräch vor." },
            { "Ich hör mir erst beide Seiten an, dann red ich.", "Ehe ich urteile, höre ich gern beide Seiten." },
            { "Recht haben muss ich nicht. Hauptsache, keiner geht im Zorn.", "Mir liegt weniger am Rechthaben als daran, dass niemand im Zorn scheidet." },
            { "Der Ton macht's. Hat mir schon manche Beule erspart.", "Der rechte Ton hat mir schon manchen Verdruss erspart." },
            { "Wenn zwei sich zanken, steh ich gern dazwischen. Nicht immer schlau.", "Gerate ich zwischen zwei Streitende, versuche ich unweigerlich zu vermitteln." },
        },
        alone = {
            think = {
                { "legt sich in Gedanken eine heikle Antwort zurecht und verwirft sie wieder", nil, nil, "head" },
                { "wiegt den Kopf bedächtig von einer Seite zur anderen", nil, nil, "head" },
            },
            tend = { { "zupft die Kleidung sorgfältig zurecht", nil, nil, "hand body" } },
            rest = { { "faltet die Hände im Schoß und genießt die Stille", nil, "mounted", "hand body" } },
            look = { { "sieht sich mit freundlicher Zurückhaltung um", nil, nil, "eyes" } },
        },
    },
    traveller = {
        label = "Fernweh",
        note = {
            "Bleibe ich zu lange an einem Ort, werden mir die Füße schwer und der Kopf unruhig.",
            "Eine gute Karte kann ich stundenlang betrachten. Die weißen Flecken am liebsten.",
            "Was hinter der nächsten Biegung liegt, will ich mit eigenen Augen sehen.",
            "Zu Hause ist für mich kein Ort. Eher ein paar Dinge, die überallhin mitkommen.",
            "Jede Gegend hat ihren eigenen Geruch. Daran erinnere ich mich noch lange.",
            "Unterwegs ordnen sich meine Gedanken. Schritt für Schritt wird auch das Schwere tragbar.",
        },
        say = {
            { "Lange rumsitzen ist nix für mich. Mir juckt's in den Beinen.", "Lange still zu sitzen, ist meine Sache nicht." },
            { "Die halbe Welt kenn ich noch nicht. Das muss sich ändern.", "Es gibt noch so viele Länder, die ich nicht kenne. Das lässt mir keine Ruhe." },
            { "Ich verlauf mich gern. Da findet man die besten Ecken.", "Ich komme gern vom Wege ab. So entdeckt man das Schönste." },
            { "Heute hier, morgen woanders. So hab ich's gern.", "Heute hier, morgen anderswo: So ist es mir am liebsten." },
            { "Gib mir 'ne Karte, und ich bin den ganzen Abend beschäftigt.", "Über einer Landkarte vergesse ich leicht die Zeit." },
        },
        alone = {
            think = {
                { "zeichnet mit dem Finger einen erträumten Weg in die Luft", nil, nil, "hand" },
                { "sagt sich lautlos die Namen ferner Länder vor", nil, nil, "voice head" },
            },
            tend = { { "wippt prüfend in den Stiefeln und zieht sie fester", "boots", "mounted selftauren", "body hand" } },
            rest = { { "streckt die Beine aus und wippt schon wieder mit den Füßen", nil, "mounted selftauren", "body" } },
            look = { { "späht lange und sehnsüchtig zum Horizont", "outdoors", nil, "eyes" } },
        },
    },
    studious = {
        label = "Wissensdurst",
        note = {
            "Was ich nicht verstehe, lässt mir keine Ruhe, bis ich es begriffen habe.",
            "Ich schreibe auf, was ich lerne. Mein Gedächtnis allein ist mir nicht treu genug.",
            "Ich ändere meine Meinung, wenn die Gründe gut sind. Leicht fällt es trotzdem nicht.",
            "Ich frage lieber dumm, als klug zu nicken und nichts verstanden zu haben.",
            "Manches lässt sich nicht erklären, nur erleben. Das einzusehen, fiel mir schwer.",
            "Alte Schriften haben Geduld mit mir. Sie sagen alles auch ein drittes Mal.",
        },
        say = {
            { "Ich will immer wissen, wie was geht. Kann nicht anders.", "Ich möchte den Dingen auf den Grund gehen, ich kann nicht anders." },
            { "Ich kritzel mir alles auf, sonst ist es weg.", "Ich halte mir alles schriftlich fest, sonst geht es verloren." },
            { "Ein dickes Buch schreckt mich nicht. Eher ein dünnes.", "Ein dicker Band schreckt mich nicht, eher ein allzu dünner." },
            { "Warum? Mit dem Wort geh ich allen auf die Nerven.", "Mein häufiges Warum stellt manche Geduld auf die Probe." },
            { "Wieder was gelernt, sag ich mir gern. Am liebsten jeden Tag.", "An jedem Tag etwas zu lernen, ist mir ein stilles Vergnügen." },
        },
        alone = {
            think = {
                { "prägt sich murmelnd eine Einzelheit ein", nil, nil, "voice head" },
                { "runzelt die Stirn über einer Frage ohne Antwort", nil, nil, "face head" },
            },
            tend = { { "sortiert die eigenen Notizen und liest sich dabei fest", nil, nil, "hand" } },
            rest = { { "kritzelt ein paar Gedanken auf einen Zettel und streicht die Hälfte wieder durch", nil, "mounted", "hand eyes" } },
            look = { { "betrachtet eine unscheinbare Kleinigkeit ganz aus der Nähe", nil, nil, "eyes" } },
        },
    },
    cautious = {
        label = "Vorsicht",
        note = {
            "Ich rechne mit dem Schlimmsten. Kommt es anders, freue ich mich umso mehr.",
            "Lieber packe ich zwei Dinge zu viel ein als eines zu wenig.",
            "Bevor ich irgendwo hineingehe, will ich wissen, wie ich wieder herauskomme.",
            "Eile macht Fehler. Ich nehme mir die Zeit, auch wenn andere drängeln.",
            "Sorgen halten mich wach. Manchmal halten sie mich auch am Leben.",
            "Alles lässt sich nicht vorhersehen. Damit hadere ich und bereite mich trotzdem vor.",
        },
        say = {
            { "Ich trau keiner Sache, bloß weil sie bisher gehalten hat.", "Ich verlasse mich ungern darauf, dass etwas bisher gut ging." },
            { "Ich hab immer was in der Hinterhand. Nur für den Fall.", "Für den Notfall halte ich stets etwas zurück." },
            { "Wird schon gut gehen? Den Satz mag ich gar nicht.", "Dem Satz, es werde schon gut gehen, misstraue ich von Herzen." },
            { "Nenn mich ruhig Angsthase. Dafür steh ich noch.", "Man mag mich ängstlich nennen. Ich nenne es umsichtig." },
            { "Ich rechne mit allem. Auch damit, dass nix passiert.", "Ich bin auf alles gefasst, selbst darauf, dass nichts geschieht." },
        },
        alone = {
            think = {
                { "zählt an den Fingern mögliche Missgeschicke auf", nil, nil, "hand head" },
                { "spielt im Kopf einen Rückzug durch und dann noch einen zweiten", nil, nil, "head" },
            },
            tend = { { "tastet der Reihe nach alle Taschen ab", nil, nil, "hand" } },
            rest = { { "setzt sich nur halb und bleibt bereit sofort aufzuspringen", nil, "mounted", "body" } },
            look = { { "wirft rasch einen Blick über die eine Schulter und dann über die andere", nil, nil, "eyes head" } },
        },
    },
    hardworking = {
        label = "Fleiß",
        note = {
            "Ohne etwas zu tun, werde ich unruhig. Meine Hände wollen Arbeit.",
            "Gute Arbeit braucht kein Lob. Dass sie hält, genügt mir.",
            "Eins nach dem anderen. So wird auch der größte Haufen klein.",
            "Halbfertiges verfolgt mich bis in den Schlaf.",
            "Arbeit ordnet die Gedanken. Wenn alles wankt, mache ich einfach weiter.",
            "Ausruhen will gelernt sein. Ich übe noch.",
        },
        say = {
            { "Gibt's was zu tun? Rumstehen liegt mir nicht.", "Untätig zu bleiben, fällt mir schwer." },
            { "Wenn ich was anfang, mach ich's auch fertig.", "Was ich beginne, bringe ich auch zu Ende." },
            { "Ordentlich oder gar nicht. Pfusch kommt mir nicht ins Haus.", "Ich tue eine Sache gründlich oder gar nicht." },
            { "Schwielen hab ich gern. Die lügen nicht.", "Auf die Spuren ehrlicher Arbeit an meinen Händen bin ich stolz." },
            { "Feierabend? Klar. Gleich nach dem einen Handgriff noch.", "Ich ruhe mich gern aus, sobald nur diese eine Kleinigkeit getan ist." },
        },
        alone = {
            think = {
                { "geht im Kopf die unerledigten Arbeiten durch", nil, nil, "head" },
                { "sucht schon mit den Händen nach der nächsten Aufgabe", nil, nil, "hand" },
            },
            tend = { { "bringt die eigene Ausrüstung gründlich auf Vordermann", nil, nil, "hand" } },
            rest = { { "will nur kurz verschnaufen und knotet dabei schon wieder an etwas herum", nil, "mounted", "hand body" } },
            look = { { "sucht ringsum nach etwas Reparaturbedürftigem", nil, nil, "eyes" } },
        },
    },
    superstitious = {
        label = "Aberglaube",
        note = {
            "Vor jedem Aufbruch klopfe ich dreimal auf Holz. Schaden kann es nicht.",
            "Eine Feder vor meinen Füßen hat etwas zu bedeuten. Ich hebe sie auf.",
            "Gewisse Dinge spricht man nicht aus, sonst hören sie es und kommen.",
            "Geht etwas schief, grüble ich, welches Zeichen ich übersehen habe.",
            "Mein Glücksbringer hat nicht alles verhindert. Ablegen werde ich ihn trotzdem nicht.",
            "Sieben ist eine gute Zahl. Woher ich das habe, weiß ich nicht mehr, aber ich halte daran fest.",
        },
        say = {
            { "Ich pfeif nie nach Einbruch der Nacht. Das ruft was.", "Bei Dunkelheit pfeife ich nie. Man weiß nicht, wer es hört." },
            { "Ohne meinen Glücksbringer geh ich keinen Schritt.", "Ohne meinen Glücksbringer gehe ich nirgendwohin." },
            { "Ich spuck lieber einmal zu oft über die Schulter.", "Lieber spucke ich einmal zu viel über die Schulter als einmal zu wenig." },
            { "An Zufälle glaub ich nicht. Das sind alles Winke.", "An Zufälle glaube ich nicht recht. Vieles ist ein Wink." },
            { "Mit dem linken Fuß zuerst? Niemals, nicht mit mir!", "Ich achte sehr darauf, nie mit dem linken Fuß zu beginnen." },
        },
        alone = {
            think = {
                { "murmelt vorsichtshalber eine alte Abwehrformel", nil, nil, "voice" },
                { "macht bei einem unguten Gedanken verstohlen ein Abwehrzeichen", nil, nil, "hand" },
            },
            tend = { { "reibt den Glücksbringer blank und haucht noch einmal darauf", nil, "selfundead", "hand" } },
            rest = { { "hält sitzend den Glücksbringer fest in der geschlossenen Hand", nil, "mounted", "hand body" } },
            look = { { "sucht den Himmel nach einem Zeichen ab", "outdoors", nil, "eyes head" } },
        },
    },
    boastful = {
        label = "Eitelkeit",
        note = {
            "Ich kann einiges, und es wäre schade, wenn niemand davon erführe.",
            "Beim Erzählen wird bei mir manches größer. Auf dieser Seite darf ich es zugeben: Nicht alles war so.",
            "Ein Lob bewahre ich lange und hole es an trüben Tagen wieder hervor.",
            "Ein gutes Bild abgeben will ich, auch dann, wenn mir nicht danach ist.",
            "Fehler gestehe ich ungern ein, am wenigsten mir selbst.",
            "Ich möchte, dass man sich an mich erinnert. Ist das so vermessen?",
        },
        say = {
            { "Von mir wirst du noch hören. Wart's nur ab.", "Von mir werdet Ihr noch hören, dessen bin ich gewiss." },
            { "Bescheiden bin ich auch. Sogar besser als die meisten.", "Auch an Bescheidenheit übertrifft mich, wie ich meine, kaum jemand." },
            { "Geschichten? Hab ich. Und in allen komm ich gut weg.", "An Geschichten mangelt es mir nicht, und ich schneide in allen vorzüglich ab." },
            { "Gut aussehen ist Arbeit. Ich bin da sehr fleißig.", "Auf eine gute Erscheinung verwende ich, ich gestehe es, viel Sorgfalt." },
            { "Mir gelingt fast alles auf Anhieb. Auf den zweiten.", "Mir gelingt nahezu alles auf Anhieb, spätestens auf den zweiten." },
        },
        alone = {
            think = {
                { "schmückt in Gedanken eine eigene Heldentat aus", nil, nil, "head" },
                { "übt lautlos eine bescheidene Miene für kommendes Lob", nil, nil, "face" },
            },
            tend = { { "streicht sich mit großer Geste das Haar zurecht", nil, "hood helmet headgear", "hand head" } },
            rest = { { "setzt sich in Pose wie für ein Standbild", nil, "mounted", "body" } },
            look = { { "sieht sich unauffällig nach Bewunderern um", nil, nil, "eyes" } },
        },
    },
    melancholy = {
        label = "Wehmut",
        note = {
            "Das Abendlicht rührt mich, gerade weil es nicht bleibt.",
            "Manches alte Lied geht mir nach, und ich lasse es gewähren.",
            "Ich vermisse Orte, die es so nicht mehr gibt. Vielleicht gab es sie nie ganz so.",
            "Selbst in frohen Stunden ahne ich, dass ich mich nach ihnen sehnen werde.",
            "Namen und Gesichter trage ich mit mir. Sie wiegen, doch ich gäbe keines her.",
            "Die Traurigkeit ist ein leiser Gast. Ich habe gelernt, neben ihr weiterzugehen.",
        },
        say = {
            { "Ich häng gern alten Zeiten nach. Ist halt so.", "Ich verweile in Gedanken gern bei vergangenen Zeiten." },
            { "Wehmütig bin ich öfter. Das gehört halt zu mir.", "Eine leise Wehmut begleitet mich oft. Sie gehört zu mir." },
            { "Das Schöne hält nie lang. Drum schau ich genau hin.", "Schönes währt nicht lange. Darum betrachte ich es genau." },
            { "Die alten Lieder kriegen mich jedes Mal.", "Die alten Lieder rühren mich jedes Mal aufs Neue." },
            { "Ich werf selten was weg. An allem hängt 'ne Erinnerung.", "Ich trenne mich schwer von Dingen, an denen Erinnerungen hängen." },
        },
        alone = {
            think = {
                { "summt leise ein altes Lied und bricht mittendrin ab", nil, nil, "voice" },
                { "denkt an ein Gesicht von früher und seufzt kaum hörbar", nil, "selfundead", "head voice" },
            },
            tend = { { "wickelt ein kleines Andenken sorgsam wieder in sein Tuch", nil, nil, "hand" } },
            rest = { { "stützt die Wange in die Hand und verliert sich in Erinnerungen", nil, "mounted", "hand head" } },
            look = { { "blickt lange in die Ferne und wird ganz still", "outdoors", nil, "eyes" } },
        },
    },
    miserly = {
        label = "Sparsamkeit",
        note = {
            "Abends rechne ich nach. Erst wenn alles stimmt, habe ich Ruhe.",
            "Jede Münze, die geht, schaue ich noch lange an. In Gedanken.",
            "Wegwerfen kann ich nichts. Alles taugt noch zu irgendetwas.",
            "Ich kaufe selten, und dann nur, was lange hält.",
            "Ein kleiner Notgroschen beruhigt mich mehr als jedes gute Wort.",
            "Geben fällt mir schwer. Umso mehr soll es bedeuten, wenn ich es tue.",
        },
        say = {
            { "Ich dreh jede Münze dreimal um. Mindestens.", "Ich pflege jede Münze mehrmals umzudrehen." },
            { "Geschenkt nehm ich alles. Bezahlt wird später.", "Ein Geschenk schlage ich niemals aus, das gebietet die Höflichkeit." },
            { "Flicken statt neu kaufen, so mach ich das.", "Ich lasse lieber flicken, als Neues zu erstehen." },
            { "Geiz? Ach was. Ich kann bloß rechnen.", "Geizig bin ich keineswegs. Ich verstehe mich nur aufs Rechnen." },
            { "Verleihen tu ich nix. Kommt ja nie zurück.", "Vom Verleihen halte ich wenig. Allzu selten kehrt etwas zurück." },
        },
        alone = {
            think = {
                { "rechnet stumm etwas nach und kommt auf denselben Verdruss", nil, nil, "head" },
                { "verschiebt in Gedanken eine Ausgabe auf das nächste Jahr", nil, nil, "head" },
            },
            tend = { { "wickelt einen kurzen Rest Faden sorgsam auf", nil, nil, "hand" } },
            rest = { { "sitzt da und rechnet an den Fingern etwas nach", nil, "mounted", "hand body" } },
            look = { { "sucht den Boden nach verlorenen Kupferstücken ab", nil, "mounted", "eyes" } },
        },
    },
} })
