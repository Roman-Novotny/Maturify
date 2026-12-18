// Čeština – rychlé procvičování k didaktickému testu a ústní zkoušce: literární teorie, směry a autoři,
// pravopis a jazyk. Doplňuje rozbory děl z Notionu.

import type { Pack, PackQuestion } from "../types";

const ch = (prompt: string, options: string[], correct: number, explain?: string): PackQuestion => ({
  kind: "choice",
  prompt,
  options,
  correct,
  explain,
});

export const cjPacks: Pack[] = [
  {
    id: "cj-procvicovani",
    subject: "cj",
    title: "Čeština – teorie, směry, autoři a pravopis",
    description:
      "K didaktickému testu i ústní části: tropy a figury, literární druhy a žánry, směry a autoři, pravopis a mluvnice.",
    topics: [
      {
        title: "Procvičování: Tropy a figury",
        description: "Básnické prostředky – co to je a jak je poznat",
        difficulty: 3,
        note: `# Tropy a figury

## Tropy (přenášení významu)
| prostředek | princip | příklad |
| --- | --- | --- |
| **metafora** | přenesení na základě **vnější podobnosti** | *zub pily, hlava rodiny* |
| **metonymie** | přenesení na základě **vnitřní souvislosti** | *čtu Máchu* (autor → dílo), *celá škola se smála* |
| **synekdocha** | část za celek / celek za část | *nemá střechu nad hlavou* |
| **personifikace** | zosobnění neživého | *vítr zpívá* |
| **epiteton** | básnický přívlastek | *zlaté slunce* |
| **přirovnání** | srovnání pomocí *jako* | *bílý jako sníh* |
| **hyperbola** | nadsázka | *říkal jsem ti to stokrát* |
| **ironie** | opak toho, co se myslí | *to se ti povedlo* (o chybě) |
| **oxymóron** | spojení protikladů | *živá mrtvola, sladká bolest* |
| **eufemismus** | zjemnění | *odešel navždy* (zemřel) |
| **litotes** | zápor opaku | *není to nejhorší* |

## Figury (stavba textu, zvuk)
- **Anafora** – opakování na začátku veršů; **epifora** – na konci.
- **Epizeuxis** – opakování slova hned za sebou (*les, les, les*).
- **Aliterace** – stejné hlásky na začátku slov.
- **Řečnická otázka**, **apostrofa** (oslovení nepřítomného), **inverze** (obrácený slovosled), **elipsa** (výpustka), **gradace** (stupňování), **onomatopoie** (zvukomalba).

## Rým a rytmus
Rým sdružený AABB, střídavý ABAB, obkročný ABBA. Trochej (– ∪), jamb (∪ –), daktyl (– ∪ ∪).`,
        questions: [
          ch("„Celé město ztichlo.“ – jaký jde o prostředek?", ["metafora", "metonymie", "oxymóron", "epiteton"], 1, "Město = lidé ve městě (vnitřní souvislost)."),
          ch("„Noha stolu“ je příklad:", ["metonymie", "metafory", "hyperboly", "personifikace"], 1, "Přenesení na základě vnější podobnosti."),
          ch("„Výmluvné mlčení“ je příklad:", ["oxymóronu", "epitetu", "eufemismu", "litotes"], 0),
          ch("„Byl to jen zvuk, byl to jen dech, byl to jen sen“ – opakování na začátku je:", ["epifora", "anafora", "epizeuxis", "gradace"], 1),
          ch("„Hvězdy na nás mrkaly.“", ["přirovnání", "personifikace", "ironie", "synekdocha"], 1),
          ch("„Už na tebe čekám věčnost!“", ["litotes", "hyperbola", "eufemismus", "apostrofa"], 1),
          ch("„Usnul navěky.“ (místo zemřel)", ["eufemismus", "ironie", "metafora", "elipsa"], 0),
          ch("Rýmové schéma ABAB se nazývá:", ["sdružené", "střídavé", "obkročné", "přerývané"], 1),
          ch("„Ó Měsíčku, kde jsi?“ – oslovení nepřítomného je:", ["apostrofa", "anafora", "inverze", "aliterace"], 0),
        ],
        cards: [
          ["Metafora", "Přenesení pojmenování na základě vnější podobnosti"],
          ["Metonymie", "Přenesení na základě vnitřní souvislosti (autor → dílo, místo → lidé)"],
          ["Synekdocha", "Část za celek nebo celek za část"],
          ["Oxymóron", "Spojení slov protikladného významu (živá mrtvola)"],
          ["Epiteton", "Básnický přívlastek (zlaté slunce)"],
          ["Litotes", "Zápor opaku (není to špatné = je to dobré)"],
          ["Anafora / epifora", "Opakování slov na začátku / na konci veršů"],
          ["Epizeuxis", "Opakování slova bezprostředně za sebou"],
          ["Apostrofa", "Básnické oslovení nepřítomné osoby nebo věci"],
          ["Rým AABB / ABAB / ABBA", "sdružený / střídavý / obkročný"],
        ],
      },
      {
        title: "Procvičování: Literární druhy a žánry",
        description: "Lyrika, epika, drama a jejich žánry; kompozice, vypravěč, promluvy postav",
        difficulty: 2,
        note: `# Literární druhy a žánry

## Druhy
- **Lyrika** – pocity, nálady, bez děje (óda, elegie, hymnus, sonet, píseň, pásmo).
- **Epika** – děj, vypravěč (pověst, bajka, pohádka, povídka, novela, román, epos, balada).
- **Drama** – dialog, určené k divadlu (tragédie, komedie, činohra, fraška).
- Lyricko-epické: **balada** (tragický konec), **romance** (šťastný konec), **poema**.

## Důležité žánry
- **Sonet:** 14 veršů, 2 čtyřverší + 2 trojverší.
- **Novela:** kratší než román, jedna hlavní dějová linie, často **pointa**.
- **Bajka:** zvířata s lidskými vlastnostmi, ponaučení (Ezop, La Fontaine).
- **Epos:** rozsáhlé veršované vyprávění o hrdinech (Ilias, Odysseia).
- **Absurdní drama:** nesmyslnost, nekomunikace (Beckett, Havel).

## Kompozice
- **Chronologická** (časová posloupnost), **retrospektivní** (vrací se do minulosti), **rámcová** (příběh v příběhu), **řetězová**.
- Fáze dramatu: expozice, kolize, krize, peripetie, katastrofa (řešení).

## Vypravěč a promluvy
- **Er-forma** (3. osoba) – vševědoucí / personální vypravěč. **Ich-forma** (1. osoba).
- **Přímá řeč** (v uvozovkách), **nepřímá**, **polopřímá** (myšlenky postavy bez uvozovek v er-formě), **nevlastní přímá**, **vnitřní monolog**, **proud vědomí**.`,
        questions: [
          ch("Kolik veršů má sonet?", ["12", "14", "16", "10"], 1),
          ch("Lyricko-epický žánr s tragickým koncem:", ["romance", "balada", "óda", "bajka"], 1),
          ch("Vyprávění v 1. osobě se nazývá:", ["er-forma", "ich-forma", "du-forma", "polopřímá řeč"], 1),
          ch("Kompozice „příběh v příběhu“ se nazývá:", ["retrospektivní", "chronologická", "rámcová", "řetězová"], 2),
          ch("Který žánr patří do lyriky?", ["novela", "elegie", "pověst", "fraška"], 1),
          ch("Prozaický žánr kratší než román, s jednou dějovou linií a pointou:", ["epos", "novela", "povídka v cyklu", "kronika"], 1),
          ch("Fáze dramatu, kdy nastává obrat v ději:", ["expozice", "kolize", "peripetie", "katastrofa"], 2),
          ch("Myšlenky postavy zapsané v er-formě bez uvozovek jsou:", ["přímá řeč", "polopřímá řeč", "nepřímá řeč", "dialog"], 1),
        ],
        cards: [
          ["Tři literární druhy", "Lyrika, epika, drama"],
          ["Balada vs romance", "Balada = tragický konec; romance = šťastný konec"],
          ["Sonet", "14 veršů: 2 čtyřverší + 2 trojverší"],
          ["Er-forma / ich-forma", "Vypráví 3. osoba / 1. osoba"],
          ["Polopřímá řeč", "Myšlenky postavy v er-formě, bez uvozovek"],
          ["Rámcová kompozice", "Příběh vložený do jiného příběhu"],
          ["Fáze dramatu", "Expozice, kolize, krize, peripetie, katastrofa"],
        ],
      },
      {
        title: "Procvičování: Literární směry a autoři",
        description: "Přiřazení autorů a děl ke směrům a obdobím",
        difficulty: 3,
        note: `# Literární směry a autoři – přehled

| období / směr | znaky | světoví autoři | čeští autoři |
| --- | --- | --- | --- |
| **Antika** | mýty, epos, drama | Homér, Sofoklés | — |
| **Renesance** (14.–16. st.) | člověk ve středu, inspirace antikou | Shakespeare, Boccaccio, Cervantes | (humanismus) |
| **Klasicismus** (17. st.) | rozum, pravidla, jednota místa/času/děje | Molière | — |
| **Romantismus** (konec 18. – pol. 19. st.) | cit, vzdor, rozpor ideálu a skutečnosti, exotika | Byron, Puškin, Hugo, Poe | K. H. Mácha, K. J. Erben |
| **Realismus** (2. pol. 19. st.) | objektivní zobrazení skutečnosti, typické postavy | Balzac, Flaubert, Dickens, Gogol, Tolstoj, Dostojevskij | Neruda, Rais, Jirásek, A. Stašek |
| **Naturalismus** | biologická determinace, „špína“ života | Zola | — |
| **Moderní směry** (přelom 19./20. st.) | symbolismus, impresionismus, dekadence | Baudelaire, Verlaine, Rimbaud, Wilde | Březina, Sova, Hlaváček |
| **Meziválečná** | válka, avantgarda, poetismus | Remarque, Hemingway, Kafka | Čapek, Hašek, Nezval, Seifert, Vančura |
| **Po 1945** | válka, totalita, absurdita, beat generation | Orwell, Salinger, Kerouac, Steinbeck | Hrabal, Kundera, Škvorecký, Havel, Fuks, Lustig |

> Ústní maturita chce **zasadit dílo do kontextu**: doba, směr, další autoři té doby.`,
        questions: [
          ch("K. H. Mácha (Máj) patří do:", ["realismu", "romantismu", "klasicismu", "symbolismu"], 1),
          ch("Honoré de Balzac (Otec Goriot) je představitel:", ["romantismu", "realismu", "naturalismu", "renesance"], 1),
          ch("Émile Zola je hlavní představitel:", ["naturalismu", "romantismu", "poetismu", "klasicismu"], 0),
          ch("Autor díla Kytice z pověstí národních:", ["K. H. Mácha", "K. J. Erben", "J. Neruda", "B. Němcová"], 1),
          ch("Vítězslav Nezval je spojen se směrem:", ["poetismus", "realismus", "romantismus", "naturalismus"], 0),
          ch("Kdo napsal román 1984?", ["A. Huxley", "G. Orwell", "R. Bradbury", "K. Čapek"], 1),
          ch("Autor Osudů dobrého vojáka Švejka za světové války:", ["K. Čapek", "J. Hašek", "V. Vančura", "B. Hrabal"], 1),
          ch("Molière (Lakomec) patří do:", ["renesance", "klasicismu", "romantismu", "realismu"], 1),
          ch("Prokletí básníci (Baudelaire, Verlaine, Rimbaud) – období:", ["renesance", "moderní směry přelomu 19. a 20. století", "meziválečná avantgarda", "beat generation"], 1),
          ch("Kdo napsal Na západní frontě klid?", ["E. Hemingway", "E. M. Remarque", "R. Rolland", "H. Barbusse"], 1),
          ch("Jack Kerouac (Na cestě) patří k:", ["beat generation", "ztracené generaci", "romantismu", "existencialismu"], 0),
          ch("Bohumil Hrabal napsal:", ["Žert", "Ostře sledované vlaky", "Spalovač mrtvol", "Zbabělci"], 1),
          ch("Hlavní znak realismu:", ["útěk do exotiky a snu", "objektivní zobrazení skutečnosti a typických postav", "jednota místa, času a děje", "hra se slovy a obrazy"], 1),
          ch("Autor díla R.U.R. (slovo robot):", ["K. Čapek", "J. Hašek", "V. Nezval", "J. Wolker"], 0, "Slovo *robot* vymyslel jeho bratr Josef Čapek."),
        ],
        cards: [
          ["Romantismus – znaky", "Cit, vzdor, rozpor ideálu a skutečnosti, romantický hrdina, exotika"],
          ["Realismus – znaky", "Objektivní, kritické zobrazení skutečnosti, typické postavy"],
          ["Naturalismus", "Člověk určen dědičností a prostředím; Zola"],
          ["Čeští romantici", "K. H. Mácha (Máj), K. J. Erben (Kytice)"],
          ["Prokletí básníci", "Baudelaire, Verlaine, Rimbaud"],
          ["Ztracená generace", "Hemingway, Remarque, Fitzgerald – po 1. sv. válce"],
          ["Beat generation", "Kerouac, Ginsberg – 50. léta USA"],
          ["Poetismus", "Česká meziválečná avantgarda – Nezval, Seifert"],
        ],
      },
      {
        title: "Procvičování: Pravopis a mluvnice",
        description: "Typické chyby z didaktického testu: i/y, s/z, mě/mně, čárky, slovní druhy, větné členy",
        difficulty: 3,
        note: `# Pravopis a mluvnice

## Shoda přísudku s podmětem
- Ženy, stroje, věci → **-y**: *ženy přišly, stroje jely*.
- Muži životní → **-i**: *muži přišli*; neživotní → **-y**: *stromy rostly*.
- Smíšený podmět s mužským životným → **-i**: *chlapci a dívky šli*.
- Střední rod → **-a**: *děvčata zpívala*.

## mě / mně
**mně** ve 3. a 6. pádě (*dej mně, o mně*); **mě** ve 2. a 4. pádě (*bez mě, vidíš mě*). Pomůcka: zkus *tobě* → mně, *tebe* → mě.

## s / z
- **s-**: z povrchu dolů (*sjet, slézt*), dohromady (*sešít*), dokonavost (*sníst*).
- **z-**: změna stavu (*zčervenat, zbohatnout*).
- Předložka **s** + 7. p. (s kamarádem), **z** + 2. p. (z domu).

## Čárky
Před *a* se čárka nepíše, **kromě** odporovacího/důsledkového poměru (*je malý, a přece silný*) a konce vložené věty. Vždy před *ale, avšak, však* (uprostřed), *že, který, protože, když*.

## Slovní druhy
1 podstatná jména, 2 přídavná jména, 3 zájmena, 4 číslovky, 5 slovesa, 6 příslovce, 7 předložky, 8 spojky, 9 částice, 10 citoslovce. Ohebné jsou 1–5.

## Větné členy
Podmět, přísudek (slovesný / jmenný se sponou), předmět, přívlastek (shodný / neshodný), příslovečné určení (místa, času, způsobu, příčiny…), doplněk.`,
        questions: [
          ch("Doplň: Děti si hrál_ na zahradě.", ["i", "y", "a"], 1, "*Děti* jsou v množném čísle rodu ženského → příčestí končí na *-y*: děti si hrály."),
          ch("Doplň: Chlapci a dívky běžel_ do školy.", ["i", "y"], 0, "Smíšený podmět s mužským životným → -i."),
          ch("Doplň: Řekni to m_.", ["ě (mě)", "ně (mně)"], 1, "3. pád (komu? čemu?) → mně."),
          ch("Doplň: Bez m_ nikam nechoď.", ["ě (mě)", "ně (mně)"], 0, "2. pád (koho? čeho?) → mě."),
          ch("Které slovo je napsané správně?", ["zčervenat", "sčervenat", "schoupnout", "zběhnout se (ve významu sejít se)"], 0, "Změna stavu → z-."),
          ch("Ve větě „Rychle běžel domů.“ je slovo „rychle“:", ["přídavné jméno", "příslovce", "sloveso", "částice"], 1),
          ch("Ve které větě je čárka správně?", ["Přišel, a sedl si.", "Je chudý, a přece šťastný.", "Koupil jsem chleba, a mléko.", "Šel domů, a večeřel."], 1, "Odporovací poměr – před *a* je čárka."),
          ch("Kolik slovních druhů je ohebných?", ["4", "5", "6", "10"], 1),
          ch("Ve větě „Bratr je lékař.“ je přísudek:", ["slovesný", "jmenný se sponou", "neslovesný", "složený slovesný"], 1),
          ch("Doplň: Opice si navzájem v_skají srst.", ["i (vískají)", "ý (výskají)"], 0, "*Vískat* = probírat srst; *výskat* = radostně křičet."),
        ],
        cards: [
          ["mě vs mně", "mně = 3. a 6. pád (komu, o kom); mě = 2. a 4. pád (koho)"],
          ["Smíšený podmět s mužským životným", "příčestí -i (chlapci a dívky šli)"],
          ["s- vs z- u sloves", "s- = dolů, dohromady, dokonavost; z- = změna stavu"],
          ["Čárka před „a“", "Jen v odporovacím nebo důsledkovém poměru, nebo na konci vložené věty"],
          ["Ohebné slovní druhy", "Podstatná jména, přídavná jména, zájmena, číslovky, slovesa"],
          ["Jmenný přísudek se sponou", "být + jméno (Bratr je lékař.)"],
          ["Shodný vs neshodný přívlastek", "Shodný se shoduje v pádě (červené auto); neshodný ne (auto souseda)"],
        ],
      },
    ],
  },
];
