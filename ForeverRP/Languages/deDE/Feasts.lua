local _, FRP = ...

-- German (deDE): journal drafts written in a city or an inn during a feast.

FRP.addLanguage("de", { feasts = {
voiledhiver = {
    rustre = {
        "Winterhauch. Überall Schneemänner und gute Laune. Ich tu, als ging mich das nichts an.",
        "Großvater Winter hat die Städte im Griff. Sogar die Griesgrame grinsen. Ich fast auch.",
        "Päckchen, Lichter, Gebimmel. Zu viel Getue, aber ich bin ganz froh, dass ich's sehen darf.",
    },
    noble = {
        "Das Winterhauchfest ist eingekehrt, und selbst Fremde wünschen einander Gutes.",
        "Ich sehe die Leute zwischen Geschenken und Lichtern und bin dankbarer, als ich sagen kann.",
        "Die Stadt trägt ihren Festschmuck. Möge dieser Friede länger währen als das Fest.",
    },
    mysterious = {
        "Verschnürte Päckchen überall. Jedes ein Geheimnis, und keines verrät, was in ihm steckt.",
        "Die Schneemänner stehen still. Zu still. Ich behalte sie im Auge.",
        "Großvater Winter lacht laut. Wer so laut lacht, weiß etwas, das wir nicht wissen.",
    },
    jovial = {
        "Winterhauch! Alles glitzert, alles bimmelt, und ich stecke [als fröhlichster Gast|als fröhlichste Seele] mittendrin.",
        "So viele Geschenke! Ich hoffe natürlich ganz bescheiden, dass eins davon für mich ist.",
        "Ein Schneemann grinst mich an. Wir zwei verstehen uns, glaube ich.",
    },
},
solstice = {
    rustre = {
        "Sonnenwende. Überall Feuer und Leute, die zu nah dran stehen. Schön anzusehen ist es.",
        "Holzrauch in jeder Gasse. Ich sitz lieber etwas abseits und guck zu.",
        "Alle feiern die Flammen. Ich bin dabei, mehr oder weniger, und mecker nicht.",
    },
    noble = {
        "Die Sonnwendfeuer leuchten, und die Leute rücken zusammen. Ein würdiger Anblick.",
        "Ich sehe die Flammen tanzen und bin erfüllt von einer stillen Zuversicht.",
        "Das Jahr steht auf seiner Höhe. Möge sein Licht noch lange in uns nachklingen.",
    },
    mysterious = {
        "Die Flammen der Sonnenwende zeichnen Gestalten. Nicht alle davon gefallen mir.",
        "Hinter jedem Feuer wartet ein längerer Schatten. Ich bin aufmerksam.",
        "Funken steigen auf und verlöschen. Was sie wohl mit sich forttragen?",
    },
    jovial = {
        "Sonnenwende! Überall lodert es, und zum Glück kann keiner behaupten, ich wär's gewesen.",
        "Feuer, Gelächter, Rauch in den Haaren. Ich bin rundum zufrieden.",
        "Die einen tanzen, die anderen springen. Ich bin [der Fachmann|die Fachfrau] fürs Zuschauen.",
    },
},
sanssaint = {
    rustre = {
        "Kürbisfratzen an jeder Ecke. Die glotzen. Und wie die glotzen.",
        "Schlotternächte. Süßes hier, Saures da. Ich bin auf alles gefasst.",
        "Überall Grusel und Geschrei. Wer da zusammenzuckt, ist selber schuld.",
    },
    noble = {
        "Die Schlotternächte erinnern an die Befreiung der Verlassenen. Ich denke mit Ernst daran.",
        "Laternen und Fratzen schmücken die Stadt. Hinter dem Schabernack liegt eine ernste Geschichte.",
        "Ich sehe die Ausgelassenheit dieser Nächte und bin nachdenklicher als sonst.",
    },
    mysterious = {
        "In den Schlotternächten hat jede Laterne ein Gesicht. Und jedes Gesicht sieht her.",
        "Es raschelt, wo niemand steht. Ich bin wachsam, nicht ängstlich.",
        "Man erzählt vom Reiter ohne Kopf. Die Stimmen werden dabei auffallend leise.",
    },
    jovial = {
        "Kürbisse, Spuk und Süßkram an jeder Theke. Ich bin begeistert und nur ein bisschen erschrocken.",
        "Alle gruseln sich um die Wette. Ich gewinne, ganz ohne Verkleidung.",
        "Süßes oder Saures! Die Wirte haben alle Hände voll zu tun, und ich schaue vergnügt zu.",
    },
},
amour = {
    rustre = {
        "Liebe in der Luft. Man kommt kaum durch vor lauter Geturtel.",
        "Sogar die Wachen verschenken Zeug. Ich bin [der Einzige|die Einzige] mit klarem Kopf.",
        "Rosa Kram, verschämte Blicke. Albern. Irgendwie auch nett, sag ich aber keinem.",
    },
    noble = {
        "In den Straßen tauscht man Zeichen der Zuneigung. Ein sanfter Anblick in rauen Zeiten.",
        "Ich sehe die Beschenkten lächeln und bin gerührt, ohne es zu verbergen.",
        "Liebe liegt in der Luft. Möge sie auch jene finden, die abseits stehen.",
    },
    mysterious = {
        "Geflüster, Briefchen, rasche Blicke. Diese Stadt ist voller Geheimnisse, und ich bin ganz Auge.",
        "Ein Geschenk wandert von Hand zu Hand. Wer es zuerst gab, weiß wohl niemand mehr.",
        "Zu viele Lächeln ringsum. Hinter manchem steckt gewiss ein Plan.",
    },
    jovial = {
        "Überall Verliebte! Ich bin niemandes heimlicher Schwarm und trage es tapfer.",
        "Pralinen, Seufzer, rote Ohren. Ein herrliches Schauspiel, und der Eintritt ist frei.",
        "Selbst die strengste Wache guckt verträumt. Das allein ist das Fest schon wert.",
    },
},
enfants = {
    rustre = {
        "Kinderwoche. Überall kleines Volk mit großen Augen. Na gut, die sind schon in Ordnung.",
        "Die Waisen staunen über alles. Ich geb [den Ungerührten|die Ungerührte]. Klappt nur halb.",
        "Fragen, Gekicher, Gewusel. Laut ist es, aber den Kleinen gönn ich's.",
    },
    noble = {
        "Die Waisenkinder sehen mit staunenden Augen in die Welt. Ich bin bewegt.",
        "In dieser Woche wird sichtbar, wofür so viele gekämpft haben.",
        "Ein Kinderlachen in den Straßen. Kein Heldenlied klingt mir schöner.",
    },
    mysterious = {
        "Die Waisen beobachten alles. Was sie sich merken, wird man erst in Jahren wissen.",
        "Kleine Schritte hinter großen Helden. Wer führt da eigentlich wen?",
        "Ich bin still unter all dem Kinderlärm. Manche Augen blicken erstaunlich alt.",
    },
    jovial = {
        "Kinderwoche! Alle Helden sehen plötzlich sehr ratlos aus, und ich genieße es.",
        "Große Augen, klebrige Finger, endlose Fragen. Ich bin hingerissen und schon vom Zusehen müde.",
        "Die Kleinen halten jeden hier für berühmt. Mich auch, hoffe ich.",
    },
},
artifices = {
    rustre = {
        "Es kracht zu jeder Stunde. Ruhe gibt's nicht, dafür was zu gucken.",
        "Bunte Funken über den Dächern. Ganz hübsch. Mehr sag ich nicht.",
        "Das Geknalle geht durch Mark und Bein. Ich bin hellwach und halb begeistert.",
    },
    noble = {
        "Zum Feuerwerk heben alle gemeinsam den Blick. In solchen Augenblicken sind wir eins.",
        "Azeroth feiert. Ich bin froh, diese Freude mitten unter den Leuten zu spüren.",
        "Licht um Licht entfaltet sich. Möge die Hoffnung nicht so rasch vergehen wie diese Funken.",
    },
    mysterious = {
        "Zwischen zwei Raketen liegt eine Stille, in der man manches hört.",
        "Buntes Licht fällt durch die Fenster. Für einen Lidschlag sehen alle Gesichter fremd aus.",
        "Ich bin der stille Gast mitten im Getöse und sehe lieber die Leute an als die Funken.",
    },
    jovial = {
        "Bumm, zisch, aah! Ich bin [der Lauteste|die Lauteste] beim Staunen, und das mit Absicht.",
        "Feuerwerk ohne Ende. Mein Nacken ist steif und ich bin kein bisschen satt davon.",
        "Jede Rakete schöner als die vorige. Bis die nächste kommt und alles widerlegt.",
    },
},
jardin = {
    rustre = {
        "Nobelgartenfest. Gestandene Leute wühlen im Gras nach Eiern. Ich sag nichts.",
        "Überall Sucherei und lange Gesichter. Unterhaltsam ist das schon.",
        "Eier hinter jedem Strauch, heißt es. Bin gespannt, wer sich am dümmsten anstellt.",
    },
    noble = {
        "Das Nobelgartenfest erfüllt die Stadt mit Eifer und heiterem Wettstreit.",
        "Ich sehe junge Helden suchen und bin erfreut über so unbeschwerten Ehrgeiz.",
        "Eifer und bunte Eier allenthalben. Ein Fest, das an neue Anfänge erinnert.",
    },
    mysterious = {
        "Versteckt ist viel an diesen Tagen. Nicht alles davon sind Eier.",
        "Wer die Eier verbirgt, sieht gewiss zu. Ich bin auf der Hut.",
        "Die Suchenden blicken nur nach unten. So entgeht ihnen, wer über ihnen lächelt.",
    },
    jovial = {
        "Alle kriechen auf der Suche herum! Ich bin entzückt von so viel verlorener Würde.",
        "Nobelgartenfest! Die Blicke huschen, die Ellbogen fliegen. Herrlich.",
        "Irgendwo jubelt wer über ein Ei. Ein Jubel, als wäre ein Drache besiegt.",
    },
},
lunaire = {
    rustre = {
        "Mondfest. Raketen, Festmahl, ehrwürdige Alte. Da halt selbst ich mal den Mund.",
        "Alles redet von den Ahnen. Ich denk an meine und bin leiser als sonst.",
        "Laut ist es, voll ist es. Aber den Alten die Ehre, das passt mir.",
    },
    noble = {
        "Das Mondfest ehrt die Ältesten. Ich bin erfüllt von Ehrfurcht vor ihrer Weisheit.",
        "Man teilt das Mahl und gedenkt der Ahnen. So bleibt ein Volk sich selbst treu.",
        "Lichter steigen zu Ehren des alten Sieges. Die Freude ringsum ist aufrichtig.",
    },
    mysterious = {
        "Beim Mondfest sprechen die Leute von den Ahnen, als säßen diese am Nebentisch.",
        "Die Ältesten lächeln wissend. Ich bin geneigt zu glauben, dass sie alles sehen.",
        "Ein uraltes Unheil, ein alter Sieg. Ob es wirklich für immer besiegt ist?",
    },
    jovial = {
        "Mondfest! Festmahl und Krachbumm, so eine Ahnenverehrung lasse ich mir gefallen.",
        "Die Alten sitzen würdevoll da, die Jungen zappeln. Ich bin irgendwo dazwischen.",
        "Überall volle Tafeln und frohe Gesichter. Die Ahnen hätten ihren Spaß.",
    },
},
moissons = {
    rustre = {
        "Erntedank. Es wird gegessen und erinnert. Mir gehen ein paar Namen durch den Kopf.",
        "Die Tafeln für die Gefallenen. Da bin ich stiller, und das ist auch gut so.",
        "Alle reden von denen, die fehlen. Ich nicht viel. Ich denk mir meins.",
    },
    noble = {
        "Das Erntedankfest gehört jenen, die ihr Leben für andere gaben. Ich bin ihnen verbunden.",
        "Ringsum gedenkt man der gefallenen Helden. Ihre Taten leben in diesen Stunden fort.",
        "Die Fülle der Tafel und die leeren Plätze. Beides rührt mich tief.",
    },
    mysterious = {
        "Beim Erntedank ist es, als stünden manche Stühle nur scheinbar leer.",
        "Man nennt die Namen der Gefallenen. Ich lausche auf jene, die niemand mehr nennt.",
        "Zwischen Lachen und Schweigen wandern die Gedanken dorthin, wo keiner nachfragt.",
    },
    jovial = {
        "Erntedank! Gute Geschichten über alte Helden, und jede wird beim Erzählen größer.",
        "Volle Tafeln, liebe Erinnerungen. Ich bin wehmütig und vergnügt zugleich.",
        "Man lacht über die Streiche derer, die fehlen. So bleiben sie mit am Tisch.",
    },
},
sombrelune = {
    rustre = {
        "Der Jahrmarkt ist da. Alle reden von Buden und Preisen. Geldfresserei.",
        "Silas Dunkelmond und seine Truppe. Seltsames Pack. Passt mir irgendwie.",
        "Jahrmarktsfieber in jeder Ecke. Bin misstrauisch, aber neugierig.",
    },
    noble = {
        "Der Dunkelmond-Jahrmarkt ist eingekehrt. Die Vorfreude in den Gesprächen steckt an.",
        "Man erzählt von Wundern aus fernen Ländern. Ich bin begierig, ihnen zu lauschen.",
        "Spiel und Schaulust vereinen Leute, die sonst wenig teilen. Das stimmt mich heiter.",
    },
    mysterious = {
        "Man flüstert von Sayge und seinen Weissagungen. Ich bin unschlüssig, ob ich es wissen will.",
        "Der Jahrmarkt ist wieder da. Niemand hat die Wagen kommen hören.",
        "Silas Dunkelmond sammelt Kuriositäten. Ob er auch Geschichten sammelt?",
    },
    jovial = {
        "Jahrmarkt! Alle prahlen mit ihrem Wurfarm, und ich bin [der größte Prahler|die größte Prahlerin].",
        "Sayge weiß angeblich alles. Hoffentlich nicht, wie viel Geld ich noch habe.",
        "Spiele, Wunder, Gedränge. Mir kribbeln die Finger schon vom Hinhören.",
    },
},
} })
