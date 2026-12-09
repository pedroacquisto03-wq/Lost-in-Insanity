// ---------- configurações globais ----------
global.lang = 0;       // 0 = Português, 1 = English, 2 = Español, 3 = Deutsch
global.volume = 1;     // 0 a 1
global.idiomas = ["Português", "English", "Español", "Deutsch"];

// ---------- textos: cada chave tem 4 traduções [pt, en, es, de] ----------
global.textos = {
	tv_publicidade: ["PUBLICIDADE", "ADVERTISEMENT", "PUBLICIDAD", "WERBUNG"],
	
    // menu
    jogar:   ["Jogar", "Play", "Jugar", "Spielen"],
    opcoes:  ["Opções", "Options", "Opciones", "Optionen"],
    sair:    ["Sair", "Quit", "Salir", "Beenden"],
    volume:  ["Volume", "Volume", "Volumen", "Lautstärke"],
    idioma:  ["Idioma", "Language", "Idioma", "Sprache"],
    voltar:  ["Voltar", "Back", "Volver", "Zurück"],

    // interface do jogo
    voce:        ["Você", "You", "Tú", "Du"],
    atacar:      ["Atacar", "Attack", "Atacar", "Angreifen"],
    defender:    ["Defender", "Defend", "Defender", "Verteidigen"],
    continuar:   ["(clique para continuar)", "(click to continue)", "(haz clic para continuar)", "(zum Fortfahren klicken)"],
    chance:      ["Chance de acerto: {0}%  (d10 >= {1})", "Hit chance: {0}%  (d10 >= {1})", "Probabilidad de acierto: {0}%  (d10 >= {1})", "Trefferchance: {0}%  (W10 >= {1})"],
    dica_inimigo:["(clique no inimigo para ver as informações dele)", "(click the enemy to see its info)", "(haz clic en el enemigo para ver su información)", "(klicke auf den Gegner, um Infos zu sehen)"],

    // mensagens da batalha
    sua_vez:  ["Sua vez! Escolha uma ação.", "Your turn! Choose an action.", "¡Tu turno! Elige una acción.", "Du bist dran! Wähle eine Aktion."],
    rolando:  ["Rolando o dado...", "Rolling the die...", "Lanzando el dado...", "Würfel rollt..."],
    turno_de: ["Turno de {0}...", "{0}'s turn...", "Turno de {0}...", "{0} ist dran..."],
    voce_tirou_acertou: ["Você tirou {0} - acertou! Dano: {1}", "You rolled {0} - hit! Damage: {1}", "Sacaste {0} - ¡acertaste! Daño: {1}", "Du hast {0} gewürfelt - Treffer! Schaden: {1}"],
    voce_tirou_critico: ["Você tirou {0} - CRÍTICO! Dano: {1}", "You rolled {0} - CRITICAL! Damage: {1}", "Sacaste {0} - ¡CRÍTICO! Daño: {1}", "Du hast {0} gewürfelt - KRITISCH! Schaden: {1}"],
    voce_errou:     ["Você tirou {0} - errou o ataque!", "You rolled {0} - you missed!", "Sacaste {0} - ¡fallaste el ataque!", "Du hast {0} gewürfelt - Angriff verfehlt!"],
    defesa_ok:      ["Você tirou {0} - defesa firme! O próximo dano cai pela metade.", "You rolled {0} - solid guard! The next hit is halved.", "Sacaste {0} - ¡defensa firme! El próximo daño se reduce a la mitad.", "Du hast {0} gewürfelt - feste Deckung! Der nächste Schaden wird halbiert."],
    defesa_falhou:  ["Você tirou {0} - a defesa falhou!", "You rolled {0} - the guard failed!", "Sacaste {0} - ¡la defensa falló!", "Du hast {0} gewürfelt - die Verteidigung ist gescheitert!"],
    inimigo_acertou:["{0} tirou {1} - acertou! Dano: {2}", "{0} rolled {1} - hit! Damage: {2}", "{0} sacó {1} - ¡acertó! Daño: {2}", "{0} würfelte {1} - Treffer! Schaden: {2}"],
    inimigo_errou:  ["{0} tirou {1} - errou!", "{0} rolled {1} - missed!", "{0} sacó {1} - ¡falló!", "{0} würfelte {1} - verfehlt!"],
    parry_prepara:  ["{0} prepara um golpe poderoso! Prepare-se...", "{0} is preparing a powerful strike! Get ready...", "¡{0} prepara un golpe poderoso! Prepárate...", "{0} bereitet einen mächtigen Schlag vor! Mach dich bereit..."],
    parry_agora:    ["AGORA! Aperte ESPAÇO ou o botão esquerdo!", "NOW! Press SPACE or the left mouse button!", "¡AHORA! ¡Pulsa ESPACIO o el botón izquierdo!", "JETZT! Drücke LEERTASTE oder die linke Maustaste!"],
    parry_ok:       ["PARRY perfeito! Você bloqueou o golpe de {0} sem tomar dano!", "Perfect PARRY! You blocked {0}'s strike without taking damage!", "¡PARRY perfecto! ¡Bloqueaste el golpe de {0} sin recibir daño!", "Perfekter PARRY! Du hast den Schlag von {0} ohne Schaden pariert!"],
    parry_cedo_dano:  ["Cedo demais! {0} acertou o golpe poderoso! Dano: {1}", "Too early! {0} landed the powerful strike! Damage: {1}", "¡Demasiado pronto! ¡{0} acertó el golpe poderoso! Daño: {1}", "Zu früh! {0} hat den mächtigen Schlag gelandet! Schaden: {1}"],
    parry_tarde_dano: ["Tarde demais! {0} acertou o golpe poderoso! Dano: {1}", "Too late! {0} landed the powerful strike! Damage: {1}", "¡Demasiado tarde! ¡{0} acertó el golpe poderoso! Daño: {1}", "Zu spät! {0} hat den mächtigen Schlag gelandet! Schaden: {1}"],
    venceu: ["Você venceu!", "You won!", "¡Ganaste!", "Du hast gewonnen!"],
    perdeu: ["Você perdeu...", "You lost...", "Perdiste...", "Du hast verloren..."],

    // painel de informações do inimigo
    hud_saude:     ["Saúde: {0} / {1}", "Health: {0} / {1}", "Salud: {0} / {1}", "Gesundheit: {0} / {1}"],
    hud_dano:      ["Dano que causa:", "Damage dealt:", "Daño que causa:", "Verursachter Schaden:"],
    hud_ataque:    ["Ataque: {0} a {1}  (acerta {2}%)", "Attack: {0} to {1}  (hits {2}%)", "Ataque: {0} a {1}  (acierta {2}%)", "Angriff: {0} bis {1}  (trifft zu {2}%)"],
    hud_especial:  ["Golpe especial: {0} a {1}  ({2}% dos turnos)", "Special strike: {0} to {1}  ({2}% of turns)", "Golpe especial: {0} a {1}  ({2}% de los turnos)", "Spezialschlag: {0} bis {1}  ({2}% der Züge)"],
    hud_fraquezas: ["Fraquezas:", "Weaknesses:", "Debilidades:", "Schwächen:"],
    hud_fechar:    ["(clique no inimigo ou ESC para fechar)", "(click the enemy or press ESC to close)", "(haz clic en el enemigo o pulsa ESC para cerrar)", "(klicke auf den Gegner oder drücke ESC zum Schließen)"],
    fraq_critico:  ["Golpes críticos (dado 10)", "Critical hits (roll of 10)", "Golpes críticos (dado 10)", "Kritische Treffer (Wurf 10)"],
    fraq_parry:    ["Parry perfeito", "Perfect parry", "Parry perfecto", "Perfekter Parry"],

        // diálogos do roteiro (as chaves seguem o número da linha do roteiro)
    // ---------- nomes ----------
    n_jornalista:   ["Jornalista", "Reporter", "Periodista", "Reporterin"],
    n_desconhecido: ["???", "???", "???", "???"],
    n_comissaria:   ["Com. de voo", "Flight attd.", "Azafata", "Flugbegleiterin"],
    n_guia:         ["Guia", "Guide", "Guía", "Guide"],
    n_infectado:    ["Infectado", "Infected", "Infectado", "Infizierter"],

    // ---------- escolhas e QTE ----------
    c_quem:      ["Quem é você?", "Who are you?", "¿Quién eres?", "Wer bist du?"],
    c_onde:      ["Onde eu estou?", "Where am I?", "¿Dónde estoy?", "Wo bin ich?"],
    c_aconteceu: ["O que aconteceu por aqui?", "What happened here?", "¿Qué pasó por aquí?", "Was ist hier passiert?"],
    qte_porta:   ["FECHE A PORTA! APERTE ESPAÇO OU CLIQUE RÁPIDO!",
                  "CLOSE THE DOOR! MASH SPACE OR CLICK FAST!",
                  "¡CIERRA LA PUERTA! ¡PULSA ESPACIO O HAZ CLIC RÁPIDO!",
                  "SCHLIESSE DIE TÜR! DRÜCKE SCHNELL LEERTASTE ODER KLICKE!"],

    // ---------- reportagem ----------
    h_j1: ["Kate Williams, de 27 anos, nascida no dia 23 de março de 1977, faleceu nesse último sábado. Ela era uma investigadora particular que havia sido contratada junto de seu parceiro, Cole Copperman, para investigar um caso de desaparecimento na área rural de Russboard.",
           "Kate Williams, 27, born on March 23, 1977, died this past Saturday. She was a private investigator who had been hired, along with her partner Cole Copperman, to look into a disappearance in the rural area of Russboard.",
           "Kate Williams, de 27 años, nacida el 23 de marzo de 1977, falleció este último sábado. Era una investigadora privada que había sido contratada, junto con su compañero Cole Copperman, para investigar un caso de desaparición en la zona rural de Russboard.",
           "Kate Williams, 27 Jahre alt, geboren am 23. März 1977, ist am vergangenen Samstag verstorben. Sie war eine Privatdetektivin, die zusammen mit ihrem Partner Cole Copperman beauftragt worden war, einen Vermisstenfall im ländlichen Gebiet von Russboard zu untersuchen."],

    h_j2: ["Havia diversos relatos e mitos ao redor do local do desaparecimento sobre cultos.",
           "There were several reports and myths surrounding the disappearance site about cults.",
           "Había diversos relatos y mitos en torno al lugar de la desaparición sobre cultos.",
           "Rund um den Ort des Verschwindens gab es zahlreiche Berichte und Mythen über Kulte."],

    h_j3: ["Cole foi dado como desaparecido até o final do dia seguinte, e foi encontrado após se dirigir à estação de polícia mais próxima, gravemente ferido, e dar seu depoimento sobre o que de fato aconteceu naquele dia.",
           "Cole was listed as missing until the end of the following day, and was found after making his way to the nearest police station, severely injured, where he gave his statement about what really happened that day.",
           "Cole fue dado por desaparecido hasta el final del día siguiente, y fue encontrado tras dirigirse a la comisaría más cercana, gravemente herido, para dar su declaración sobre lo que realmente ocurrió ese día.",
           "Cole galt bis zum Ende des folgenden Tages als vermisst und wurde gefunden, nachdem er sich schwer verletzt zur nächsten Polizeistation geschleppt und dort seine Aussage darüber gemacht hatte, was an jenem Tag wirklich geschehen war."],

    h_j4a: ["Kate foi encontrada perto da via principal por um morador local, com diversos hematomas, cortes pequenos e um corte profundo em sua barriga.",
            "Kate was found near the main road by a local resident, with numerous bruises, small cuts and a deep wound across her stomach.",
            "Kate fue encontrada cerca de la vía principal por un vecino de la zona, con numerosos hematomas, cortes pequeños y un corte profundo en el abdomen.",
            "Kate wurde von einem Anwohner in der Nähe der Hauptstraße gefunden, mit zahlreichen Prellungen, kleinen Schnittwunden und einer tiefen Wunde am Bauch."],

    h_j4b: ["Kate foi rapidamente socorrida, mas não conseguiu resistir aos ferimentos e veio a falecer na ambulância, durante o caminho para o hospital.",
            "Kate was quickly given aid, but she could not survive her injuries and died in the ambulance on the way to the hospital.",
            "Kate fue socorrida rápidamente, pero no logró resistir las heridas y falleció en la ambulancia, de camino al hospital.",
            "Kate wurde schnell versorgt, erlag aber ihren Verletzungen und starb im Krankenwagen auf dem Weg ins Krankenhaus."],

    // ---------- ligação ----------
    h_tel: ["*Ding, ding, ding, ding... beep*",
            "*Ring, ring, ring, ring... beep*",
            "*Ring, ring, ring, ring... bip*",
            "*Klingeling, klingeling... Piep*"],

    h_c1: ["Oi, Cole, desculpa ligar tão tarde... Eu sei que você deve estar dormindo ou algo assim a essa hora, mas não foi sua culpa pelo que aconteceu, ok?",
           "Hi, Cole, sorry for calling so late... I know you must be asleep or something at this hour, but what happened wasn't your fault, okay?",
           "Hola, Cole, perdona que llame tan tarde... Sé que a estas horas debes de estar durmiendo o algo así, pero lo que pasó no fue culpa tuya, ¿vale?",
           "Hallo, Cole, tut mir leid, dass ich so spät anrufe... Ich weiß, du schläfst um diese Zeit bestimmt schon, aber was passiert ist, war nicht deine Schuld, okay?"],

    h_c2: ["Eu... Eu sinto muito pelo que aconteceu com a Kate. Nós não esperávamos por isso, eu devia ter me precavido. Desejo melhoras pra você.",
           "I... I'm so sorry about what happened to Kate. We didn't expect it, I should have been more careful. I wish you a speedy recovery.",
           "Yo... Lamento mucho lo que le pasó a Kate. No lo esperábamos, debí haber tomado precauciones. Te deseo una pronta recuperación.",
           "Ich... Es tut mir so leid, was mit Kate passiert ist. Wir haben nicht damit gerechnet, ich hätte vorsichtiger sein müssen. Ich wünsche dir gute Besserung."],

    h_c3: ["Não é preciso vir pro trabalho por um tempo, eu entendo a sua situação. E, a propósito... dê um oi por mim para a Faith.",
           "You don't need to come to work for a while, I understand your situation. And, by the way... say hi to Faith for me.",
           "No hace falta que vengas a trabajar por un tiempo, entiendo tu situación. Y, por cierto... saluda a Faith de mi parte.",
           "Du musst eine Weile nicht zur Arbeit kommen, ich verstehe deine Lage. Und übrigens... grüß Faith von mir."],

    // ================= AVIÃO =================
    n_comissaria: [
        "Comissária de voo",
        "Flight attendant",
        "Azafata",
        "Flugbegleiterin"
    ],
    n_narrador: [
        "Narrador",
        "Narrator",
        "Narrador",
        "Erzähler"
    ],

    h_av1: [
        "Senhor? Senhor?",
        "Sir? Sir?",
        "¿Señor? ¿Señor?",
        "Mein Herr? Mein Herr?"
    ],
    h_av2: [
        "Ah, oi. Desculpa, estava distraído...",
        "Oh, hi. Sorry, I was distracted...",
        "Ah, hola. Perdona, estaba distraído...",
        "Ah, hallo. Entschuldigung, ich war abgelenkt..."
    ],
    h_av3: [
        "Por acaso gostaria de algum lanche ou algo para beber?",
        "Would you like a snack or something to drink?",
        "¿Le gustaría algún aperitivo o algo de beber?",
        "Möchten Sie vielleicht einen Snack oder etwas zu trinken?"
    ],
    h_av4: [
        "Agora não, obrigado. Por acaso vai demorar muito pra chegar no destino?",
        "Not right now, thanks. Is it going to be much longer until we arrive?",
        "Ahora no, gracias. ¿Falta mucho para llegar al destino?",
        "Jetzt nicht, danke. Dauert es noch lange, bis wir ankommen?"
    ],
    h_av5: [
        "Não muito. Estamos a 2 horas do aeroporto, quase chegando à costa.",
        "Not long. We're 2 hours from the airport, almost at the coast.",
        "No mucho. Estamos a 2 horas del aeropuerto, casi llegando a la costa.",
        "Nicht lange. Wir sind 2 Stunden vom Flughafen entfernt und erreichen bald die Küste."
    ],
    h_av6: [
        "Nesse momento, Cole percebe algo estranho no olho da comissária e ela começa a sangrar pelo nariz.",
        "At that moment, Cole notices something strange in the flight attendant's eye, and her nose begins to bleed.",
        "En ese momento, Cole nota algo extraño en el ojo de la azafata y ella empieza a sangrar por la nariz.",
        "In diesem Moment bemerkt Cole etwas Seltsames im Auge der Flugbegleiterin, und ihre Nase beginnt zu bluten."
    ],
    h_av7: [
        "Algum problema, senhor?",
        "Is something wrong, sir?",
        "¿Algún problema, señor?",
        "Gibt es ein Problem, mein Herr?"
    ],
    h_av8: [
        "Não, acho que só é muito sono, não há o que se preocupar.",
        "No, I think I'm just very sleepy. Nothing to worry about.",
        "No, creo que es solo mucho sueño, no hay de qué preocuparse.",
        "Nein, ich glaube, ich bin nur sehr müde. Kein Grund zur Sorge."
    ],
    h_av9: [
        "Ah, mil perdões, isso deve ter acontecido devido ao trabalho puxado. Me desculpe, senhor, irei me retirar por agora.",
        "Oh, I'm so sorry, that must be from the heavy workload. Forgive me, sir, I'll excuse myself for now.",
        "Ah, mil disculpas, debe ser por el trabajo pesado. Perdone, señor, me retiro por ahora.",
        "Oh, tausend Entschuldigungen, das kommt sicher von der anstrengenden Arbeit. Verzeihen Sie, mein Herr, ich ziehe mich jetzt zurück."
    ],
    h_av10: [
        "A comissária sai da cena ainda tossindo, devido ao 'cansaço'.",
        "The flight attendant leaves the scene still coughing, from her 'exhaustion'.",
        "La azafata sale de la escena aún tosiendo, por su 'cansancio'.",
        "Die Flugbegleiterin verlässt die Szene, noch immer hustend, wegen ihrer 'Erschöpfung'."
    ],
    h_av11: [
        "Ainda meio cansado, Cole decide se levantar e ir ao banheiro lavar o rosto para se manter acordado pelo resto da viagem, já que dormir o faz sonhar com aquele dia terrível.",
        "Still half-exhausted, Cole gets up and heads to the bathroom to wash his face and stay awake for the rest of the trip, since sleeping makes him dream of that terrible day.",
        "Aún medio cansado, Cole se levanta y va al baño a lavarse la cara para mantenerse despierto el resto del viaje, ya que dormir lo hace soñar con aquel día terrible.",
        "Noch halb erschöpft steht Cole auf und geht zur Toilette, um sich das Gesicht zu waschen und für den Rest der Reise wach zu bleiben, denn im Schlaf träumt er von jenem schrecklichen Tag."
    ],
    h_av12: [
        "Ao chegar na cabine do banheiro, Cole se depara com um rastro de sangue que leva até a cabine dos pilotos. A porta está entreaberta. Ao abri-la, ele vê um monstro devorando os pilotos e percebe, pelas roupas, que era a comissária de voo.",
        "Arriving at the bathroom, Cole finds a trail of blood leading to the cockpit. The door is ajar. Opening it, he sees a monster devouring the pilots and realizes, from the clothes, that it was the flight attendant.",
        "Al llegar al baño, Cole encuentra un rastro de sangre que lleva a la cabina de los pilotos. La puerta está entreabierta. Al abrirla, ve a un monstruo devorando a los pilotos y reconoce por la ropa que era la azafata.",
        "Auf der Toilette angekommen, findet Cole eine Blutspur, die zum Cockpit führt. Die Tür steht einen Spalt offen. Als er sie öffnet, sieht er ein Monster, das die Piloten verschlingt, und erkennt an der Kleidung, dass es die Flugbegleiterin war."
    ],
    h_av13: [
        "Que merda é essa...",
        "What the hell is this...",
        "Qué mierda es esto...",
        "Was zum Teufel ist das..."
    ],
    h_av14: [
        "Enquanto Cole permanece em choque, a comissária começa a gritar, e ele escuta um som grotesco de ossos se realocando e quebrando.",
        "While Cole stays frozen in shock, the flight attendant starts screaming, and he hears a grotesque sound of bones shifting and breaking.",
        "Mientras Cole permanece en shock, la azafata empieza a gritar y él oye un sonido grotesco de huesos reacomodándose y rompiéndose.",
        "Während Cole wie erstarrt dasteht, beginnt die Flugbegleiterin zu schreien, und er hört ein groteskes Geräusch von sich verschiebenden und brechenden Knochen."
    ],
    h_av15: [
        "NÃO OLHE PRA MIM!",
        "DON'T LOOK AT ME!",
        "¡NO ME MIRES!",
        "SIEH MICH NICHT AN!"
    ],
    h_av16: [
        "O rosto dela começa a derreter. O cabelo cai, deixando apenas alguns fios. Espinhos crescem por todo o corpo, os olhos saltam do crânio e ficam pendurados por pequenos fios de carne, a mandíbula se desloca e ela avança para cima de Cole.",
        "Her face starts to melt. Her hair falls out, leaving only a few strands. Spikes grow all over her body, her eyes pop out of her skull and hang by thin threads of flesh, her jaw dislocates, and she lunges at Cole.",
        "Su rostro empieza a derretirse. El pelo se le cae, dejando solo unos pocos mechones. Le crecen espinas por todo el cuerpo, los ojos se le salen del cráneo y quedan colgando de pequeños hilos de carne, la mandíbula se descoloca y se lanza sobre Cole.",
        "Ihr Gesicht beginnt zu schmelzen. Die Haare fallen aus, nur wenige Strähnen bleiben. Stacheln wachsen über ihren ganzen Körper, die Augen springen aus dem Schädel und hängen an dünnen Fleischfäden, der Kiefer renkt sich aus, und sie stürzt sich auf Cole."
    ],
    h_av17: [
        "ABRE ESSA PORTA!!",
        "OPEN THIS DOOR!!",
        "¡¡ABRE ESA PUERTA!!",
        "MACH DIESE TÜR AUF!!"
    ],
    h_av18: [
        "VOCÊ NÃO ENTENDE, ELES MERECIAM AQUILO!",
        "YOU DON'T UNDERSTAND, THEY DESERVED IT!",
        "¡NO LO ENTIENDES, SE LO MERECÍAN!",
        "DU VERSTEHST NICHT, SIE HABEN ES VERDIENT!"
    ],
    h_av19: [
        "A comissária quebra a porta enquanto ri de Cole.",
        "The flight attendant smashes the door down while laughing at Cole.",
        "La azafata rompe la puerta mientras se ríe de Cole.",
        "Die Flugbegleiterin schlägt die Tür ein und lacht Cole aus."
    ],
    h_av_socorro: [
        "SOCORRO! A COMISSÁRIA DE VOO TÁ-",
        "HELP! THE FLIGHT ATTENDANT'S-",
        "¡AUXILIO! ¡LA AZAFATA ES-",
        "HILFE! DIE FLUGBEGLEITERIN IST-"
    ],
	    h_av_qte: [
        "FECHE A PORTA! CLIQUE RÁPIDO!",
        "CLOSE THE DOOR! CLICK FAST!",
        "¡CIERRA LA PUERTA! ¡HAZ CLIC RÁPIDO!",
        "SCHLIESS DIE TÜR! KLICK SCHNELL!"
    ],

    h_queda1: ["Antes que Cole pudesse terminar sua fala, o monstro em que a comissária de voo se tornou destrói totalmente a cabine com seus espinhos, abrindo um buraco enorme no avião e fazendo-o perder o controle e despencar.",
               "Before Cole can finish, the monster the flight attendant has become completely destroys the cabin with its spikes, tearing a huge hole in the plane and sending it out of control and plunging.",
               "Antes de que Cole pueda terminar su frase, el monstruo en que se convirtió la azafata destruye por completo la cabina con sus espinas, abriendo un enorme agujero en el avión, que pierde el control y cae en picado.",
               "Bevor Cole seinen Satz beenden kann, zerstört das Monster, zu dem die Flugbegleiterin geworden ist, mit seinen Stacheln die gesamte Kabine, reißt ein riesiges Loch in das Flugzeug und lässt es außer Kontrolle abstürzen."],

    h_queda2: ["Cole consegue voltar ao seu banco, mas já era tarde demais: o avião despenca e se destrói.",
               "Cole manages to get back to his seat, but it's already too late: the plane plummets and breaks apart.",
               "Cole consigue volver a su asiento, pero ya es demasiado tarde: el avión cae en picado y se destruye.",
               "Cole schafft es zurück auf seinen Platz, doch es ist zu spät: Das Flugzeug stürzt ab und zerschellt."],

    h_queda3: ["*Som do avião caindo, junto com sirenes de alerta.*",
               "*The sound of the plane falling, along with warning sirens.*",
               "*Sonido del avión cayendo, junto con sirenas de alerta.*",
               "*Das Geräusch des abstürzenden Flugzeugs, dazu Warnsirenen.*"],

    // ---------- praia ----------
    h_praia1: ["Felizmente, Cole acorda numa praia, são e salvo: o avião se partiu no meio e a traseira caiu na água.",
               "Luckily, Cole wakes up on a beach, safe: the plane broke in half and the rear section fell into the water.",
               "Por suerte, Cole despierta en una playa, a salvo: el avión se partió por la mitad y la parte trasera cayó al agua.",
               "Zum Glück wacht Cole an einem Strand auf, in Sicherheit: Das Flugzeug ist in der Mitte auseinandergebrochen, und das Heck ist ins Wasser gestürzt."],

    h_praia2: ["Ele se levanta e alcança a praia apenas para vê-la completamente cheia de destroços e totalmente banhada por corpos.",
               "He gets up and reaches the beach only to see it completely strewn with debris and drenched in bodies.",
               "Se levanta y alcanza la playa solo para verla completamente llena de escombros y bañada por cuerpos.",
               "Er steht auf und erreicht den Strand, nur um ihn völlig mit Trümmern übersät und von Leichen überspült zu sehen."],

    h_praia3: ["*Cole faz um som de quase vomitar devido à visão.*",
               "*Cole makes a retching sound at the sight.*",
               "*Cole hace un sonido de casi vomitar a causa de la visión.*",
               "*Cole würgt beim Anblick fast.*"],

    h_praia4: ["Augh... Meu Deus do céu...", "Augh... Oh my God...", "Agh... Dios mío...", "Augh... Du lieber Himmel..."],

    h_ligacao: ["Ele sai da praia e recebe uma ligação da sua irmã. O celular está quebrado, então a voz dela sai falhada.",
                "He leaves the beach and receives a call from his sister. The phone is broken, so her voice comes through broken up.",
                "Sale de la playa y recibe una llamada de su hermana. El móvil está roto, así que su voz sale entrecortada.",
                "Er verlässt den Strand und bekommt einen Anruf von seiner Schwester. Das Handy ist kaputt, deshalb kommt ihre Stimme abgehackt an."],

    h_f1: ["C-o-l-e, cad-e você? Eu to com m-e-do. Mamã-e e pa-p-a-i saíram de casa e n-ã-o vo-lt-ar-am mais. T-em a-l-g-uma c-oisa la fora.",
           "C-o-l-e, wh-ere are y-ou? I'm sc-a-red. M-om and d-ad left the h-ouse and n-ever c-ame b-ack. Th-ere's s-ome-thing o-ut there.",
           "C-o-l-e, ¿d-ónde est-ás? T-engo m-i-edo. Ma-má y pa-pá sa-lieron de c-asa y n-o v-ol-vie-ron. H-ay a-lgo a-fue-ra.",
           "C-o-l-e, w-o bi-st du? Ich ha-be A-ngst. M-ama u-nd P-apa si-nd aus d-em H-aus g-egangen u-nd n-icht z-urück-gekommen. D-raußen i-st e-twas."],

    h_cole_f1: ["Faith? Faith, me escuta: tranca todas as portas e janelas e fecha as cortinas, entendeu?",
                "Faith? Faith, listen to me: lock all the doors and windows and close the curtains, understand?",
                "¿Faith? Faith, escúchame: cierra con llave todas las puertas y ventanas y corre las cortinas, ¿entendido?",
                "Faith? Faith, hör mir zu: Schließ alle Türen und Fenster ab und zieh die Vorhänge zu, verstanden?"],

    h_f2: ["Ta-bom.", "O-kay.", "V-ale.", "O-kay."],

    h_cole_f2: ["Eu vou chegar aí, vai ficar tudo bem, me escutou? Alô, Faith? Que merda... esse telefone pifou.",
                "I'm going to get there, everything will be fine, you hear me? Hello, Faith? Damn it... this phone is dead.",
                "Voy a llegar ahí, todo va a salir bien, ¿me oyes? ¿Aló, Faith? Mierda... este teléfono se estropeó.",
                "Ich komme zu dir, es wird alles gut, hörst du mich? Hallo, Faith? Verdammt... das Handy ist hinüber."],

    // ---------- a Guia ----------
    h_guia_ap: ["Logo após isso, uma figura humanoide com o rosto totalmente escuro e olhos brilhantes começa a rir da cara de Cole.",
                "Right after that, a humanoid figure with a completely dark face and glowing eyes starts laughing in Cole's face.",
                "Justo después, una figura humanoide con el rostro completamente oscuro y ojos brillantes empieza a reírse en la cara de Cole.",
                "Kurz darauf beginnt eine menschenähnliche Gestalt mit völlig dunklem Gesicht und leuchtenden Augen, Cole auszulachen."],

    h_g1: ["HÁ HÁ HÁ HÁ, esses telefones de hoje em dia não prestam. Por isso eu prefiro um Samsung.",
           "HA HA HA HA, phones these days are garbage. That's why I prefer a Samsung.",
           "JA JA JA JA, los teléfonos de hoy en día no sirven para nada. Por eso yo prefiero un Samsungs.",
           "HA HA HA HA, die Handys von heute taugen nichts. Deshalb bevorzuge ich ein Samsung."],

    h_g2: ["Eu jurava que você ia se partir em dois com aquela queda. É como dizem: vaso ruim não quebra, né?",
           "I swore you'd snap in two after that fall. Like they say: a bad penny always turns up, right?",
           "Juraba que te partirías en dos con esa caída. Como dicen: mala hierba nunca muere, ¿no?",
           "Ich hätte geschworen, dass du bei dem Sturz entzweibrichst. Wie man so sagt: Unkraut vergeht nicht, was?"],

    // --- Quem é você? ---
    h_q1: ["Quem é você? E que tipo de coisa é você?",
           "Who are you? And what kind of thing are you?",
           "¿Quién eres? ¿Y qué clase de cosa eres?",
           "Wer bist du? Und was für ein Ding bist du?"],

    h_q2: ["Quem sou eu? Eu sou apenas uma pobre garota nesse mundinho desolado, mas você pode me chamar de Guia. A Guia. Muito prazer.",
           "Who am I? I'm just a poor girl in this desolate little world, but you can call me Guide. The Guide. A pleasure.",
           "¿Quién soy? Solo soy una pobre chica en este mundillo desolado, pero puedes llamarme Guía. La Guía. Un placer.",
           "Wer ich bin? Ich bin nur ein armes Mädchen in dieser trostlosen kleinen Welt, aber du kannst mich Guide nennen. Die Guide. Sehr erfreut."],

    h_q3: ["E por acaso o senhor sortudo teria um nome? Ou você não tem nem pais?",
           "And would the lucky gentleman happen to have a name? Or don't you even have parents?",
           "¿Y por casualidad el señor afortunado tendría un nombre? ¿O ni siquiera tienes padres?",
           "Und hätte der glückliche Herr zufällig einen Namen? Oder hast du nicht mal Eltern?"],

    h_q4: ["Eu sou o Cole. Cole Copperman.", "I'm Cole. Cole Copperman.", "Soy Cole. Cole Copperman.", "Ich bin Cole. Cole Copperman."],

    h_q5: ["HÁ HÁ HÁ, muito prazer, CC!", "HA HA HA, a real pleasure, CC!", "JA JA JA, ¡un placer, CC!", "HA HA HA, sehr erfreut, CC!"],

    h_q6: ["(Odiei esse apelido.)", "(I hate that nickname.)", "(Odié ese apodo.)", "(Ich hasse diesen Spitznamen.)"],

    // --- Onde eu estou? ---
    h_o1: ["Se aquela... COISA não tivesse despedaçado o avião, eu já estaria em casa com a minha família. Onde eu tô?",
           "If that... THING hadn't torn the plane apart, I'd already be home with my family. Where am I?",
           "Si esa... COSA no hubiera despedazado el avión, ya estaría en casa con mi familia. ¿Dónde estoy?",
           "Wenn dieses... DING das Flugzeug nicht zerfetzt hätte, wäre ich längst bei meiner Familie zu Hause. Wo bin ich?"],

    h_o2: ["'Coisa'? Mas é claro que você não saberia. Despencar de um avião deixa qualquer um desnorteado.",
           "'Thing'? Well, of course you wouldn't know. Falling out of a plane leaves anyone disoriented.",
           "¿'Cosa'? Pero claro que no lo sabrías. Caer de un avión desorienta a cualquiera.",
           "'Ding'? Natürlich weißt du das nicht. Aus einem Flugzeug zu stürzen macht jeden orientierungslos."],

    h_o3: ["Aquele bicho esquisito que você viu provavelmente ainda está vagando por aí, procurando outra pessoa pra virar espeto.",
           "That weird creature you saw is probably still wandering around, looking for someone else to skewer.",
           "Ese bicho raro que viste probablemente todavía ande por ahí, buscando a otra persona para ensartar.",
           "Dieses seltsame Biest, das du gesehen hast, streift wahrscheinlich noch immer umher und sucht jemand anderen zum Aufspießen."],

    h_silencio: ["...", "...", "...", "..."],

    h_o5: ["Essas criaturas são pessoas que se transformaram devido a uma infecção. Pessoas diferentes, então suas formas monstruosas também são.",
           "Those creatures are people who transformed because of an infection. Different people, so their monstrous forms are different too.",
           "Esas criaturas son personas que se transformaron a causa de una infección. Personas distintas, así que sus formas monstruosas también lo son.",
           "Diese Kreaturen sind Menschen, die sich durch eine Infektion verwandelt haben. Verschiedene Menschen, also sind auch ihre monströsen Formen verschieden."],

    h_o6: ["Me pergunto que tipo de bicho você viraria... Uma laranja mutante com boca de chaminé.",
           "I wonder what kind of creature you'd turn into... A mutant orange with a chimney for a mouth.",
           "Me pregunto en qué clase de bicho te convertirías... En una naranja mutante con boca de chimenea.",
           "Ich frage mich, was für ein Biest du werden würdest... Eine mutierte Orange mit einem Schornstein als Mund."],

    h_o7: ["(Meu cheiro de cigarro estava tão forte assim?)",
           "(Was my cigarette smell really that strong?)",
           "(¿Mi olor a cigarrillo era tan fuerte?)",
           "(Roch ich wirklich so stark nach Zigaretten?)"],

    h_o8: ["Você está na costa da cidade de Spillsburg. Da próxima vez, peça pra estacionar no aeroporto.",
           "You're on the coast of the city of Spillsburg. Next time, ask them to park at the airport.",
           "Estás en la costa de la ciudad de Spillsburg. La próxima vez, pide que aparquen en el aeropuerto.",
           "Du bist an der Küste der Stadt Spillsburg. Beim nächsten Mal bitte darum, am Flughafen zu parken."],

    // --- O que aconteceu por aqui? ---
    h_a1: ["Era pra ser de dia a essa hora. O que aconteceu por aqui?",
           "It's supposed to be daytime at this hour. What happened around here?",
           "A esta hora debería ser de día. ¿Qué pasó por aquí?",
           "Um diese Zeit sollte es eigentlich Tag sein. Was ist hier passiert?"],

    h_a2: ["Não tá meio óbvio? Pessoas transformadas passaram o rodo aqui. Você deveria ter visto o quão tenebroso aquilo foi, até tampei os olhos.",
           "Isn't it kind of obvious? Transformed people swept through here. You should've seen how horrifying it was, I even covered my eyes.",
           "¿No es medio obvio? Las personas transformadas arrasaron por aquí. Deberías haber visto lo tenebroso que fue, hasta me tapé los ojos.",
           "Ist das nicht ziemlich offensichtlich? Verwandelte Menschen sind hier durchgefegt. Du hättest sehen sollen, wie gruselig das war, ich habe mir sogar die Augen zugehalten."],

    // ---------- depois das perguntas e primeira batalha ----------
    h_fim1: ["A propósito, não confie muito nas pessoas que você encontrar. Até porque não se sabe como as pessoas ficam em um apocalipse, né?",
             "By the way, don't trust the people you meet too much. After all, you never know how people turn out in an apocalypse, right?",
             "Por cierto, no confíes demasiado en las personas que encuentres. Al fin y al cabo, no se sabe cómo se ponen las personas en un apocalipsis, ¿no?",
             "Übrigens, vertrau den Leuten, denen du begegnest, nicht zu sehr. Man weiß ja nie, wie Menschen in einer Apokalypse werden, oder?"],

    h_fim2: ["Apocalipse? Há há... Pare de brincadeira, é impossível isso acontecer. Existem os militares, policiais e-",
             "Apocalypse? Ha ha... Quit joking, that's impossible. There are the military, the police, and-",
             "¿Apocalipsis? Ja, ja... Deja de bromear, es imposible que eso pase. Existen los militares, los policías y-",
             "Apokalypse? Ha, ha... Hör auf mit den Witzen, das ist unmöglich. Es gibt das Militär, die Polizei und-"],

    h_aproxima: ["Antes que Cole pudesse terminar a frase, algo se aproxima dele e começa a primeira batalha.",
                 "Before Cole can finish his sentence, something approaches him and the first battle begins.",
                 "Antes de que Cole pueda terminar la frase, algo se acerca a él y comienza la primera batalla.",
                 "Bevor Cole den Satz beenden kann, nähert sich etwas und der erste Kampf beginnt."],

    h_simbolo: ["A Guia agarra a mão de Cole e desenha um símbolo nela. Ele sente algo estranho percorrer o braço: uma nova passiva foi despertada.",
                "The Guide grabs Cole's hand and draws a symbol on it. He feels something strange run through his arm: a new passive has awakened.",
                "La Guía agarra la mano de Cole y dibuja un símbolo en ella. Él siente algo extraño recorrerle el brazo: se ha despertado una nueva habilidad pasiva.",
                "Die Guide packt Coles Hand und zeichnet ein Symbol darauf. Er spürt etwas Seltsames durch seinen Arm fahren: Eine neue Passivfähigkeit ist erwacht."],

    // (rascunho: a história só diz que a Guia dá instruções)
    h_inst1: ["Presta atenção, CC! Escolhe Atacar pra bater nele ou Defender pra se proteger. Quanto maior o dado, melhor!",
              "Pay attention, CC! Pick Attack to hit it or Defend to protect yourself. The higher the die, the better!",
              "¡Presta atención, CC! Elige Atacar para golpearlo o Defender para protegerte. ¡Cuanto más alto el dado, mejor!",
              "Pass auf, CC! Wähle Angreifen, um zuzuschlagen, oder Verteidigen, um dich zu schützen. Je höher der Würfel, desto besser!"],

    h_inst2: ["E quando ele preparar um golpe forte, fica esperto: aperta ESPAÇO na hora certa pra aparar. Agora vai lá e não morre!",
              "And when it winds up a strong strike, stay sharp: press SPACE at the right moment to parry. Now go and try not to die!",
              "Y cuando prepare un golpe fuerte, ojo: pulsa ESPACIO en el momento justo para pararlo. ¡Ahora ve y no te mueras!",
              "Und wenn es zu einem starken Schlag ausholt, sei wachsam: Drück im richtigen Moment LEERTASTE, um zu parieren. Und jetzt los, und stirb nicht!"],

      h_continua: ["Continua...", "To be continued...", "Continuará...", "Fortsetzung folgt..."],
	  
	      // ---------- batalha: habilidades do inimigo ----------
    sk_garrada: ["Garrada", "Claw swipe", "Zarpazo", "Prankenhieb"],
    sk_mordida: ["Mordida", "Bite", "Mordisco", "Biss"],

    // ---------- batalha: duelo de dados ----------
    duelo_ganhou: ["Você tirou {0} contra {1} de {3}: dado maior, acerto garantido! Dano: {2}",
                   "You rolled {0} against {3}'s {1}: higher die, guaranteed hit! Damage: {2}",
                   "Sacaste {0} contra {1} de {3}: ¡dado mayor, acierto garantizado! Daño: {2}",
                   "Du hast {0} gegen {1} von {3} gewürfelt: höherer Würfel, Treffer garantiert! Schaden: {2}"],

    duelo_perdeu: ["Você tirou {0} contra {1} de {3}. Dado menor! Como reagir? (se falhar: {2} de dano)",
                   "You rolled {0} against {3}'s {1}. Lower die! How will you react? (if it fails: {2} damage)",
                   "Sacaste {0} contra {1} de {3}. ¡Dado menor! ¿Cómo reaccionas? (si fallas: {2} de daño)",
                   "Du hast {0} gegen {1} von {3} gewürfelt. Niedrigerer Würfel! Wie reagierst du? (bei Misserfolg: {2} Schaden)"],

    reag_insistir: ["Insistir ({0}%)", "Push on ({0}%)", "Insistir ({0}%)", "Weitermachen ({0}%)"],
    reag_defender: ["Defender (dano {0})", "Defend (dmg {0})", "Defender (daño {0})", "Verteidigen (Schaden {0})"],
    reag_desviar:  ["Desviar ({0}%)", "Dodge ({0}%)", "Esquivar ({0}%)", "Ausweichen ({0}%)"],

    insistir_acertou: ["Você insistiu e acertou! Dano: {0}",
                       "You pushed on and hit! Damage: {0}",
                       "¡Insististe y acertaste! Daño: {0}",
                       "Du hast weitergemacht und getroffen! Schaden: {0}"],

    insistir_errou: ["Você insistiu, mas errou ({0}% de chance de errar) e levou {1} de dano!",
                     "You pushed on but missed ({0}% chance to miss) and took {1} damage!",
                     "Insististe, pero fallaste ({0}% de probabilidad de fallar) y recibiste {1} de daño.",
                     "Du hast weitergemacht, aber verfehlt ({0}% Fehlerchance) und {1} Schaden erlitten!"],

    defender_msg: ["Você se defendeu e levou só {0} de dano.",
                   "You defended and took only {0} damage.",
                   "Te defendiste y recibiste solo {0} de daño.",
                   "Du hast dich verteidigt und nur {0} Schaden erlitten."],

    desviar_rolando: ["Rolando o dado para desviar...",
                      "Rolling the die to dodge...",
                      "Lanzando el dado para esquivar...",
                      "Würfel für das Ausweichen rollt..."],

    desvio_ok: ["Você tirou {0} contra {1}: desviou do golpe!",
                "You rolled {0} against {1}: you dodged the blow!",
                "Sacaste {0} contra {1}: ¡esquivaste el golpe!",
                "Du hast {0} gegen {1} gewürfelt: Du bist dem Schlag ausgewichen!"],

    desvio_falhou: ["Você tirou {0} contra {1}: não conseguiu desviar e levou {2} de dano!",
                    "You rolled {0} against {1}: you failed to dodge and took {2} damage!",
                    "Sacaste {0} contra {1}: no lograste esquivar y recibiste {2} de daño.",
                    "Du hast {0} gegen {1} gewürfelt: Du konntest nicht ausweichen und hast {2} Schaden erlitten!"],

    // ---------- batalha: ataque do inimigo e parry ----------
    inimigo_prepara: ["{0} prepara {1}! Fique atento...",
                      "{0} is preparing {1}! Stay alert...",
                      "¡{0} prepara {1}! Atento...",
                      "{0} bereitet {1} vor! Sei wachsam..."],

    atk_parry: ["PARRY perfeito! Você aparou {1} de {0} sem tomar dano!",
                "Perfect PARRY! You parried {0}'s {1} without taking damage!",
                "¡PARRY perfecto! ¡Paraste {1} de {0} sin recibir daño!",
                "Perfekter PARRY! Du hast {1} von {0} pariert, ohne Schaden zu nehmen!"],

    atk_cedo: ["Cedo demais! {0} acertou {1}! Dano: {2}",
               "Too early! {0} landed {1}! Damage: {2}",
               "¡Demasiado pronto! ¡{0} acertó {1}! Daño: {2}",
               "Zu früh! {0} hat {1} getroffen! Schaden: {2}"],

    atk_tarde: ["Tarde demais! {0} acertou {1}! Dano: {2}",
                "Too late! {0} landed {1}! Damage: {2}",
                "¡Demasiado tarde! ¡{0} acertó {1}! Daño: {2}",
                "Zu spät! {0} hat {1} getroffen! Schaden: {2}"],

    // ---------- batalha: sangramento ----------
    msg_sangrando: ["Você está sangrando! ({0} de dano por {1} turnos)",
                    "You are bleeding! ({0} damage for {1} turns)",
                    "¡Estás sangrando! ({0} de daño durante {1} turnos)",
                    "Du blutest! ({0} Schaden für {1} Züge)"],

    sangrou: ["O sangramento causa {0} de dano.",
              "Bleeding deals {0} damage.",
              "El sangrado causa {0} de daño.",
              "Die Blutung verursacht {0} Schaden."],

    hud_sangrando: ["Sangrando ({0})", "Bleeding ({0})", "Sangrando ({0})", "Blutend ({0})"],

    // ---------- painel de informações do inimigo ----------
    hud_habilidades: ["Habilidades:", "Skills:", "Habilidades:", "Fähigkeiten:"],
    hud_skill:       ["{0}: {1} de dano", "{0}: {1} damage", "{0}: {1} de daño", "{0}: {1} Schaden"],
    hud_skill_sangra:["+ Sangramento ({0} por turno, {1} turnos)",
                      "+ Bleeding ({0} per turn, {1} turns)",
                      "+ Sangrado ({0} por turno, {1} turnos)",
                      "+ Blutung ({0} pro Zug, {1} Züge)"],
					  
					      // ---------- defender (ação) e batalha impossível ----------
    guarda_msg: ["Você ergue a guarda: o próximo golpe causa metade do dano.",
                 "You raise your guard: the next blow deals half damage.",
                 "Levantas la guardia: el próximo golpe causa la mitad del daño.",
                 "Du gehst in Deckung: Der nächste Schlag richtet nur halben Schaden an."],

    hud_guarda: ["Em guarda", "On guard", "En guardia", "In Deckung"],

    sem_efeito: ["Mas a criatura nem se abala!",
                 "But the creature doesn't even flinch!",
                 "¡Pero la criatura ni se inmuta!",
                 "Aber die Kreatur zuckt nicht einmal zusammen!"],

    batalha_impossivel: ["Nada do que você faz adianta... a criatura é forte demais!",
                         "Nothing you do works... the creature is too strong!",
                         "Nada de lo que haces sirve... ¡la criatura es demasiado fuerte!",
                         "Nichts, was du tust, hilft... die Kreatur ist zu stark!"],

    n_criatura:   ["Criatura", "Creature", "Criatura", "Kreatur"],
    sk_espinhos:  ["Espinhos", "Spikes", "Espinas", "Stacheln"],
    sk_investida: ["Investida", "Charge", "Embestida", "Ansturm"],
	    
		h_demo: [
        "Batalha de demo para testar mecânicas, a história continuará em próximas atualizações",
        "Demo battle to test mechanics. The story will continue in future updates.",
        "Batalla de demostración para probar mecánicas. La historia continuará en próximas actualizaciones.",
        "Demo-Kampf zum Testen der Mechaniken. Die Geschichte wird in kommenden Updates fortgesetzt."
    ],
};

// ---------- funções ----------

// devolve o texto da chave no idioma atual (se a chave não existir, devolve a própria chave)
function t(_chave) {
    if (variable_struct_exists(global.textos, _chave)) {
        return global.textos[$ _chave][global.lang];
    }
    return _chave;
}

// igual ao t(), mas troca {0}, {1}, {2}... pelos valores do array
function tf(_chave, _args) {
    var s = t(_chave);
    for (var i = 0; i < array_length(_args); i++) {
        s = string_replace_all(s, "{" + string(i) + "}", string(_args[i]));
    }
    return s;
}

// salva e carrega volume e idioma
function config_salvar() {
    ini_open("config.ini");
    ini_write_real("config", "volume", global.volume);
    ini_write_real("config", "lang", global.lang);
    ini_close();
}

function config_carregar() {
    ini_open("config.ini");
    global.volume = ini_read_real("config", "volume", 1);
    global.lang   = ini_read_real("config", "lang", 0);
    ini_close();
    audio_master_gain(global.volume);
}