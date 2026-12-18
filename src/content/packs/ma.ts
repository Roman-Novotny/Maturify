// Matematika – okruhy didaktického testu CERMAT. Výklad = vzorce a postupy, otázky = typové příklady
// (číselné se hodnotí automaticky), kartičky = vzorce na zapamatování.

import type { Pack } from "../types";

export const maPacks: Pack[] = [
  {
    id: "ma-cermat",
    subject: "ma",
    title: "Matematika – okruhy didaktického testu",
    description:
      "15 okruhů jako u státní maturity: vzorce s postupy, typové příklady s automatickým hodnocením a kartičky se vzorci.",
    topics: [
      // -------------------------------------------------------------------
      {
        title: "Číselné obory, zlomky a mocniny",
        description: "Zlomky, mocniny, odmocniny, absolutní hodnota, dělitelnost",
        difficulty: 2,
        note: `# Číselné obory, zlomky a mocniny

## Číselné obory
\\( \\mathbb{N} \\subset \\mathbb{Z} \\subset \\mathbb{Q} \\subset \\mathbb{R} \\) – přirozená, celá, racionální (zlomky), reálná čísla. Iracionální čísla (např. \\( \\sqrt{2}, \\pi \\)) nejdou zapsat zlomkem.

## Zlomky
- Sčítání: převést na **společný jmenovatel** (nejmenší společný násobek).
- Násobení: čitatel × čitatel, jmenovatel × jmenovatel.
- Dělení: násobíme **převrácenou hodnotou**: \\( \\frac{a}{b} : \\frac{c}{d} = \\frac{a}{b} \\cdot \\frac{d}{c} \\).
- Složený zlomek: hlavní zlomková čára = dělení.

## Mocniny
$$a^m \\cdot a^n = a^{m+n} \\qquad \\frac{a^m}{a^n} = a^{m-n} \\qquad (a^m)^n = a^{mn}$$
$$a^0 = 1 \\qquad a^{-n} = \\frac{1}{a^n} \\qquad a^{\\frac{m}{n}} = \\sqrt[n]{a^m}$$

## Odmocniny
- \\( \\sqrt{a \\cdot b} = \\sqrt{a} \\cdot \\sqrt{b} \\), ale **\\( \\sqrt{a+b} \\neq \\sqrt{a}+\\sqrt{b} \\)**.
- Usměrnění: \\( \\frac{1}{\\sqrt{2}} = \\frac{\\sqrt{2}}{2} \\).
- \\( \\sqrt{a^2} = |a| \\).

## Absolutní hodnota
Vzdálenost čísla od nuly na číselné ose: \\( |-5| = 5 \\). \\( |x - a| \\) = vzdálenost čísel \\( x \\) a \\( a \\).

## Dělitelnost
- NSD (největší společný dělitel) a nsn (nejmenší společný násobek) přes rozklad na prvočísla.
- \\( \\text{NSD}(a,b) \\cdot \\text{nsn}(a,b) = a \\cdot b \\).

> **Tip k testu:** u zlomků nejdřív krátit, pak teprve násobit – ušetříš počítání a chyby.`,
        questions: [
          { kind: "numeric", prompt: "Vypočítej a výsledek zapiš desetinným číslem: 3/4 + 5/6 − 1/3", answer: 1.25, tolerance: 0.001, explain: "Společný jmenovatel 12: \\( \\frac{9}{12} + \\frac{10}{12} - \\frac{4}{12} = \\frac{15}{12} = \\frac{5}{4} = 1{,}25 \\)." },
          { kind: "numeric", prompt: "Vypočítej: (2/3) : (4/9)  (zapiš desetinným číslem)", answer: 1.5, tolerance: 0.001, explain: "\\( \\frac{2}{3} \\cdot \\frac{9}{4} = \\frac{18}{12} = \\frac{3}{2} = 1{,}5 \\)." },
          { kind: "numeric", prompt: "Vypočítej: 2⁵ · 2⁻³", answer: 4, explain: "\\( 2^{5+(-3)} = 2^2 = 4 \\)." },
          { kind: "numeric", prompt: "Vypočítej: 27^(2/3)", answer: 9, explain: "\\( 27^{2/3} = (\\sqrt[3]{27})^2 = 3^2 = 9 \\)." },
          { kind: "numeric", prompt: "Urči nejmenší společný násobek čísel 12 a 18.", answer: 36, explain: "\\( 12 = 2^2 \\cdot 3,\\ 18 = 2 \\cdot 3^2 \\) → nsn \\( = 2^2 \\cdot 3^2 = 36 \\)." },
          { kind: "numeric", prompt: "Urči největší společný dělitel čísel 84 a 120.", answer: 12, explain: "\\( 84 = 2^2 \\cdot 3 \\cdot 7,\\ 120 = 2^3 \\cdot 3 \\cdot 5 \\) → NSD \\( = 2^2 \\cdot 3 = 12 \\)." },
          { kind: "choice", prompt: "Které z čísel je iracionální?", options: ["√16", "0,333…", "√8", "−7/3"], correct: 2, explain: "\\( \\sqrt{8} = 2\\sqrt{2} \\) nejde zapsat zlomkem. \\( \\sqrt{16} = 4 \\) a periodické číslo jsou racionální." },
          { kind: "choice", prompt: "Kolik je |3 − 7| − |−2|?", options: ["−6", "2", "6", "−2"], correct: 1, explain: "\\( |{-4}| - 2 = 4 - 2 = 2 \\)." },
          { kind: "numeric", prompt: "Vypočítej: √50 · √2", answer: 10, explain: "\\( \\sqrt{50 \\cdot 2} = \\sqrt{100} = 10 \\)." },
        ],
        cards: [
          ["aᵐ · aⁿ = ?", "aᵐ⁺ⁿ"],
          ["aᵐ : aⁿ = ?", "aᵐ⁻ⁿ"],
          ["(aᵐ)ⁿ = ?", "aᵐ·ⁿ"],
          ["a⁻ⁿ = ?", "1 / aⁿ"],
          ["a^(m/n) = ?", "n-tá odmocnina z aᵐ"],
          ["Dělení zlomkem", "Násobím převrácenou hodnotou: (a/b) : (c/d) = (a/b) · (d/c)"],
          ["√(a²) = ?", "|a| (absolutní hodnota)"],
          ["Vztah NSD a nsn", "NSD(a,b) · nsn(a,b) = a · b"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Procenta a slovní úlohy",
        description: "Procenta, poměr, úměrnost, jednoduché a složené úrokování",
        difficulty: 2,
        note: `# Procenta a slovní úlohy

## Procenta
- 1 % = setina celku. **Základ** \\( z \\), **počet procent** \\( p \\), **procentová část** \\( č \\):
$$č = \\frac{p}{100} \\cdot z$$
- Zvýšení o \\( p \\) %: násobím \\( (1 + \\frac{p}{100}) \\). Snížení o \\( p \\) %: násobím \\( (1 - \\frac{p}{100}) \\).
- **Pozor:** zdražení o 20 % a pak zlevnění o 20 % **není** původní cena (\\( 1{,}2 \\cdot 0{,}8 = 0{,}96 \\)).

## Poměr a úměrnost
- Rozdělit 120 v poměru 2 : 3 → 5 dílů po 24 → 48 a 72.
- **Přímá úměrnost:** \\( y = k \\cdot x \\) (dvojnásobek → dvojnásobek).
- **Nepřímá úměrnost:** \\( y = \\frac{k}{x} \\) (2× víc dělníků → poloviční čas).

## Úrokování
- Jednoduché: \\( K_n = K_0 (1 + n \\cdot i) \\)
- Složené: \\( K_n = K_0 (1 + i)^n \\), kde \\( i \\) = úroková míra (např. 3 % = 0,03).
- Daň z úroku 15 %: čistý úrok = 0,85 × hrubý úrok.

## Slovní úlohy – postup
1. Označ neznámou (co přesně hledám, v jakých jednotkách).
2. Sestav rovnici z textu.
3. Vyřeš a **zkontroluj dosazením do textu**, ne do rovnice.`,
        questions: [
          { kind: "numeric", prompt: "Kolik je 15 % z 840?", answer: 126, explain: "\\( 0{,}15 \\cdot 840 = 126 \\)." },
          { kind: "numeric", prompt: "Cena 2 400 Kč se zvýšila o 20 % a potom snížila o 20 %. Jaká je výsledná cena v Kč?", answer: 2304, explain: "\\( 2400 \\cdot 1{,}2 \\cdot 0{,}8 = 2304 \\) Kč – o 4 % méně než původně." },
          { kind: "numeric", prompt: "Po slevě 30 % stojí bunda 1 750 Kč. Kolik stála původně (Kč)?", answer: 2500, explain: "\\( 0{,}7 \\cdot x = 1750 \\Rightarrow x = 2500 \\) Kč." },
          { kind: "numeric", prompt: "Rozděl 450 Kč v poměru 4 : 5. Kolik Kč připadne na větší díl?", answer: 250, explain: "9 dílů po 50 Kč → 200 a 250 Kč." },
          { kind: "numeric", prompt: "6 dělníků udělá práci za 10 dní. Za kolik dní ji udělá 4 dělníci (stejným tempem)?", answer: 15, explain: "Nepřímá úměrnost: \\( 6 \\cdot 10 = 60 \\) dělnodní, \\( 60 : 4 = 15 \\) dní." },
          { kind: "numeric", prompt: "Vklad 50 000 Kč, složené úročení 4 % ročně (bez daně). Kolik Kč bude na účtu po 2 letech?", answer: 54080, explain: "\\( 50000 \\cdot 1{,}04^2 = 50000 \\cdot 1{,}0816 = 54\\,080 \\) Kč." },
          { kind: "choice", prompt: "Číslo se zvětšilo z 80 na 100. O kolik procent?", options: ["o 20 %", "o 25 %", "o 80 %", "o 125 %"], correct: 1, explain: "Základ je **původní** hodnota: \\( 20 : 80 = 0{,}25 = 25 \\) %." },
          { kind: "numeric", prompt: "Mapa má měřítko 1 : 25 000. Kolik km ve skutečnosti odpovídá 8 cm na mapě?", answer: 2, explain: "\\( 8 \\cdot 25000 = 200\\,000 \\) cm = 2 000 m = 2 km." },
        ],
        cards: [
          ["Procentová část", "č = (p/100) · z"],
          ["Zvýšení o p %", "násobím (1 + p/100), např. +15 % → · 1,15"],
          ["Snížení o p %", "násobím (1 − p/100), např. −30 % → · 0,7"],
          ["Složené úročení", "Kₙ = K₀ · (1 + i)ⁿ"],
          ["Jednoduché úročení", "Kₙ = K₀ · (1 + n·i)"],
          ["Nepřímá úměrnost", "y = k / x – součin x·y je stálý"],
          ["Procentní změna", "(nová − stará) / stará · 100 %"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Algebraické výrazy a vzorce",
        description: "Úpravy výrazů, rozklad na součin, lomené výrazy, podmínky",
        difficulty: 3,
        note: `# Algebraické výrazy a vzorce

## Vzorce pro zkrácené násobení
$$(a+b)^2 = a^2 + 2ab + b^2$$
$$(a-b)^2 = a^2 - 2ab + b^2$$
$$a^2 - b^2 = (a+b)(a-b)$$
$$(a \\pm b)^3 = a^3 \\pm 3a^2b + 3ab^2 \\pm b^3$$
$$a^3 \\pm b^3 = (a \\pm b)(a^2 \\mp ab + b^2)$$

## Rozklad na součin
1. **Vytknout** společného činitele: \\( 6x^2 - 9x = 3x(2x - 3) \\).
2. **Vzorec**: \\( x^2 - 16 = (x-4)(x+4) \\).
3. **Kvadratický trojčlen**: \\( x^2 + 5x + 6 = (x+2)(x+3) \\) – hledám čísla se součinem 6 a součtem 5.

## Lomené výrazy
- **Podmínky:** jmenovatel ≠ 0 (piš je hned na začátku, platí pro celý postup).
- Krátit jde jen **součin**, ne součet: \\( \\frac{x+2}{x} \\) nejde krátit \\( x \\).
- Sčítání přes společný jmenovatel, dělení = násobení převrácenou hodnotou (+ další podmínka: čitatel dělitele ≠ 0).

## Vyjádření neznámé ze vzorce
Postupně „odbaluj“ opačnými operacemi: \\( S = \\frac{(a+c) \\cdot v}{2} \\Rightarrow v = \\frac{2S}{a+c} \\).`,
        questions: [
          { kind: "choice", prompt: "Roznásob: (2x − 3)²", options: ["4x² − 9", "4x² − 6x + 9", "4x² − 12x + 9", "2x² − 12x + 9"], correct: 2, explain: "\\( (2x)^2 - 2 \\cdot 2x \\cdot 3 + 3^2 = 4x^2 - 12x + 9 \\)." },
          { kind: "choice", prompt: "Rozlož na součin: 9a² − 25", options: ["(3a − 5)²", "(3a − 5)(3a + 5)", "(9a − 25)(9a + 25)", "nejde rozložit"], correct: 1, explain: "Rozdíl čtverců: \\( (3a)^2 - 5^2 = (3a-5)(3a+5) \\)." },
          { kind: "choice", prompt: "Rozlož: x² − x − 12", options: ["(x − 4)(x + 3)", "(x + 4)(x − 3)", "(x − 6)(x + 2)", "(x − 12)(x + 1)"], correct: 0, explain: "Součin −12, součet −1: čísla −4 a 3." },
          { kind: "choice", prompt: "Pro která x má smysl výraz (x + 1) / (x² − 4)?", options: ["x ≠ −1", "x ≠ 2", "x ≠ ±2", "x ≠ 4"], correct: 2, explain: "\\( x^2 - 4 = (x-2)(x+2) \\neq 0 \\Rightarrow x \\neq \\pm 2 \\)." },
          { kind: "choice", prompt: "Zjednoduš (pro x ≠ ±3): (x² − 9) / (x² + 3x)", options: ["(x − 3)/x", "−3/x", "(x + 3)/x", "x − 3"], correct: 0, explain: "\\( \\frac{(x-3)(x+3)}{x(x+3)} = \\frac{x-3}{x} \\) (navíc \\( x \\neq 0 \\))." },
          { kind: "numeric", prompt: "Hodnota výrazu a² − 2ab + b² pro a = 7, b = 4?", answer: 9, explain: "\\( (a-b)^2 = 3^2 = 9 \\) – rychleji přes vzorec." },
          { kind: "choice", prompt: "Ze vzorce V = (1/3)·π·r²·v vyjádři v.", options: ["v = 3V / (π r²)", "v = V / (3π r²)", "v = 3π r² / V", "v = (V − π r²)/3"], correct: 0, explain: "Vynásobím 3, vydělím \\( \\pi r^2 \\)." },
        ],
        cards: [
          ["(a + b)² = ?", "a² + 2ab + b²"],
          ["(a − b)² = ?", "a² − 2ab + b²"],
          ["a² − b² = ?", "(a + b)(a − b)"],
          ["a³ − b³ = ?", "(a − b)(a² + ab + b²)"],
          ["a³ + b³ = ?", "(a + b)(a² − ab + b²)"],
          ["Co se smí krátit v lomeném výrazu?", "Jen činitele (součin), nikdy sčítance."],
          ["Kdy psát podmínky u lomeného výrazu?", "Hned na začátku: každý jmenovatel ≠ 0, u dělení i čitatel dělitele ≠ 0."],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Lineární rovnice, nerovnice a soustavy",
        description: "Lineární rovnice a nerovnice, soustavy dvou rovnic, rovnice s parametrem",
        difficulty: 2,
        note: `# Lineární rovnice, nerovnice a soustavy

## Lineární rovnice
Ekvivalentní úpravy: přičíst/odečíst totéž, násobit/dělit **nenulovým** číslem.
- Výsledek \\( 0 = 5 \\) → **žádné řešení**; \\( 0 = 0 \\) → **nekonečně mnoho** řešení.

## Lineární nerovnice
Stejně jako rovnice, **ale** při násobení/dělení **záporným číslem se otáčí znaménko**.
- \\( -2x < 6 \\Rightarrow x > -3 \\Rightarrow x \\in (-3; \\infty) \\).
- Interval: kulatá závorka = krajní bod nepatří, hranatá = patří.

## Soustava dvou rovnic
- **Dosazovací metoda:** vyjádřím jednu neznámou a dosadím.
- **Sčítací metoda:** vynásobím rovnice tak, aby se po sečtení jedna neznámá odečetla.
- Geometricky: průsečík dvou přímek (rovnoběžky = bez řešení, totožné = nekonečně mnoho).

## Rovnice s absolutní hodnotou
\\( |x - 2| = 5 \\Rightarrow x - 2 = 5 \\) nebo \\( x - 2 = -5 \\Rightarrow x \\in \\{7; -3\\} \\).

> **Zkouška** dosazením je u testu rychlá jistota – vždy ji udělej.`,
        questions: [
          { kind: "numeric", prompt: "Vyřeš: 3(x − 2) = 2x + 5", answer: 11, explain: "\\( 3x - 6 = 2x + 5 \\Rightarrow x = 11 \\)." },
          { kind: "numeric", prompt: "Vyřeš: x/2 − (x − 1)/3 = 2", answer: 10, explain: "·6: \\( 3x - 2(x-1) = 12 \\Rightarrow x + 2 = 12 \\Rightarrow x = 10 \\)." },
          { kind: "choice", prompt: "Řešení nerovnice 5 − 2x ≥ 11:", options: ["x ≥ −3", "x ≤ −3", "x ≥ 3", "x ≤ 3"], correct: 1, explain: "\\( -2x \\ge 6 \\) → dělím −2, otočím: \\( x \\le -3 \\)." },
          { kind: "numeric", prompt: "Soustava: x + y = 10, x − y = 4. Urči x.", answer: 7, explain: "Sečtu: \\( 2x = 14 \\Rightarrow x = 7,\\ y = 3 \\)." },
          { kind: "numeric", prompt: "Soustava: 2x + 3y = 12, x − y = 1. Urči y.", answer: 2, explain: "\\( x = y + 1 \\Rightarrow 2y + 2 + 3y = 12 \\Rightarrow y = 2 \\) (a \\( x = 3 \\))." },
          { kind: "choice", prompt: "Kolik řešení má rovnice 2(x + 3) = 2x + 5?", options: ["jedno", "žádné", "nekonečně mnoho", "dvě"], correct: 1, explain: "\\( 2x + 6 = 2x + 5 \\Rightarrow 6 = 5 \\) – spor, žádné řešení." },
          { kind: "choice", prompt: "Řešení rovnice |x + 1| = 4:", options: ["x = 3", "x ∈ {3; −5}", "x ∈ {−3; 5}", "x = −5"], correct: 1, explain: "\\( x + 1 = 4 \\) nebo \\( x + 1 = -4 \\)." },
          { kind: "numeric", prompt: "V kleci jsou králíci a slepice, dohromady 20 hlav a 56 noh. Kolik je králíků?", answer: 8, explain: "\\( k + s = 20,\\ 4k + 2s = 56 \\Rightarrow 2k = 16 \\Rightarrow k = 8 \\)." },
        ],
        cards: [
          ["Kdy se v nerovnici otáčí znaménko?", "Při násobení nebo dělení záporným číslem."],
          ["Rovnice vyjde 0 = 5", "Spor → žádné řešení."],
          ["Rovnice vyjde 0 = 0", "Nekonečně mnoho řešení (každé x)."],
          ["Interval (a; b⟩", "a nepatří, b patří."],
          ["Sčítací metoda", "Upravím rovnice tak, aby se po sečtení jedna neznámá vyrušila."],
          ["|x − a| = c (c > 0)", "x − a = c nebo x − a = −c"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Kvadratické rovnice a nerovnice",
        description: "Diskriminant, Vietovy vzorce, rozklad, kvadratické nerovnice",
        difficulty: 3,
        note: `# Kvadratické rovnice a nerovnice

## Obecný tvar
\\( ax^2 + bx + c = 0,\\ a \\neq 0 \\)
$$D = b^2 - 4ac \\qquad x_{1,2} = \\frac{-b \\pm \\sqrt{D}}{2a}$$
- \\( D > 0 \\): dva kořeny, \\( D = 0 \\): jeden (dvojnásobný), \\( D < 0 \\): žádný reálný.

## Neúplné rovnice (bez diskriminantu)
- \\( ax^2 + bx = 0 \\): vytknu \\( x(ax + b) = 0 \\Rightarrow x = 0 \\) nebo \\( x = -\\frac{b}{a} \\).
- \\( ax^2 + c = 0 \\): \\( x^2 = -\\frac{c}{a} \\).

## Vietovy vzorce (pro \\( x^2 + px + q = 0 \\))
\\( x_1 + x_2 = -p,\\quad x_1 \\cdot x_2 = q \\). Rozklad: \\( a(x - x_1)(x - x_2) \\).

## Kvadratická nerovnice
1. Najdu kořeny (nulové body).
2. Parabola \\( a > 0 \\) je „usměvavá“: **záporná mezi kořeny**, kladná vně.
3. Např. \\( x^2 - 5x + 6 < 0 \\Rightarrow x \\in (2; 3) \\).

## Rovnice s neznámou ve jmenovateli / pod odmocninou
- Ve jmenovateli: nejdřív podmínky, nakonec zkontrolovat.
- Pod odmocninou: umocnění **není ekvivalentní** → **zkouška je povinná**.`,
        questions: [
          { kind: "choice", prompt: "Kořeny rovnice x² − 7x + 10 = 0:", options: ["2 a 5", "−2 a −5", "1 a 10", "−1 a 10"], correct: 0, explain: "Součet 7, součin 10 → 2 a 5." },
          { kind: "numeric", prompt: "Diskriminant rovnice 2x² − 3x − 5 = 0?", answer: 49, explain: "\\( D = 9 + 40 = 49 \\)." },
          { kind: "numeric", prompt: "Větší kořen rovnice 2x² − 3x − 5 = 0? (desetinným číslem)", answer: 2.5, tolerance: 0.001, explain: "\\( x = \\frac{3 \\pm 7}{4} \\Rightarrow 2{,}5 \\) a \\( -1 \\)." },
          { kind: "choice", prompt: "Kolik reálných kořenů má x² + 4x + 5 = 0?", options: ["žádný", "jeden", "dva", "nekonečně mnoho"], correct: 0, explain: "\\( D = 16 - 20 = -4 < 0 \\)." },
          { kind: "choice", prompt: "Řešení rovnice 3x² − 12x = 0:", options: ["x = 4", "x ∈ {0; 4}", "x ∈ {0; −4}", "x ∈ {±2}"], correct: 1, explain: "\\( 3x(x - 4) = 0 \\)." },
          { kind: "choice", prompt: "Řešení nerovnice x² − 9 > 0:", options: ["(−3; 3)", "(−∞; −3) ∪ (3; ∞)", "(3; ∞)", "⟨−3; 3⟩"], correct: 1, explain: "Parabola nahoru, kladná vně kořenů ±3." },
          { kind: "numeric", prompt: "Pro jaké c má rovnice x² + 6x + c = 0 právě jeden (dvojnásobný) kořen?", answer: 9, explain: "\\( D = 36 - 4c = 0 \\Rightarrow c = 9 \\)." },
          { kind: "numeric", prompt: "Vyřeš: √(x + 7) = x − 5 (uveď jediné řešení po zkoušce)", answer: 9, explain: "\\( x + 7 = x^2 - 10x + 25 \\Rightarrow x^2 - 11x + 18 = 0 \\Rightarrow x \\in \\{2; 9\\} \\). Zkouška: \\( x = 2 \\) dá \\( 3 = -3 \\) ✗, platí jen \\( x = 9 \\)." },
        ],
        cards: [
          ["Diskriminant", "D = b² − 4ac"],
          ["Vzorec pro kořeny", "x₁,₂ = (−b ± √D) / (2a)"],
          ["D < 0", "Žádný reálný kořen."],
          ["Vietovy vzorce (x² + px + q = 0)", "x₁ + x₂ = −p, x₁ · x₂ = q"],
          ["Rozklad kvadratického trojčlenu", "a(x − x₁)(x − x₂)"],
          ["x² − 5x + 6 < 0 – kde hledat řešení?", "Mezi kořeny (parabola nahoru je záporná mezi nimi): (2; 3)"],
          ["Rovnice s odmocninou", "Umocnění není ekvivalentní úprava → povinná zkouška."],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Funkce – lineární, kvadratická, nepřímá úměrnost",
        description: "Definiční obor, obor hodnot, graf, průsečíky, vlastnosti funkcí",
        difficulty: 3,
        note: `# Funkce

## Základní pojmy
- **Definiční obor** \\( D(f) \\): pro která \\( x \\) funkce existuje (jmenovatel ≠ 0, pod sudou odmocninou ≥ 0, v logaritmu > 0).
- **Obor hodnot** \\( H(f) \\): jaké hodnoty \\( y \\) nabývá.
- Průsečík s osou y: dosadím \\( x = 0 \\). S osou x: řeším \\( f(x) = 0 \\).

## Lineární funkce \\( y = kx + q \\)
- \\( k \\) = směrnice (\\( k > 0 \\) rostoucí, \\( k < 0 \\) klesající), \\( q \\) = průsečík s osou y.
- Přímka body \\( A, B \\): \\( k = \\frac{y_B - y_A}{x_B - x_A} \\).

## Kvadratická funkce \\( y = ax^2 + bx + c \\)
- Graf = parabola; \\( a > 0 \\) otevřená nahoru (minimum), \\( a < 0 \\) dolů (maximum).
- Vrchol: \\( x_V = -\\frac{b}{2a} \\), \\( y_V = f(x_V) \\).
- Vrcholový tvar: \\( y = a(x - m)^2 + n \\), vrchol \\( [m; n] \\).

## Nepřímá úměrnost \\( y = \\frac{k}{x} \\)
Graf = hyperbola, \\( D(f) = \\mathbb{R} \\setminus \\{0\\} \\). Lineární lomená \\( y = \\frac{k}{x - m} + n \\) má asymptoty \\( x = m \\), \\( y = n \\).

## Vlastnosti
Rostoucí/klesající, sudá (\\( f(-x) = f(x) \\), souměrná podle osy y), lichá (\\( f(-x) = -f(x) \\), souměrná podle počátku), omezená, prostá.`,
        questions: [
          { kind: "numeric", prompt: "Lineární funkce prochází body A[1; 3] a B[4; 9]. Urči směrnici k.", answer: 2, explain: "\\( k = \\frac{9-3}{4-1} = 2 \\)." },
          { kind: "numeric", prompt: "Funkce y = 2x − 6 protíná osu x v bodě [x; 0]. Urči x.", answer: 3, explain: "\\( 2x - 6 = 0 \\Rightarrow x = 3 \\)." },
          { kind: "numeric", prompt: "x-ová souřadnice vrcholu paraboly y = x² − 6x + 5?", answer: 3, explain: "\\( x_V = -\\frac{-6}{2} = 3 \\)." },
          { kind: "numeric", prompt: "Nejmenší hodnota funkce y = x² − 6x + 5?", answer: -4, explain: "\\( f(3) = 9 - 18 + 5 = -4 \\)." },
          { kind: "choice", prompt: "Definiční obor funkce y = √(4 − x):", options: ["x ≥ 4", "x ≤ 4", "x > 4", "všechna reálná x"], correct: 1, explain: "\\( 4 - x \\ge 0 \\Rightarrow x \\le 4 \\)." },
          { kind: "choice", prompt: "Která funkce je sudá?", options: ["y = x³", "y = x + 1", "y = x² − 3", "y = 2x"], correct: 2, explain: "\\( (-x)^2 - 3 = x^2 - 3 \\) – graf souměrný podle osy y." },
          { kind: "choice", prompt: "Asymptoty grafu y = 3/(x − 2) + 1:", options: ["x = 2, y = 1", "x = −2, y = 1", "x = 2, y = 3", "x = 1, y = 2"], correct: 0, explain: "Posun hyperboly o 2 doprava a o 1 nahoru." },
          { kind: "choice", prompt: "Funkce y = −2x + 7 je:", options: ["rostoucí", "klesající", "konstantní", "sudá"], correct: 1, explain: "Směrnice \\( k = -2 < 0 \\)." },
        ],
        cards: [
          ["Směrnice přímky přes A, B", "k = (y_B − y_A) / (x_B − x_A)"],
          ["Vrchol paraboly y = ax² + bx + c", "x_V = −b / (2a), y_V = f(x_V)"],
          ["Vrcholový tvar paraboly", "y = a(x − m)² + n, vrchol [m; n]"],
          ["Sudá funkce", "f(−x) = f(x), graf souměrný podle osy y"],
          ["Lichá funkce", "f(−x) = −f(x), graf souměrný podle počátku"],
          ["Definiční obor – na co si dát pozor", "jmenovatel ≠ 0, sudá odmocnina ≥ 0, logaritmus > 0"],
          ["y = k/(x − m) + n – asymptoty", "x = m a y = n"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Exponenciální a logaritmické funkce a rovnice",
        description: "Exponenciála, logaritmus, pravidla, exponenciální a logaritmické rovnice",
        difficulty: 4,
        note: `# Exponenciální a logaritmické funkce

## Exponenciální funkce \\( y = a^x \\) (\\( a > 0, a \\neq 1 \\))
- \\( a > 1 \\) rostoucí, \\( 0 < a < 1 \\) klesající. Vždy prochází bodem \\( [0; 1] \\), \\( H(f) = (0; \\infty) \\).

## Logaritmus
$$\\log_a x = y \\iff a^y = x \\qquad (x > 0)$$
- \\( \\log x = \\log_{10} x \\), \\( \\ln x = \\log_e x \\).
- \\( \\log_a 1 = 0,\\ \\log_a a = 1 \\).

## Pravidla
$$\\log_a (xy) = \\log_a x + \\log_a y \\qquad \\log_a \\frac{x}{y} = \\log_a x - \\log_a y$$
$$\\log_a x^n = n \\log_a x \\qquad \\log_a x = \\frac{\\log x}{\\log a}$$

## Exponenciální rovnice
- Převést na **stejný základ**: \\( 4^x = 32 \\Rightarrow 2^{2x} = 2^5 \\Rightarrow x = \\frac{5}{2} \\).
- Jinak zlogaritmovat: \\( 3^x = 7 \\Rightarrow x = \\frac{\\log 7}{\\log 3} \\).
- Substituce: \\( 4^x - 3 \\cdot 2^x - 4 = 0 \\), \\( t = 2^x > 0 \\).

## Logaritmické rovnice
Podmínky (argument > 0), převést na \\( \\log_a (\\ldots) = \\log_a (\\ldots) \\) nebo podle definice, **zkouška**.`,
        questions: [
          { kind: "numeric", prompt: "Vypočítej log₂ 32.", answer: 5, explain: "\\( 2^5 = 32 \\)." },
          { kind: "numeric", prompt: "Vypočítej log₃ (1/9).", answer: -2, explain: "\\( 3^{-2} = \\frac{1}{9} \\)." },
          { kind: "numeric", prompt: "Vypočítej log 4 + log 25.", answer: 2, explain: "\\( \\log (4 \\cdot 25) = \\log 100 = 2 \\)." },
          { kind: "numeric", prompt: "Vyřeš: 2^(x + 1) = 16", answer: 3, explain: "\\( 2^{x+1} = 2^4 \\Rightarrow x = 3 \\)." },
          { kind: "numeric", prompt: "Vyřeš: 9^x = 27  (desetinným číslem)", answer: 1.5, tolerance: 0.001, explain: "\\( 3^{2x} = 3^3 \\Rightarrow x = 1{,}5 \\)." },
          { kind: "numeric", prompt: "Vyřeš: log₂ (x − 3) = 3", answer: 11, explain: "\\( x - 3 = 2^3 = 8 \\Rightarrow x = 11 \\) (podmínka \\( x > 3 \\) splněna)." },
          { kind: "numeric", prompt: "Vyřeš: 4^x − 3·2^x − 4 = 0", answer: 2, explain: "\\( t = 2^x \\): \\( t^2 - 3t - 4 = 0 \\Rightarrow t = 4 \\) (\\( t = -1 \\) nevyhovuje, \\( 2^x > 0 \\)) → \\( x = 2 \\)." },
          { kind: "choice", prompt: "Definiční obor funkce y = log (x + 2):", options: ["x > −2", "x ≥ −2", "x > 2", "x ≠ −2"], correct: 0, explain: "Argument logaritmu musí být kladný." },
          { kind: "choice", prompt: "Funkce y = (1/2)^x je:", options: ["rostoucí", "klesající", "sudá", "nemá průsečík s osou y"], correct: 1, explain: "Základ mezi 0 a 1 → klesající, prochází [0; 1]." },
        ],
        cards: [
          ["Definice logaritmu", "logₐ x = y ⇔ aʸ = x (x > 0, a > 0, a ≠ 1)"],
          ["logₐ (x · y) = ?", "logₐ x + logₐ y"],
          ["logₐ (x / y) = ?", "logₐ x − logₐ y"],
          ["logₐ xⁿ = ?", "n · logₐ x"],
          ["Převod základu logaritmu", "logₐ x = log x / log a"],
          ["Bod, kterým prochází každá y = aˣ", "[0; 1]"],
          ["Bod, kterým prochází každá y = logₐ x", "[1; 0]"],
          ["Exponenciální rovnice – první krok", "Převést obě strany na stejný základ, jinak zlogaritmovat."],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Goniometrie a trigonometrie",
        description: "Pravoúhlý trojúhelník, jednotková kružnice, sinová a kosinová věta",
        difficulty: 4,
        note: `# Goniometrie a trigonometrie

## Pravoúhlý trojúhelník
$$\\sin \\alpha = \\frac{\\text{protilehlá}}{\\text{přepona}} \\quad \\cos \\alpha = \\frac{\\text{přilehlá}}{\\text{přepona}} \\quad \\text{tg}\\, \\alpha = \\frac{\\text{protilehlá}}{\\text{přilehlá}}$$

## Důležité hodnoty
| úhel | 0° | 30° | 45° | 60° | 90° |
| --- | --- | --- | --- | --- | --- |
| sin | 0 | 1/2 | √2/2 | √3/2 | 1 |
| cos | 1 | √3/2 | √2/2 | 1/2 | 0 |
| tg | 0 | √3/3 | 1 | √3 | — |

## Oblouková míra
\\( 180° = \\pi \\) rad, tedy \\( 1° = \\frac{\\pi}{180} \\) rad.

## Vztahy
\\( \\sin^2 x + \\cos^2 x = 1 \\), \\( \\text{tg}\\, x = \\frac{\\sin x}{\\cos x} \\), \\( \\sin 2x = 2 \\sin x \\cos x \\), \\( \\cos 2x = \\cos^2 x - \\sin^2 x \\).

## Obecný trojúhelník
- **Sinová věta:** \\( \\frac{a}{\\sin \\alpha} = \\frac{b}{\\sin \\beta} = \\frac{c}{\\sin \\gamma} \\) – známe stranu a dva úhly / dvě strany a úhel proti jedné z nich.
- **Kosinová věta:** \\( c^2 = a^2 + b^2 - 2ab \\cos \\gamma \\) – známe dvě strany a úhel mezi nimi / tři strany.
- Obsah: \\( S = \\frac{1}{2} ab \\sin \\gamma \\).

## Znaménka v kvadrantech
I: vše +, II: jen sin +, III: jen tg +, IV: jen cos +.`,
        questions: [
          { kind: "numeric", prompt: "V pravoúhlém trojúhelníku je přepona 10 cm a úhel α = 30°. Jak dlouhá je odvěsna protilehlá k α (cm)?", answer: 5, explain: "\\( a = 10 \\cdot \\sin 30° = 5 \\) cm." },
          { kind: "choice", prompt: "Kolik je cos 60°?", options: ["1/2", "√3/2", "√2/2", "1"], correct: 0 },
          { kind: "choice", prompt: "Převeď 135° na radiány.", options: ["π/4", "3π/4", "3π/2", "5π/4"], correct: 1, explain: "\\( 135 \\cdot \\frac{\\pi}{180} = \\frac{3\\pi}{4} \\)." },
          { kind: "numeric", prompt: "Žebřík dlouhý 5 m je opřený o zeď pod úhlem 60° se zemí. Jak daleko od zdi je jeho pata (m)?", answer: 2.5, tolerance: 0.01, explain: "Přilehlá odvěsna: \\( 5 \\cdot \\cos 60° = 2{,}5 \\) m." },
          { kind: "numeric", prompt: "Trojúhelník: a = 5, b = 8, γ = 60°. Urči c.", answer: 7, explain: "\\( c^2 = 25 + 64 - 2 \\cdot 5 \\cdot 8 \\cdot \\frac{1}{2} = 49 \\Rightarrow c = 7 \\)." },
          { kind: "numeric", prompt: "Obsah trojúhelníku se stranami a = 6, b = 10 a úhlem γ = 30° mezi nimi?", answer: 15, explain: "\\( S = \\frac{1}{2} \\cdot 6 \\cdot 10 \\cdot \\frac{1}{2} = 15 \\)." },
          { kind: "choice", prompt: "V kterém kvadrantu je sin x > 0 a cos x < 0?", options: ["I.", "II.", "III.", "IV."], correct: 1 },
          { kind: "numeric", prompt: "Pokud sin x = 0,6 a x je ostrý úhel, kolik je cos x?", answer: 0.8, tolerance: 0.001, explain: "\\( \\cos x = \\sqrt{1 - 0{,}36} = 0{,}8 \\)." },
        ],
        cards: [
          ["sin α v pravoúhlém △", "protilehlá / přepona"],
          ["cos α v pravoúhlém △", "přilehlá / přepona"],
          ["tg α v pravoúhlém △", "protilehlá / přilehlá"],
          ["sin 30°, sin 45°, sin 60°", "1/2, √2/2, √3/2"],
          ["Sinová věta", "a / sin α = b / sin β = c / sin γ"],
          ["Kosinová věta", "c² = a² + b² − 2ab · cos γ"],
          ["Obsah △ ze dvou stran a úhlu", "S = ½ · a · b · sin γ"],
          ["sin² x + cos² x = ?", "1"],
          ["Stupně → radiány", "násobím π/180 (180° = π)"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Planimetrie",
        description: "Trojúhelníky, čtyřúhelníky, kruh, Pythagorova věta, Euklidovy věty, podobnost",
        difficulty: 3,
        note: `# Planimetrie

## Trojúhelník
- Součet úhlů 180°. Trojúhelníková nerovnost: \\( a + b > c \\).
- Obsah \\( S = \\frac{a \\cdot v_a}{2} \\). Těžnice se protínají v těžišti (dělí je v poměru 2 : 1).
- **Pythagorova věta:** \\( c^2 = a^2 + b^2 \\) (\\( c \\) = přepona).
- **Euklidovy věty:** \\( v^2 = c_a \\cdot c_b \\), \\( a^2 = c \\cdot c_a \\).
- Rovnostranný: \\( v = \\frac{a\\sqrt{3}}{2} \\), \\( S = \\frac{a^2 \\sqrt{3}}{4} \\).

## Čtyřúhelníky
| útvar | obvod | obsah |
| --- | --- | --- |
| čtverec | \\( 4a \\) | \\( a^2 \\) |
| obdélník | \\( 2(a+b) \\) | \\( ab \\) |
| rovnoběžník | \\( 2(a+b) \\) | \\( a \\cdot v_a \\) |
| kosočtverec | \\( 4a \\) | \\( \\frac{u_1 u_2}{2} \\) |
| lichoběžník | součet stran | \\( \\frac{(a+c)v}{2} \\) |

Úhlopříčka čtverce \\( a\\sqrt{2} \\), obdélníku \\( \\sqrt{a^2 + b^2} \\).

## Kruh
\\( o = 2\\pi r \\), \\( S = \\pi r^2 \\). Kruhová výseč s úhlem \\( \\alpha \\): \\( S = \\pi r^2 \\cdot \\frac{\\alpha}{360°} \\), oblouk \\( l = 2\\pi r \\cdot \\frac{\\alpha}{360°} \\).
- **Thaletova věta:** úhel nad průměrem je pravý.
- Obvodový úhel = polovina středového nad stejným obloukem.

## Mnohoúhelníky a podobnost
- Součet vnitřních úhlů n-úhelníku: \\( (n - 2) \\cdot 180° \\).
- Podobnost s koeficientem \\( k \\): délky × \\( k \\), **obsahy × \\( k^2 \\)**.`,
        questions: [
          { kind: "numeric", prompt: "Odvěsny pravoúhlého trojúhelníku mají 9 cm a 12 cm. Jak dlouhá je přepona (cm)?", answer: 15, explain: "\\( \\sqrt{81 + 144} = \\sqrt{225} = 15 \\)." },
          { kind: "numeric", prompt: "Obsah lichoběžníku se základnami 10 cm a 6 cm a výškou 4 cm (cm²)?", answer: 32, explain: "\\( \\frac{(10 + 6) \\cdot 4}{2} = 32 \\)." },
          { kind: "numeric", prompt: "Kruh má průměr 10 cm. Jeho obsah v cm² (zaokrouhli na celé)?", answer: 79, tolerance: 0.5, explain: "\\( \\pi \\cdot 5^2 \\approx 78{,}54 \\approx 79 \\) cm²." },
          { kind: "numeric", prompt: "Součet vnitřních úhlů šestiúhelníku (ve stupních)?", answer: 720, explain: "\\( (6 - 2) \\cdot 180° = 720° \\)." },
          { kind: "numeric", prompt: "Obdélník má strany 2 a 3. Podobný obdélník má dvojnásobné rozměry. Kolikrát větší má obsah?", answer: 4, explain: "Obsah se mění s \\( k^2 = 2^2 = 4 \\)." },
          { kind: "numeric", prompt: "Kosočtverec má úhlopříčky 8 cm a 6 cm. Jakou má stranu (cm)?", answer: 5, explain: "Úhlopříčky se půlí kolmo: \\( \\sqrt{4^2 + 3^2} = 5 \\)." },
          { kind: "choice", prompt: "Velikost úhlu nad průměrem kružnice (Thaletova věta):", options: ["45°", "60°", "90°", "180°"], correct: 2 },
          { kind: "choice", prompt: "Mohou mít strany trojúhelníku délky 3, 4 a 8?", options: ["ano", "ne – 3 + 4 < 8", "ano, je pravoúhlý", "jen jako rovnoramenný"], correct: 1, explain: "Trojúhelníková nerovnost: součet dvou stran musí být větší než třetí." },
          { kind: "numeric", prompt: "Výseč kruhu s poloměrem 6 cm a středovým úhlem 60°: obsah v cm² (na 2 desetinná místa)?", answer: 18.85, tolerance: 0.01, explain: "\\( \\pi \\cdot 36 \\cdot \\frac{60}{360} = 6\\pi \\approx 18{,}85 \\)." },
        ],
        cards: [
          ["Pythagorova věta", "c² = a² + b² (c = přepona)"],
          ["Euklidova věta o výšce", "v² = c_a · c_b"],
          ["Euklidova věta o odvěsně", "a² = c · c_a"],
          ["Obsah lichoběžníku", "S = (a + c) · v / 2"],
          ["Obsah kosočtverce z úhlopříček", "S = u₁ · u₂ / 2"],
          ["Obvod a obsah kruhu", "o = 2πr, S = πr²"],
          ["Výška rovnostranného △", "v = a√3 / 2"],
          ["Součet vnitřních úhlů n-úhelníku", "(n − 2) · 180°"],
          ["Podobnost s koeficientem k – obsah", "obsah se násobí k²"],
          ["Thaletova věta", "Úhel nad průměrem kružnice je pravý."],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Stereometrie",
        description: "Objemy a povrchy těles: hranol, válec, jehlan, kužel, koule",
        difficulty: 3,
        note: `# Stereometrie

| těleso | objem | povrch |
| --- | --- | --- |
| krychle | \\( a^3 \\) | \\( 6a^2 \\) |
| kvádr | \\( abc \\) | \\( 2(ab + bc + ac) \\) |
| hranol | \\( S_p \\cdot v \\) | \\( 2S_p + S_{pl} \\) |
| válec | \\( \\pi r^2 v \\) | \\( 2\\pi r^2 + 2\\pi r v \\) |
| jehlan | \\( \\frac{1}{3} S_p v \\) | \\( S_p + S_{pl} \\) |
| kužel | \\( \\frac{1}{3} \\pi r^2 v \\) | \\( \\pi r^2 + \\pi r s \\) |
| koule | \\( \\frac{4}{3} \\pi r^3 \\) | \\( 4\\pi r^2 \\) |

- \\( S_p \\) = obsah podstavy, \\( S_{pl} \\) = obsah pláště, \\( s \\) = strana kužele: \\( s = \\sqrt{r^2 + v^2} \\).
- Tělesová úhlopříčka kvádru: \\( u = \\sqrt{a^2 + b^2 + c^2} \\), krychle \\( a\\sqrt{3} \\).
- Jehlan/kužel = **třetina** hranolu/válce se stejnou podstavou a výškou.

## Jednotky
1 dm³ = 1 litr, 1 m³ = 1 000 l, 1 cm³ = 1 ml. Při převodu objemu ×1000 na každý krok (mm³ → cm³ → dm³ → m³).

> **Podobná tělesa** s koeficientem \\( k \\): povrch × \\( k^2 \\), objem × \\( k^3 \\).`,
        questions: [
          { kind: "numeric", prompt: "Kvádr 3 cm × 4 cm × 12 cm: délka tělesové úhlopříčky (cm)?", answer: 13, explain: "\\( \\sqrt{9 + 16 + 144} = \\sqrt{169} = 13 \\)." },
          { kind: "numeric", prompt: "Válec r = 3 cm, v = 10 cm. Objem v cm³ (zaokrouhli na celé)?", answer: 283, tolerance: 0.5, explain: "\\( \\pi \\cdot 9 \\cdot 10 = 90\\pi \\approx 282{,}7 \\)." },
          { kind: "numeric", prompt: "Kolik litrů se vejde do akvária 50 cm × 30 cm × 40 cm?", answer: 60, explain: "\\( 5 \\cdot 3 \\cdot 4 = 60 \\) dm³ = 60 l." },
          { kind: "numeric", prompt: "Pravidelný čtyřboký jehlan: podstavná hrana 6 cm, výška 5 cm. Objem (cm³)?", answer: 60, explain: "\\( \\frac{1}{3} \\cdot 36 \\cdot 5 = 60 \\)." },
          { kind: "numeric", prompt: "Kužel r = 6 cm, v = 8 cm. Délka strany s (cm)?", answer: 10, explain: "\\( \\sqrt{36 + 64} = 10 \\)." },
          { kind: "numeric", prompt: "Koule má poloměr 3 cm. Povrch v cm² (na 2 desetinná místa)?", answer: 113.1, tolerance: 0.01, explain: "\\( 4\\pi \\cdot 9 = 36\\pi \\approx 113{,}10 \\)." },
          { kind: "numeric", prompt: "Hranu krychle zdvojnásobíme. Kolikrát se zvětší objem?", answer: 8, explain: "\\( k^3 = 2^3 = 8 \\)." },
          { kind: "numeric", prompt: "Povrch krychle s hranou 5 cm (cm²)?", answer: 150, explain: "\\( 6 \\cdot 25 = 150 \\)." },
          { kind: "choice", prompt: "Kužel a válec mají stejnou podstavu i výšku. Objem kužele je:", options: ["stejný", "poloviční", "třetinový", "dvojnásobný"], correct: 2 },
        ],
        cards: [
          ["Objem válce", "V = πr²v"],
          ["Povrch válce", "S = 2πr² + 2πrv = 2πr(r + v)"],
          ["Objem kužele", "V = ⅓πr²v"],
          ["Povrch kužele", "S = πr² + πrs, s = √(r² + v²)"],
          ["Objem koule", "V = (4/3)πr³"],
          ["Povrch koule", "S = 4πr²"],
          ["Objem jehlanu", "V = ⅓ · S_p · v"],
          ["Tělesová úhlopříčka kvádru", "u = √(a² + b² + c²)"],
          ["1 dm³ = ?", "1 litr (1 m³ = 1000 l)"],
          ["Podobná tělesa – objem", "násobí se k³"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Analytická geometrie",
        description: "Vektory, vzdálenost bodů, střed úsečky, rovnice přímky, vzájemná poloha",
        difficulty: 4,
        note: `# Analytická geometrie v rovině

## Body a vektory
- Vzdálenost: \\( |AB| = \\sqrt{(x_B - x_A)^2 + (y_B - y_A)^2} \\).
- Střed úsečky: \\( S = \\left[ \\frac{x_A + x_B}{2}; \\frac{y_A + y_B}{2} \\right] \\).
- Vektor \\( \\vec{AB} = B - A \\), velikost \\( |\\vec{u}| = \\sqrt{u_1^2 + u_2^2} \\).
- Skalární součin: \\( \\vec{u} \\cdot \\vec{v} = u_1 v_1 + u_2 v_2 \\); **kolmé** ⇔ \\( \\vec{u} \\cdot \\vec{v} = 0 \\).
- Úhel vektorů: \\( \\cos \\varphi = \\frac{\\vec{u} \\cdot \\vec{v}}{|\\vec{u}| |\\vec{v}|} \\).

## Přímka
- **Parametrická:** \\( X = A + t \\vec{u} \\) (\\( \\vec{u} \\) = směrový vektor).
- **Obecná:** \\( ax + by + c = 0 \\), normálový vektor \\( \\vec{n} = (a; b) \\) je kolmý k přímce.
- **Směrnicová:** \\( y = kx + q \\).
- Převod: směrový \\( (u_1; u_2) \\) → normálový \\( (-u_2; u_1) \\).

## Vzájemná poloha přímek
Rovnoběžné (normálové vektory jsou násobky), totožné, různoběžné (průsečík = řešení soustavy). Kolmé: \\( \\vec{n}_1 \\cdot \\vec{n}_2 = 0 \\).

## Vzdálenost bodu od přímky
$$d = \\frac{|a x_0 + b y_0 + c|}{\\sqrt{a^2 + b^2}}$$`,
        questions: [
          { kind: "numeric", prompt: "Vzdálenost bodů A[1; 2] a B[7; 10]?", answer: 10, explain: "\\( \\sqrt{6^2 + 8^2} = 10 \\)." },
          { kind: "choice", prompt: "Střed úsečky AB, A[−2; 5], B[4; 1]:", options: ["[1; 3]", "[3; 2]", "[2; 6]", "[1; −2]"], correct: 0, explain: "\\( \\left[ \\frac{-2+4}{2}; \\frac{5+1}{2} \\right] = [1; 3] \\)." },
          { kind: "numeric", prompt: "Velikost vektoru u = (5; −12)?", answer: 13, explain: "\\( \\sqrt{25 + 144} = 13 \\)." },
          { kind: "numeric", prompt: "Skalární součin vektorů u = (3; 4) a v = (2; −1)?", answer: 2, explain: "\\( 3 \\cdot 2 + 4 \\cdot (-1) = 2 \\)." },
          { kind: "numeric", prompt: "Pro jaké k jsou vektory (2; k) a (3; −6) kolmé?", answer: 1, explain: "\\( 6 - 6k = 0 \\Rightarrow k = 1 \\)." },
          { kind: "choice", prompt: "Normálový vektor přímky 3x − 2y + 5 = 0:", options: ["(3; −2)", "(2; 3)", "(−2; 3)", "(3; 5)"], correct: 0, explain: "Koeficienty u x a y." },
          { kind: "numeric", prompt: "Vzdálenost bodu M[3; 4] od přímky 3x + 4y − 5 = 0?", answer: 4, explain: "\\( \\frac{|9 + 16 - 5|}{\\sqrt{9 + 16}} = \\frac{20}{5} = 4 \\)." },
          { kind: "choice", prompt: "Přímky 2x + y − 3 = 0 a 4x + 2y + 1 = 0 jsou:", options: ["různoběžné", "rovnoběžné různé", "totožné", "kolmé"], correct: 1, explain: "Normálové vektory (2; 1) a (4; 2) jsou násobky, ale rovnice ne." },
          { kind: "choice", prompt: "Směrnicový tvar přímky přes A[0; −1] a B[2; 3]:", options: ["y = 2x − 1", "y = x − 1", "y = 2x + 3", "y = −2x − 1"], correct: 0, explain: "\\( k = \\frac{3 - (-1)}{2 - 0} = 2,\\ q = -1 \\)." },
        ],
        cards: [
          ["Vzdálenost bodů A, B", "√((x_B − x_A)² + (y_B − y_A)²)"],
          ["Střed úsečky", "[(x_A + x_B)/2; (y_A + y_B)/2]"],
          ["Skalární součin", "u · v = u₁v₁ + u₂v₂"],
          ["Kdy jsou vektory kolmé?", "Když je jejich skalární součin 0."],
          ["Obecná rovnice přímky", "ax + by + c = 0, normálový vektor (a; b)"],
          ["Směrový → normálový vektor", "(u₁; u₂) → (−u₂; u₁)"],
          ["Vzdálenost bodu od přímky", "|ax₀ + by₀ + c| / √(a² + b²)"],
          ["Parametrická rovnice přímky", "X = A + t·u, t ∈ ℝ"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Posloupnosti a řady",
        description: "Aritmetická a geometrická posloupnost, součty, využití",
        difficulty: 3,
        note: `# Posloupnosti

## Aritmetická (stálý **rozdíl** \\( d \\))
$$a_n = a_1 + (n - 1)d \\qquad s_n = \\frac{n(a_1 + a_n)}{2}$$
\\( a_r = a_s + (r - s)d \\). Např. 3, 7, 11, 15, … (\\( d = 4 \\)).

## Geometrická (stálý **kvocient** \\( q \\))
$$a_n = a_1 \\cdot q^{n - 1} \\qquad s_n = a_1 \\cdot \\frac{q^n - 1}{q - 1}\\ (q \\neq 1)$$
Např. 2, 6, 18, 54, … (\\( q = 3 \\)).

## Nekonečná geometrická řada
Pro \\( |q| < 1 \\): \\( s = \\frac{a_1}{1 - q} \\). Např. \\( 0{,}\\overline{3} = \\frac{0{,}3}{1 - 0{,}1} = \\frac{1}{3} \\).

## Jak poznat typ
- Odečítám sousední členy → stejný rozdíl = aritmetická.
- Dělím sousední členy → stejný podíl = geometrická (úroky, růst populace, polo-rozpad).

## Posloupnost zadaná vzorcem
\\( a_n = 2n + 1 \\) → dosadím \\( n = 1, 2, 3 \\ldots \\). Rekurentně: \\( a_{n+1} = a_n + 3 \\).`,
        questions: [
          { kind: "numeric", prompt: "Aritmetická posloupnost: a₁ = 5, d = 3. Urči a₂₀.", answer: 62, explain: "\\( 5 + 19 \\cdot 3 = 62 \\)." },
          { kind: "numeric", prompt: "Součet prvních 100 přirozených čísel (1 + 2 + … + 100)?", answer: 5050, explain: "\\( \\frac{100 \\cdot (1 + 100)}{2} = 5050 \\)." },
          { kind: "numeric", prompt: "Aritmetická posloupnost: a₃ = 10, a₇ = 22. Urči d.", answer: 3, explain: "\\( a_7 = a_3 + 4d \\Rightarrow 12 = 4d \\Rightarrow d = 3 \\)." },
          { kind: "numeric", prompt: "Geometrická posloupnost: a₁ = 3, q = 2. Urči a₆.", answer: 96, explain: "\\( 3 \\cdot 2^5 = 96 \\)." },
          { kind: "numeric", prompt: "Součet prvních 5 členů geometrické posloupnosti 1, 3, 9, …?", answer: 121, explain: "\\( \\frac{3^5 - 1}{3 - 1} = \\frac{242}{2} = 121 \\)." },
          { kind: "numeric", prompt: "Součet nekonečné řady 8 + 4 + 2 + 1 + …?", answer: 16, explain: "\\( \\frac{8}{1 - 0{,}5} = 16 \\)." },
          { kind: "choice", prompt: "Posloupnost 2; −6; 18; −54; … je:", options: ["aritmetická, d = −8", "geometrická, q = −3", "geometrická, q = 3", "ani jedna"], correct: 1 },
          { kind: "numeric", prompt: "V hledišti je v 1. řadě 20 sedadel, v každé další o 2 víc. Kolik sedadel je celkem ve 15 řadách?", answer: 510, explain: "\\( a_{15} = 20 + 14 \\cdot 2 = 48 \\), \\( s_{15} = \\frac{15(20 + 48)}{2} = 510 \\)." },
        ],
        cards: [
          ["n-tý člen aritmetické posloupnosti", "aₙ = a₁ + (n − 1)·d"],
          ["Součet aritmetické posloupnosti", "sₙ = n(a₁ + aₙ)/2"],
          ["n-tý člen geometrické posloupnosti", "aₙ = a₁ · qⁿ⁻¹"],
          ["Součet geometrické posloupnosti", "sₙ = a₁ · (qⁿ − 1)/(q − 1)"],
          ["Nekonečná geometrická řada (|q| < 1)", "s = a₁ / (1 − q)"],
          ["Vztah mezi libovolnými členy aritm. posl.", "aᵣ = aₛ + (r − s)·d"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Kombinatorika",
        description: "Pravidlo součinu, permutace, variace, kombinace, faktoriál",
        difficulty: 3,
        note: `# Kombinatorika

## Rozhodovací otázky
1. **Záleží na pořadí?** Ano → permutace/variace. Ne → kombinace.
2. **Mohou se prvky opakovat?**
3. Vybírám **všechny** prvky (permutace), nebo jen **některé** (variace/kombinace)?

## Vzorce
| | bez opakování | s opakováním |
| --- | --- | --- |
| permutace (všech \\( n \\)) | \\( n! \\) | \\( \\frac{n!}{k_1! k_2! \\cdots} \\) |
| variace (\\( k \\) z \\( n \\), pořadí ano) | \\( \\frac{n!}{(n-k)!} \\) | \\( n^k \\) |
| kombinace (\\( k \\) z \\( n \\), pořadí ne) | \\( \\binom{n}{k} = \\frac{n!}{k!(n-k)!} \\) | \\( \\binom{n+k-1}{k} \\) |

## Užitečné
- **Pravidlo součinu:** 3 trička a 4 kalhoty → \\( 3 \\cdot 4 = 12 \\) oblečení.
- **Pravidlo součtu:** buď jedno, nebo druhé (disjunktní) → sčítám.
- \\( 0! = 1 \\), \\( \\binom{n}{0} = \\binom{n}{n} = 1 \\), \\( \\binom{n}{k} = \\binom{n}{n-k} \\).
- Počet podání rukou mezi \\( n \\) lidmi: \\( \\binom{n}{2} \\).
- Počet úhlopříček n-úhelníku: \\( \\frac{n(n-3)}{2} \\).`,
        questions: [
          { kind: "numeric", prompt: "Kolika způsoby lze seřadit 5 knih na poličce?", answer: 120, explain: "\\( 5! = 120 \\)." },
          { kind: "numeric", prompt: "Ze 10 běžců se rozdělují medaile (zlatá, stříbrná, bronzová). Kolik je možností?", answer: 720, explain: "Variace: \\( 10 \\cdot 9 \\cdot 8 = 720 \\)." },
          { kind: "numeric", prompt: "Kolika způsoby lze vybrat 3 členy výboru z 10 lidí?", answer: 120, explain: "\\( \\binom{10}{3} = 120 \\) – na pořadí nezáleží." },
          { kind: "numeric", prompt: "Kolik je čtyřmístných PIN kódů z číslic 0–9 (mohou se opakovat)?", answer: 10000, explain: "\\( 10^4 = 10\\,000 \\)." },
          { kind: "numeric", prompt: "Na schůzce je 8 lidí a každý si podá ruku s každým. Kolik podání?", answer: 28, explain: "\\( \\binom{8}{2} = 28 \\)." },
          { kind: "numeric", prompt: "Kolik různých „slov“ vznikne přeházením písmen slova MAMA?", answer: 6, explain: "\\( \\frac{4!}{2! \\cdot 2!} = 6 \\)." },
          { kind: "numeric", prompt: "Kolik úhlopříček má osmiúhelník?", answer: 20, explain: "\\( \\frac{8 \\cdot 5}{2} = 20 \\)." },
          { kind: "numeric", prompt: "Kolik trojmístných čísel lze sestavit z číslic 1, 2, 3, 4, 5, když se číslice neopakují?", answer: 60, explain: "\\( 5 \\cdot 4 \\cdot 3 = 60 \\)." },
          { kind: "choice", prompt: "Losování 6 čísel ze 49 (na pořadí nezáleží) je:", options: ["variace", "permutace", "kombinace", "variace s opakováním"], correct: 2 },
        ],
        cards: [
          ["Permutace n prvků", "n!"],
          ["Variace k-té třídy z n (bez opakování)", "n! / (n − k)!"],
          ["Variace s opakováním", "nᵏ"],
          ["Kombinace k z n", "C(n,k) = n! / (k!(n − k)!)"],
          ["Permutace s opakováním", "n! / (k₁! · k₂! · …)"],
          ["Kdy kombinace?", "Vybírám část prvků a NEZÁLEŽÍ na pořadí."],
          ["0! = ?", "1"],
          ["Počet úhlopříček n-úhelníku", "n(n − 3)/2"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Pravděpodobnost a statistika",
        description: "Klasická pravděpodobnost, jev opačný, nezávislé jevy, průměr, medián, modus",
        difficulty: 3,
        note: `# Pravděpodobnost a statistika

## Klasická pravděpodobnost
$$P(A) = \\frac{\\text{počet příznivých výsledků}}{\\text{počet všech výsledků}}, \\quad 0 \\le P(A) \\le 1$$
- **Opačný jev:** \\( P(A') = 1 - P(A) \\) – „aspoň jeden“ se počítá nejsnáz přes opačný jev („ani jeden“).
- **Nezávislé jevy:** \\( P(A \\cap B) = P(A) \\cdot P(B) \\).
- **Neslučitelné jevy:** \\( P(A \\cup B) = P(A) + P(B) \\).
- Obecně: \\( P(A \\cup B) = P(A) + P(B) - P(A \\cap B) \\).

## Statistika
- **Aritmetický průměr:** \\( \\bar{x} = \\frac{x_1 + \\cdots + x_n}{n} \\). Vážený: \\( \\frac{\\sum n_i x_i}{\\sum n_i} \\).
- **Medián:** prostřední hodnota **seřazeného** souboru (u sudého počtu průměr dvou prostředních).
- **Modus:** nejčastější hodnota.
- **Rozptyl:** \\( s^2 = \\frac{\\sum (x_i - \\bar{x})^2}{n} \\), **směrodatná odchylka** \\( s = \\sqrt{s^2} \\).
- **Relativní četnost:** \\( \\frac{n_i}{n} \\) (často v %).

> Medián je odolnější vůči extrémním hodnotám než průměr (proto „mediánová mzda“).`,
        questions: [
          { kind: "numeric", prompt: "Hodím kostkou. Jaká je pravděpodobnost, že padne číslo větší než 4? (desetinným číslem, na 3 místa)", answer: 0.333, tolerance: 0.001, explain: "Příznivé 5 a 6: \\( \\frac{2}{6} = \\frac{1}{3} \\approx 0{,}333 \\)." },
          { kind: "numeric", prompt: "Hodím dvěma kostkami. Pravděpodobnost, že součet bude 7? (desetinným číslem, na 3 místa)", answer: 0.167, tolerance: 0.001, explain: "6 příznivých dvojic z 36: \\( \\frac{1}{6} \\approx 0{,}167 \\)." },
          { kind: "numeric", prompt: "Třikrát hodím mincí. Pravděpodobnost, že padne aspoň jednou orel? (desetinným číslem)", answer: 0.875, tolerance: 0.001, explain: "\\( 1 - \\left(\\frac{1}{2}\\right)^3 = \\frac{7}{8} = 0{,}875 \\)." },
          { kind: "numeric", prompt: "V osudí je 5 bílých a 3 černé koule. Táhnu 2 bez vracení. Pravděpodobnost, že obě budou bílé? (na 3 desetinná místa)", answer: 0.357, tolerance: 0.001, explain: "\\( \\frac{5}{8} \\cdot \\frac{4}{7} = \\frac{20}{56} \\approx 0{,}357 \\)." },
          { kind: "numeric", prompt: "Medián souboru 7, 2, 9, 4, 5, 1?", answer: 4.5, tolerance: 0.001, explain: "Seřazeno: 1, 2, 4, 5, 7, 9 → \\( \\frac{4 + 5}{2} = 4{,}5 \\)." },
          { kind: "numeric", prompt: "Známky: 1, 1, 2, 3, 3, 3, 4. Aritmetický průměr? (na 2 desetinná místa)", answer: 2.43, tolerance: 0.01, explain: "\\( \\frac{17}{7} \\approx 2{,}43 \\)." },
          { kind: "numeric", prompt: "Modus souboru 1, 1, 2, 3, 3, 3, 4?", answer: 3 },
          { kind: "numeric", prompt: "Průměr 4 písemek je 2,5. Jakou známku musím dostat z 5. písemky, aby byl celkový průměr 2,4?", answer: 2, explain: "Potřebný součet \\( 5 \\cdot 2{,}4 = 12 \\), mám \\( 4 \\cdot 2{,}5 = 10 \\) → známka 2." },
          { kind: "choice", prompt: "Které tvrzení platí pro opačný jev?", options: ["P(A') = P(A)", "P(A') = 1 − P(A)", "P(A') = 1/P(A)", "P(A') = P(A) − 1"], correct: 1 },
        ],
        cards: [
          ["Klasická pravděpodobnost", "P = příznivé / všechny"],
          ["Opačný jev", "P(A') = 1 − P(A)"],
          ["Nezávislé jevy – oba nastanou", "P(A ∩ B) = P(A) · P(B)"],
          ["„Aspoň jeden“ – jak počítat?", "1 − P(ani jeden)"],
          ["Medián", "Prostřední hodnota seřazeného souboru (u sudého počtu průměr dvou prostředních)."],
          ["Modus", "Nejčastější hodnota."],
          ["Směrodatná odchylka", "Odmocnina z rozptylu: s = √(Σ(xᵢ − x̄)² / n)"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Množiny a výroková logika",
        description: "Množinové operace, intervaly, Vennovy diagramy, výroky a jejich negace",
        difficulty: 2,
        note: `# Množiny a výroková logika

## Množiny
- Průnik \\( A \\cap B \\) (v obou), sjednocení \\( A \\cup B \\) (aspoň v jedné), rozdíl \\( A \\setminus B \\) (v A, ne v B), doplněk \\( A' \\).
- Počet prvků sjednocení: \\( |A \\cup B| = |A| + |B| - |A \\cap B| \\).
- Vennovy diagramy: začínej vyplňovat **od průniku**.

## Výroky
- Výrok = tvrzení, o kterém lze říct, zda je pravdivé.
- Konjunkce \\( A \\wedge B \\) (a zároveň), disjunkce \\( A \\vee B \\) (nebo), implikace \\( A \\Rightarrow B \\) (jestliže, pak – nepravdivá jen když A platí a B ne), ekvivalence \\( A \\Leftrightarrow B \\).

## Negace
| výrok | negace |
| --- | --- |
| \\( A \\wedge B \\) | \\( \\neg A \\vee \\neg B \\) |
| \\( A \\vee B \\) | \\( \\neg A \\wedge \\neg B \\) |
| \\( A \\Rightarrow B \\) | \\( A \\wedge \\neg B \\) |
| „Všichni …“ | „Aspoň jeden ne…“ |
| „Aspoň jeden …“ | „Žádný …“ |
| „Aspoň 3“ | „Nejvýše 2“ |`,
        questions: [
          { kind: "numeric", prompt: "Ve třídě 30 žáků: 18 hraje fotbal, 12 florbal, 5 oba sporty. Kolik žáků nehraje ani jeden?", answer: 5, explain: "\\( |F \\cup B| = 18 + 12 - 5 = 25 \\), tedy \\( 30 - 25 = 5 \\)." },
          { kind: "choice", prompt: "Negace výroku „Všichni žáci napsali test.“", options: ["Žádný žák nenapsal test.", "Aspoň jeden žák nenapsal test.", "Všichni žáci nenapsali test.", "Aspoň jeden žák napsal test."], correct: 1 },
          { kind: "choice", prompt: "Negace výroku „Prší a je zima.“", options: ["Neprší a není zima.", "Neprší nebo není zima.", "Prší nebo je zima.", "Jestliže prší, není zima."], correct: 1, explain: "De Morganovo pravidlo: negace konjunkce je disjunkce negací." },
          { kind: "choice", prompt: "Negace výroku „Mám aspoň 3 sourozence.“", options: ["Mám nejvýše 3 sourozence.", "Mám nejvýše 2 sourozence.", "Mám přesně 2 sourozence.", "Nemám žádného sourozence."], correct: 1 },
          { kind: "choice", prompt: "Kdy je implikace A ⇒ B nepravdivá?", options: ["A neplatí, B platí", "A platí, B neplatí", "obě neplatí", "obě platí"], correct: 1 },
          { kind: "choice", prompt: "A = (1; 5⟩, B = ⟨3; 7). Průnik A ∩ B:", options: ["⟨3; 5⟩", "(1; 7)", "(3; 5)", "(1; 3⟩"], correct: 0 },
        ],
        cards: [
          ["|A ∪ B| = ?", "|A| + |B| − |A ∩ B|"],
          ["Negace „A a zároveň B“", "non A nebo non B"],
          ["Negace „A nebo B“", "non A a zároveň non B"],
          ["Negace implikace A ⇒ B", "A a zároveň non B"],
          ["Negace „Všichni …“", "„Aspoň jeden ne…“"],
          ["Negace „aspoň n“", "„nejvýše n − 1“"],
        ],
      },
      // -------------------------------------------------------------------
      {
        title: "Komplexní čísla",
        description: "Algebraický a goniometrický tvar, operace, absolutní hodnota",
        difficulty: 4,
        note: `# Komplexní čísla

- \\( i^2 = -1 \\). Algebraický tvar \\( z = a + bi \\), \\( a \\) = reálná, \\( b \\) = imaginární část.
- **Komplexně sdružené:** \\( \\bar{z} = a - bi \\). Platí \\( z \\cdot \\bar{z} = a^2 + b^2 \\).
- **Absolutní hodnota:** \\( |z| = \\sqrt{a^2 + b^2} \\) (vzdálenost od počátku v Gaussově rovině).
- **Dělení:** rozšířím zlomek komplexně sdruženým jmenovatelem.
- Mocniny \\( i \\): \\( i, -1, -i, 1 \\) – opakují se po 4.

## Goniometrický tvar
\\( z = |z| (\\cos \\varphi + i \\sin \\varphi) \\). Moivreova věta: \\( z^n = |z|^n (\\cos n\\varphi + i \\sin n\\varphi) \\).

## Kvadratická rovnice se záporným D
\\( x^2 + 2x + 5 = 0 \\): \\( D = -16 \\), \\( x = \\frac{-2 \\pm 4i}{2} = -1 \\pm 2i \\).`,
        questions: [
          { kind: "numeric", prompt: "Absolutní hodnota čísla z = 3 − 4i?", answer: 5, explain: "\\( \\sqrt{9 + 16} = 5 \\)." },
          { kind: "choice", prompt: "(2 + 3i)(1 − i) = ?", options: ["2 − 3i", "5 + i", "−1 + i", "5 − i"], correct: 1, explain: "\\( 2 - 2i + 3i - 3i^2 = 2 + i + 3 = 5 + i \\)." },
          { kind: "choice", prompt: "Kolik je i²⁰²⁷?", options: ["1", "i", "−1", "−i"], correct: 3, explain: "\\( 2027 = 4 \\cdot 506 + 3 \\), \\( i^3 = -i \\)." },
          { kind: "choice", prompt: "Kořeny rovnice x² + 4 = 0:", options: ["±2", "±2i", "±4i", "nemá kořeny ani v ℂ"], correct: 1 },
          { kind: "numeric", prompt: "Reálná část čísla (1 + i)²?", answer: 0, explain: "\\( 1 + 2i + i^2 = 2i \\)." },
          { kind: "choice", prompt: "Komplexně sdružené číslo k z = −2 + 7i:", options: ["2 − 7i", "−2 − 7i", "2 + 7i", "7 − 2i"], correct: 1 },
        ],
        cards: [
          ["i² = ?", "−1"],
          ["Absolutní hodnota z = a + bi", "|z| = √(a² + b²)"],
          ["Komplexně sdružené k a + bi", "a − bi"],
          ["Jak dělit komplexní čísla?", "Rozšířit zlomek komplexně sdruženým jmenovatelem."],
          ["Moivreova věta", "zⁿ = |z|ⁿ (cos nφ + i sin nφ)"],
        ],
      },
    ],
  },
];
