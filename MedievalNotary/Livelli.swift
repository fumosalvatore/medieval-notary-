let livelli = [
    Livello(id: 1, titolo: "La Donazione di Costantino", luogo: "Roma, metà del Quattrocento",
            introduzione: "Sei un notaio. Ti consegnano un fascicolo: un imperatore avrebbe donato Roma e l'Occidente al papa.",
            documenti: donazione),
    Livello(id: 2, titolo: "La papessa Giovanna", luogo: "Siena, Quattrocento",
            introduzione: "Nel duomo, tra i busti dei papi, ce n'è uno di donna. Ti chiedono di mettere per iscritto se la papessa Giovanna è esistita.",
            documenti: papessa),
    Livello(id: 3, titolo: "Le paure dell'anno Mille", luogo: "Borgogna, metà dell'XI secolo",
            introduzione: "L'anno Mille è passato e il mondo c'è ancora. Un abate vuole sapere se davvero tutti aspettavano la fine.",
            documenti: annoMille),
    Livello(id: 4, titolo: "I Vespri siciliani", luogo: "Palermo, metà del Trecento",
            introduzione: "Nel 1282 la Sicilia cacciò i Francesi di Carlo d'Angiò. Rabbia di popolo o congiura? Ognuno ha la sua versione.",
            documenti: vespri),
    Livello(id: 5, titolo: "Lo schiaffo di Anagni", luogo: "Anagni, metà del Trecento",
            introduzione: "Nel 1303 papa Bonifacio VIII fu assalito nel suo palazzo. Tutti parlano di uno schiaffo. Ma chi lo ha visto?",
            documenti: anagni),
]

private let schedaModerna = "*Scheda moderna, fuori dal tempo del racconto.*"

// MARK: 2. La papessa Giovanna

private let papessa = [
    Documento(id: "A", titolo: "Martino di Opava, Cronaca", paragrafi: [
        "Martino, cappellano dei papi, morì nel 1278. Il racconto compare nella terza redazione della sua cronaca.",
        "**L'epoca.** Dopo Leone IV, morto nell'855, sarebbe stato papa Giovanni Anglico, nato a Magonza, per due anni, sette mesi e quattro giorni.",
        "**Il segreto.** Era una donna, molto istruita. Avrebbe partorito durante una processione, tra il Colosseo e San Clemente, e lì sarebbe morta.",
    ], fonte: "Riassunto da [Catholic Encyclopedia, «Popess Joan»](https://www.newadvent.org/cathen/08407a.htm) e [Wikipedia, «Pope Joan»](https://en.wikipedia.org/wiki/Pope_Joan). La cronaca non è stata letta direttamente.",
    portatore: Visitatore(figura: .mercante, nome: "Flavio da Palermo", battuta: "Lo scrive Martino, che viveva alla corte dei papi. C'era!", richiesta: Richiesta(
        affermazione: "Martino di Opava fu testimone dei fatti che racconta.",
        giusto: .timbro(.respinto),
        indizio: "Confronta l'anno in cui morì Leone IV con quello in cui morì Martino.",
        spiegazione: "Tra i fatti raccontati, a metà del IX secolo, e Martino, morto nel 1278, passano circa quattro secoli."))),
    Documento(id: "B", titolo: "Jean de Mailly, Cronaca di Metz", paragrafi: [
        "È la più antica menzione conosciuta della papessa: metà del Duecento, poco prima di Martino.",
        "**Il fatto.** Una donna travestita da uomo diventa notaio, cardinale e infine papa. Non ha nome.",
        "**L'epoca.** La storia è collocata intorno al 1099.",
        "**La fine.** Partorisce mentre sale a cavallo, viene trascinata e lapidata dalla folla.",
    ], fonte: "Riassunto da [Catholic Encyclopedia](https://www.newadvent.org/cathen/08407a.htm) e [Wikipedia](https://en.wikipedia.org/wiki/Pope_Joan). La cronaca non è stata letta direttamente.",
    portatore: Visitatore(figura: .monaco, nome: "Un domenicano", battuta: "Anche un mio confratello ne parla, ma i conti non tornano.", richiesta: Richiesta(
        affermazione: "Martino e Jean de Mailly fanno vivere la papessa in secoli diversi.",
        giusto: .passi([Passo(documento: "A", paragrafo: 1), Passo(documento: "B", paragrafo: 2)]),
        indizio: "Non conta quando fu scritta la cronaca, ma quando sarebbe vissuta la papessa: cerca le due date, 855 e 1099.",
        spiegazione: "Martino la colloca dopo l'855, Jean de Mailly intorno al 1099: oltre due secoli di differenza."))),
    Documento(id: "C", titolo: "L'iscrizione della papessa",
              manoscritto: Manoscritto(righe: ["Petre, pater patrum,", "#", "prodito partum"],
                                       parola: "papisse", nascoste: [1, 3, 4, 6], intruse: "our"), paragrafi: [
        "**Traduzione.** \"O Pietro, padre dei padri, rivela il parto della [...]\".",
        "**Il gioco.** Tutte le parole cominciano con la stessa lettera.",
        "**La storia.** Secondo Jean de Mailly queste parole si leggevano nel luogo in cui la donna fu sepolta.",
    ], fonte: "Testo riportato da [Wikipedia, «Pope Joan»](https://en.wikipedia.org/wiki/Pope_Joan), con la grafia *papisse*, e da [Catholic Encyclopedia](https://www.newadvent.org/cathen/08407a.htm), con *papissae*.",
    portatore: Visitatore(figura: .chierico, nome: "Un copista", battuta: "Mi è caduto il vino sul foglio. Che parola c'era, qui sotto?", richiesta: Richiesta(
        affermazione: "La parola coperta dell'iscrizione è papisse.",
        giusto: .parola("papisse"),
        indizio: "Il parto di chi? È la protagonista di questo livello, in latino. Finisce in -sse.",
        spiegazione: "Papisse, «della papessa». Il testo ci arriva dalla cronaca: che l'iscrizione sia esistita davvero non è provato."))),
    Documento(id: "D", titolo: "Date dei papi, anno 855", paragrafi: [
        schedaModerna,
        "**17 luglio:** muore Leone IV. Subito dopo viene eletto Benedetto III.",
        "**28 settembre:** muore l'imperatore Lotario. Esistono monete che portano insieme Benedetto III e Lotario.",
        "**29 settembre:** Benedetto III è consacrato, dopo il tentativo di un antipapa.",
        "**7 ottobre:** Benedetto III firma un documento per l'abbazia di Corvey.",
    ], fonte: "[Catholic Encyclopedia, «Popess Joan»](https://www.newadvent.org/cathen/08407a.htm). Da confrontare con un repertorio recente.",
    portatore: Visitatore(figura: .studiosa, nome: "Una studiosa", battuta: "Porto un calendario e una moneta. Contate i giorni, notaio.", richiesta: Richiesta(
        affermazione: "Tra Leone IV e Benedetto III non c'è posto per i due anni di regno narrati da Martino.",
        giusto: .timbro(.registrato),
        indizio: "Quanto tempo passa tra la morte di Leone IV e i primi atti di Benedetto III?",
        spiegazione: "Passano poche settimane. La moneta con Lotario, morto il 28 settembre 855, mostra che Benedetto era già riconosciuto papa."))),
    Documento(id: "E", titolo: "Da dove nasce la leggenda", paragrafi: [
        schedaModerna,
        "Le ipotesi sono molte, e nessuna è dimostrata:",
        "una satira contro papa Giovanni XI, secondo David Blondel, lo storico protestante che nel 1647 smontò la storia;",
        "un'eco di papa Giovanni XII e della sua amante Giovanna, secondo Panvinio;",
        "un racconto arrivato da Costantinopoli, secondo Bellarmino.",
    ], fonte: "[Catholic Encyclopedia, «Popess Joan»](https://www.newadvent.org/cathen/08407a.htm) e [Wikipedia](https://en.wikipedia.org/wiki/Pope_Joan).",
    portatore: Visitatore(figura: .umanista, nome: "Un poeta", battuta: "Una satira contro Giovanni XI! Scrivetelo, suona benissimo.", richiesta: Richiesta(
        affermazione: "La leggenda nacque come satira contro papa Giovanni XI.",
        giusto: .timbro(.nonProvato),
        indizio: "Quante spiegazioni diverse elenca il documento E? Una ha più prove delle altre?",
        spiegazione: "È una delle ipotesi proposte. Sappiamo che la papessa è una leggenda, non come sia nata."))),
]

// MARK: 3. Le paure dell'anno Mille

private let annoMille = [
    Documento(id: "A", titolo: "Abbone di Fleury, Apologetico", paragrafi: [
        "Lettera ai re di Francia, scritta intorno al 994-996.",
        "**Il ricordo.** Da giovane, in una chiesa di Parigi, Abbone sentì predicare al popolo che, compiuti i mille anni, sarebbe venuto l'Anticristo e poco dopo il Giudizio.",
        "**La risposta.** Abbone si oppose con tutte le forze, citando i Vangeli, l'Apocalisse e Daniele.",
    ], fonte: "Riassunto dal passo tradotto in [R. Landes, «The Fear of an Apocalyptic Year 1000», Speculum, 2000](https://www.bu.edu/history/files/2011/10/11.Fear-of-an-Apocalyptic-Year-1000-Speculum.pdf).",
    portatore: Visitatore(figura: .chierico, nome: "Uno scavoninano", battuta: "L'abate Abbone dice di averlo sentito con le sue orecchie.", richiesta: Richiesta(
        affermazione: "Prima del Mille ci fu chi predicò la fine del mondo allo scadere dei mille anni.",
        giusto: .timbro(.registrato),
        indizio: "Che cosa sentì Abbone a Parigi, da giovane?",
        spiegazione: "Abbone lo sentì di persona e lo scrisse prima del Mille. Attenzione: prova che ci fu un predicatore, non che tutti gli credessero."))),
    Documento(id: "B", titolo: "Rodolfo il Glabro, Storie: i prodigi", paragrafi: [
        "Rodolfo, monaco in Borgogna, cominciò le *Storie* intorno al 1026 e vi lavorò per anni. Morì nel 1047.",
        "**I segni.** Racconta che verso l'anno Mille le sventure furono più frequenti: il Vesuvio in eruzione, incendi in Italia e in Gallia, il fuoco a San Pietro.",
    ], fonte: "Riassunto dalla traduzione di Coulton: [Fordham Sourcebook](https://sourcebooks.web.fordham.edu/source/glaber-1000.asp). Date: [Wikipedia, «Rodulfus Glaber»](https://en.wikipedia.org/wiki/Rodulfus_Glaber).",
    portatore: Visitatore(figura: .monaco, nome: "Un monaco", battuta: "Rodolfo tremava aspettando il Mille! O scriveva dopo?", richiesta: Richiesta(
        affermazione: "I fatti intorno al Mille.",
        giusto: .ordine(["Abbone ascolta la predica", "Abbone scrive ai re", "Arriva l'anno Mille", "Rodolfo inizia le Storie"]),
        indizio: "Quando sentì la predica, Abbone era giovane. Rodolfo cominciò a scrivere intorno al 1026.",
        spiegazione: "Abbone è un testimone di prima del Mille. Rodolfo racconta quei segni a cose fatte, più di vent'anni dopo."))),
    Documento(id: "C", titolo: "Rodolfo il Glabro, Storie: dopo", paragrafi: [
        "**Dopo il Mille.** Due o tre anni dopo il millesimo, quasi in tutto il mondo, e soprattutto in Italia e in Gallia, si ricostruirono le chiese.",
        "**Il motivo.** Molte erano ancora belle e non ne avevano bisogno, ma ogni popolo gareggiava per avere le più decorose.",
        "**L'immagine.** Era come se il mondo, scossa via la vecchiaia, si rivestisse di un bianco manto di chiese.",
        "**Nuove attese.** Passato il millesimo anno dalla nascita di Cristo, uomini attenti predissero altri prodigi per il millesimo dalla Passione, verso il 1033.",
    ], fonte: "Riassunto dalla traduzione di Coulton: [Fordham Sourcebook](https://sourcebooks.web.fordham.edu/source/glaber-1000.asp).",
    portatore: Visitatore(figura: .mercante, nome: "Un capomastro", battuta: "Quanto lavoro! Le chiese cadevano tutte a pezzi, poverette.", richiesta: Richiesta(
        affermazione: "Secondo Rodolfo le chiese furono rifatte perché erano ormai in rovina.",
        giusto: .timbro(.respinto),
        indizio: "Rileggi il motivo: in che stato erano molte di quelle chiese?",
        spiegazione: "Rodolfo dice il contrario: molte erano ancora belle. A muovere i popoli fu la gara per avere chiese più decorose."))),
    Documento(id: "D", titolo: "Gli storici e il Mille", paragrafi: [
        schedaModerna,
        "**Ottocento.** Jules Michelet dipinge folle terrorizzate in attesa della fine.",
        "**Inizio Novecento.** Altri storici ribattono: molti documenti citati parlano di altre date o sono più tardi.",
        "**Anno 2000.** Richard Landes riapre il caso: qualche attesa ci fu, e chi scriveva poteva tacerla. Altri storici non sono d'accordo.",
    ], fonte: "[R. Landes, Speculum, 2000](https://www.bu.edu/history/files/2011/10/11.Fear-of-an-Apocalyptic-Year-1000-Speculum.pdf), che è parte in causa nel dibattito.",
    portatore: Visitatore(figura: .studioso, nome: "Un romanziere", battuta: "Folle in ginocchio, campi abbandonati... che scena!", richiesta: Richiesta(
        affermazione: "Nell'anno Mille tutta l'Europa fu presa dal terrore della fine.",
        giusto: .timbro(.nonProvato),
        indizio: "Un predicatore e qualche monaco bastano per parlare di tutta l'Europa? E gli storici sono d'accordo?",
        spiegazione: "Le fonti mostrano timori e predicatori, non un terrore generale. Quanto fossero diffusi è ancora discusso."))),
]

// MARK: 4. I Vespri siciliani

private let vespri = [
    Documento(id: "A", titolo: "Saba Malaspina e Neocastro", paragrafi: [
        "Sono due cronisti contemporanei. Saba Malaspina scrive intorno al 1285, tre anni dopo i fatti. Bartolomeo di Neocastro è l'autore di una *Historia Sicula*.",
        "**La causa.** Entrambi parlano soltanto di uno scoppio di furia popolare, dopo le offese e i soprusi dei baroni francesi e degli ufficiali di Carlo d'Angiò.",
    ], fonte: "Riassunto da [Catholic Encyclopedia, «Sicilian Vespers»](https://www.newadvent.org/cathen/15384a.htm). Le due cronache non sono state lette direttamente.",
    portatore: Visitatore(figura: .dama, nome: "Una palermitana", battuta: "Mia nonna c'era. Nessun complotto: non ne potevamo più.", richiesta: Richiesta(
        affermazione: "I due cronisti contemporanei spiegano la rivolta con la rabbia per i soprusi.",
        giusto: .timbro(.registrato),
        indizio: "Di che cosa parlano Saba Malaspina e Bartolomeo di Neocastro?",
        spiegazione: "Entrambi raccontano una furia popolare. È ciò che dicono le fonti più vicine, anche se potevano non sapere tutto."))),
    Documento(id: "B", titolo: "Giovanni Villani, Cronica", paragrafi: [
        "Villani è un mercante di Firenze, morto nel 1348.",
        "**La causa.** Racconta una congiura tra l'imperatore bizantino Michele Paleologo, Pietro d'Aragona e i baroni siciliani.",
        "**L'uomo chiave.** A tessere la trama sarebbe stato Giovanni da Procida.",
    ], fonte: "Riassunto da [Catholic Encyclopedia, «Sicilian Vespers»](https://www.newadvent.org/cathen/15384a.htm). La Cronica non è stata letta direttamente.",
    portatore: Visitatore(figura: .mercante, nome: "Un fiorentino", battuta: "Il nostro Villani racconta tutto come se fosse stato lì.", richiesta: Richiesta(
        affermazione: "La rivolta e chi la racconta.",
        giusto: .ordine(["Rivolta contro i Francesi", "Saba scrive la sua storia", "Muore Giovanni Villani"]),
        indizio: "La rivolta è del 1282. Cerca in A quando scrive Saba e in B quando muore Villani.",
        spiegazione: "1282, 1285 circa, 1348. Saba è vicino ai fatti; Villani è della generazione dopo, e la sua congiura va letta con più cautela."))),
    Documento(id: "C", titolo: "Il giorno della rivolta", paragrafi: [
        schedaModerna,
        "Nel 1282 la Pasqua cadde il 29 marzo.",
        "**Lunedì 30 marzo:** così scrive Villani, seguito da molti storici.",
        "**Martedì 31 marzo:** così altre fonti antiche, come Niccolò Speciale e gli annali genovesi, e altri storici.",
    ], fonte: "Note a M. Amari, [La guerra del Vespro siciliano](https://it.wikisource.org/wiki/Pagina:La_guerra_del_vespro_siciliano.djvu/131), [Catholic Encyclopedia](https://www.newadvent.org/cathen/15384a.htm) e [Wikipedia](https://en.wikipedia.org/wiki/Sicilian_Vespers).",
    portatore: Visitatore(figura: .studiosa, nome: "Una studiosa", battuta: "Per la lapide mi serve il giorno, ma le fonti litigano.", richiesta: Richiesta(
        affermazione: "Le fonti non concordano sul giorno in cui scoppiò la rivolta.",
        giusto: .passi([Passo(documento: "C", paragrafo: 2), Passo(documento: "C", paragrafo: 3)]),
        indizio: "I due passi sono nello stesso documento. Il giorno di Pasqua non è in discussione.",
        spiegazione: "Le fonti si dividono tra lunedì 30 e martedì 31 marzo. Possiamo scrivere «subito dopo Pasqua», non un giorno sicuro."))),
    Documento(id: "D", titolo: "Il nome e le campane", paragrafi: [
        schedaModerna,
        "L'espressione «Vespri siciliani» e la leggenda delle campane che chiamano alle armi sembrano nascere solo alla fine del Quattrocento.",
        "**L'occasione.** Era il tempo della discesa in Italia di un altro re francese, Carlo VIII, nel 1494.",
    ], fonte: "[Catholic Encyclopedia, «Sicilian Vespers»](https://www.newadvent.org/cathen/15384a.htm).",
    portatore: Visitatore(figura: .chierico, nome: "Un sagrestano", battuta: "I Vespri! Li chiamarono così la sera stessa, al suono delle campane.", richiesta: Richiesta(
        affermazione: "Già nel 1282 la rivolta era chiamata «Vespri siciliani».",
        giusto: .timbro(.respinto),
        indizio: "In quale secolo compare il nome, secondo il documento D?",
        spiegazione: "Per quanto risulta, il nome si diffonde circa due secoli dopo. Usarlo per il 1282 è comodo, ma è un'etichetta più tarda."))),
    Documento(id: "E", titolo: "Trattative e sbarchi", paragrafi: [
        schedaModerna,
        "**Prima della rivolta.** Le trattative tra Michele Paleologo e Pietro d'Aragona ci furono davvero. Giovanni da Procida vi ebbe una parte che è impossibile definire con precisione.",
        "**Dopo la rivolta.** I Siciliani si misero prima sotto la protezione della Chiesa. Pietro sbarcò a Trapani solo il 30 agosto.",
    ], fonte: "[Catholic Encyclopedia](https://www.newadvent.org/cathen/15384a.htm) e [Wikipedia, «Sicilian Vespers»](https://en.wikipedia.org/wiki/Sicilian_Vespers).",
    portatore: Visitatore(figura: .soldato, nome: "Un aragonese", battuta: "Procida accese la miccia e il mio re fece il resto!", richiesta: Richiesta(
        affermazione: "Fu Giovanni da Procida a far scoppiare la rivolta di Palermo.",
        giusto: .timbro(.nonProvato),
        indizio: "Trattare con due re vuol dire aver acceso la rivolta? Che cosa dice E della sua parte?",
        spiegazione: "Le trattative sono reali, ma nessuna prova le lega allo scoppio di Palermo. Il suo ruolo resta indefinito."))),
]

// MARK: 5. Lo schiaffo di Anagni

private let anagni = [
    Documento(id: "A", titolo: "Lettera di William di Hundleby", paragrafi: [
        "Un inglese racconta l'assalto del 7 settembre 1303, vigilia della Natività di Maria.",
        "**L'assalto.** I soldati di Sciarra Colonna sfondano porte e finestre. Molti insultano e minacciano il papa.",
        "**La risposta.** Gli chiedono di rinunciare al papato. Rifiuta: meglio perdere la testa. *«E le col, e le cape!»*, ecco il collo, ecco la testa.",
        "**Sciarra.** Era pronto a ucciderlo, ma gli altri lo trattennero, e il papa non subì danni nel corpo.",
    ], fonte: "Riassunto dalla traduzione di H. G. J. Beck, 1947: [Fordham Sourcebook](https://sourcebooks.web.fordham.edu/source/1303anagni.asp).",
    portatore: Visitatore(figura: .chierico, nome: "Un inglese", battuta: "Povero papa, minacciato così! Avrà ceduto di sicuro.", richiesta: Richiesta(
        affermazione: "Sotto minaccia, Bonifacio accettò di rinunciare al papato.",
        giusto: .timbro(.respinto),
        indizio: "Che cosa rispose il papa a chi gli chiedeva di rinunciare?",
        spiegazione: "Hundleby racconta un rifiuto netto: finché fosse vissuto, non avrebbe lasciato il papato."))),
    Documento(id: "B", titolo: "Racconto anonimo dell'attentato",
              manoscritto: Manoscritto(righe: ["portans # et", "arma domini Philippi,", "regis Francorum"],
                                       parola: "vexillum", nascoste: [1, 2, 4, 6], intruse: "anr"), paragrafi: [
        "**Traduzione.** \"portando il vessillo e le armi del signore Filippo, re dei Francesi\".",
        "**L'ingresso.** Così Guglielmo di Nogaret entra in Anagni prima dell'alba, con Sciarra Colonna, seicento cavalieri e molti fanti.",
        "**La prigionia.** Il papa *«non fuit ligatus nec in ferris positus»* (\"non fu legato né messo in ferri\"). Nogaret lo custodiva nella sua camera.",
    ], fonte: "Testo latino edito da G. Digard, 1888: [California State University](https://www.csun.edu/~hcfll004/1303_Attack_Anagni.html).",
    portatore: Visitatore(figura: .soldato, nome: "Un armigero", battuta: "Ero di guardia, ho visto che cosa portavano. Il foglio però è macchiato.", richiesta: Richiesta(
        affermazione: "Nogaret entrò in Anagni portando il vexillum del re di Francia.",
        giusto: .parola("vexillum"),
        indizio: "La traduzione ti aiuta: in latino «vessillo» si scrive con la x e finisce in -um.",
        spiegazione: "Nogaret portava il vessillo e le armi di Filippo IV. Che cosa gli avesse ordinato il re è un'altra domanda."))),
    Documento(id: "C", titolo: "Giovanni Villani, Cronica", paragrafi: [
        "Il cronista fiorentino, morto nel 1348, racconta l'arresto del papa.",
        "**Le parole.** Sciarra e gli altri lo derisero. Nogaret minacciò di portarlo legato a Lione, davanti a un concilio.",
        "**I gesti.** Nessuno osò toccarlo. Lo lasciarono con le sue vesti, sotto custodia, e saccheggiarono il tesoro.",
    ], fonte: "Riassunto dal passo citato in inglese da [Wikipedia, «Pope Boniface VIII»](https://en.wikipedia.org/wiki/Pope_Boniface_VIII).",
    portatore: Visitatore(figura: .mercante, nome: "Un cantastorie", battuta: "Sciarra, col guanto di ferro, ciaf! Dite di no? Provatelo.", richiesta: Richiesta(
        affermazione: "Due racconti negano che il papa sia stato colpito.",
        giusto: .passi([Passo(documento: "A", paragrafo: 3), Passo(documento: "C", paragrafo: 2)]),
        indizio: "Cerca in A e in C che cosa accadde al corpo del papa.",
        spiegazione: "Per Hundleby il papa non subì danni nel corpo, per Villani nessuno osò toccarlo. Lo schiaffo viene dalla leggenda."))),
    Documento(id: "D", titolo: "Dante, Purgatorio XX", paragrafi: [
        "Dante fu un avversario di Bonifacio VIII. Nel poema fa parlare Ugo Capeto, antenato dei re di Francia:",
        "*«veggio in Alagna intrar lo fiordaliso, / e nel vicario suo Cristo esser catto.»*",
        "Il fiordaliso è il giglio di Francia. *Catto* vuol dire catturato.",
        "**Poi.** Nei versi seguenti Cristo è deriso e ucciso un'altra volta. È un'immagine: Bonifacio, liberato, tornò a Roma e morì circa un mese dopo.",
    ], fonte: "Purgatorio XX, 86-90, controllato sulla traduzione di A. S. Kline: [Poetry in Translation](https://www.poetryintranslation.com/PITBR/Italian/DantPurg15to21.php).",
    portatore: Visitatore(figura: .umanista, nome: "Un poeta", battuta: "Dante non amava quel papa. Eppure, leggete questi versi.", richiesta: Richiesta(
        affermazione: "Dante, pur avversario del papa, vide ad Anagni un'offesa a Cristo.",
        giusto: .timbro(.registrato),
        indizio: "Chi viene catturato, nei versi, insieme al suo vicario?",
        spiegazione: "Nel vicario, cioè nel papa, Dante vede catturato Cristo stesso. Si può condannare un uomo e insieme l'offesa che subisce."))),
    Documento(id: "E", titolo: "La missione di Nogaret", paragrafi: [
        schedaModerna,
        "Nogaret era in Italia per conto di Filippo IV. L'esatto incarico è ignoto.",
        "**Prima ipotesi.** Doveva notificare al papa la convocazione di un concilio che lo avrebbe giudicato.",
        "**Seconda ipotesi.** Doveva arrestarlo e portarlo in Francia.",
        "Il papa stava per pubblicare la bolla contro il re. Dopo pochi giorni gli abitanti di Anagni lo liberarono.",
    ], fonte: "[Wikipedia, «Schiaffo di Anagni»](https://it.wikipedia.org/wiki/Schiaffo_di_Anagni). Da confrontare con A. Paravicini Bagliani, Bonifacio VIII, 2003, non consultato.",
    portatore: Visitatore(figura: .studiosa, nome: "Una studiosa", battuta: "L'ordine del re era chiaro: arrestare il papa. Scrivetelo.", richiesta: Richiesta(
        affermazione: "Filippo IV aveva ordinato a Nogaret di arrestare il papa.",
        giusto: .timbro(.nonProvato),
        indizio: "Che cosa sappiamo dell'incarico di Nogaret? Quante ipotesi ci sono?",
        spiegazione: "Nogaret agiva per il re e ne portava le insegne, ma l'incarico esatto è ignoto. L'arresto ordinato da Filippo è un'ipotesi."))),
]
