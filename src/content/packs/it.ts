// Informatika – rychlé procvičování k ústní maturitě SPI/PSS: výpočty (soustavy, podsítě, Ohmův zákon)
// a uzavřené otázky + kartičky. Doplňuje výklad z Notionu, nenahrazuje ho.

import type { Pack } from "../types";

export const itPacks: Pack[] = [
  {
    id: "it-procvicovani",
    subject: "it",
    title: "Informatika – výpočty, zkratky a rychlé otázky",
    description:
      "K ústním tématům SPI a PSS: číselné soustavy, IP adresy a podsítě, OSI, porty, VLAN, routing, bezpečnost, elektronika, logika, HW a automatizace.",
    topics: [
      {
        title: "Procvičování: Číselné soustavy a jednotky",
        description: "Převody mezi dvojkovou, desítkovou a šestnáctkovou soustavou, jednotky dat",
        difficulty: 2,
        note: `# Číselné soustavy a jednotky

## Převody
- **Dvojková → desítková:** sečti mocniny dvojky u jedniček: \\( 1011_2 = 8 + 2 + 1 = 11 \\).
- **Desítková → dvojková:** opakovaně děl 2 a zbytky čti **odspodu**.
- **Šestnáctková:** 0–9, A=10 … F=15. Jedna hex číslice = **4 bity** (nibble): \\( \\text{F3}_{16} = 1111\\,0011_2 \\).
- Rychle: \\( \\text{FF}_{16} = 255 \\), \\( 100_{16} = 256 \\).

## Mocniny dvojky
| 2⁰ | 2¹ | 2² | 2³ | 2⁴ | 2⁵ | 2⁶ | 2⁷ | 2⁸ | 2¹⁰ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 1024 |

## Jednotky
- 1 B (bajt) = 8 b (bitů).
- SI předpony: kB = 1000 B, MB = 10⁶ B. Binární: KiB = 1024 B, MiB = 1024² B.
- Rychlost sítě se udává v **bitech** za sekundu (Mb/s), velikost souboru v **bajtech** → dělit 8.

## Doplňkový kód (záporná čísla)
Invertuj bity a přičti 1: \\( -5 \\) v 8 bitech = \\( 1111\\,1011 \\).`,
        questions: [
          { kind: "numeric", prompt: "Převeď 1101 0110 (dvojkově) do desítkové soustavy.", answer: 214, explain: "\\( 128 + 64 + 16 + 4 + 2 = 214 \\)." },
          { kind: "numeric", prompt: "Převeď 3F (šestnáctkově) do desítkové soustavy.", answer: 63, explain: "\\( 3 \\cdot 16 + 15 = 63 \\)." },
          { kind: "numeric", prompt: "Převeď A7 (šestnáctkově) do desítkové soustavy.", answer: 167, explain: "\\( 10 \\cdot 16 + 7 = 167 \\)." },
          { kind: "choice", prompt: "Číslo 45 ve dvojkové soustavě:", options: ["101101", "110101", "101011", "100111"], correct: 0, explain: "\\( 32 + 8 + 4 + 1 = 45 \\)." },
          { kind: "choice", prompt: "Číslo 200 v šestnáctkové soustavě:", options: ["C8", "D0", "C2", "B8"], correct: 0, explain: "\\( 200 = 12 \\cdot 16 + 8 \\) → C8." },
          { kind: "numeric", prompt: "Kolik různých hodnot lze uložit do 10 bitů?", answer: 1024, explain: "\\( 2^{10} = 1024 \\)." },
          { kind: "numeric", prompt: "Soubor 500 MB stahuji rychlostí 100 Mb/s. Kolik sekund to trvá (bez režie)?", answer: 40, explain: "\\( 500 \\cdot 8 = 4000 \\) Mb, \\( 4000 : 100 = 40 \\) s." },
          { kind: "numeric", prompt: "Kolik bajtů je 1 KiB?", answer: 1024 },
        ],
        cards: [
          ["1 hex číslice = kolik bitů?", "4 bity (nibble)"],
          ["FF (hex) = ?", "255 = 1111 1111"],
          ["1 B = ? b", "8 bitů"],
          ["kB vs KiB", "kB = 1000 B, KiB = 1024 B"],
          ["Desítková → dvojková", "Dělím 2, zbytky čtu odspodu"],
          ["Doplňkový kód", "Invertuji bity a přičtu 1"],
        ],
      },
      {
        title: "Procvičování: IPv4 adresace a podsítě",
        description: "Třídy, masky, prefix, síťová a broadcast adresa, počet hostů, privátní rozsahy",
        difficulty: 4,
        note: `# IPv4 adresace a podsítě

## Adresa a maska
- IPv4 = 32 bitů, 4 oktety. Maska určuje, která část je **síť** a která **host**.
- Prefix /24 = 255.255.255.0, /16 = 255.255.0.0, /26 = 255.255.255.192.
- **Počet použitelných hostů:** \\( 2^{h} - 2 \\), kde \\( h = 32 - \\text{prefix} \\) (odečítám adresu sítě a broadcast).

## Postup výpočtu
1. Velikost bloku = \\( 256 - \\) hodnota masky v „zajímavém“ oktetu (/26 → 256 − 192 = **64**).
2. Sítě začínají na násobcích bloku: .0, .64, .128, .192.
3. **Síťová adresa** = začátek bloku, **broadcast** = začátek dalšího bloku − 1.
4. První host = síť + 1, poslední host = broadcast − 1.

Příklad: 192.168.10.77/26 → síť **192.168.10.64**, broadcast **192.168.10.127**, hosté .65–.126 (62 hostů).

## Privátní rozsahy (RFC 1918)
10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16. Dále 127.0.0.0/8 loopback, 169.254.0.0/16 APIPA (nedostal adresu z DHCP).

## Užitečné
| prefix | maska | hostů |
| --- | --- | --- |
| /24 | 255.255.255.0 | 254 |
| /25 | 255.255.255.128 | 126 |
| /26 | 255.255.255.192 | 62 |
| /27 | 255.255.255.224 | 30 |
| /28 | 255.255.255.240 | 14 |
| /30 | 255.255.255.252 | 2 (point-to-point linky) |

## IPv6 v kostce
128 bitů, zápis hex po 16 bitech, zkracování nul (::), žádný broadcast (multicast), link-local fe80::/10.`,
        questions: [
          { kind: "numeric", prompt: "Kolik použitelných adres hostů má síť s prefixem /27?", answer: 30, explain: "\\( 2^5 - 2 = 30 \\)." },
          { kind: "numeric", prompt: "Kolik použitelných adres hostů má síť /22?", answer: 1022, explain: "\\( 2^{10} - 2 = 1022 \\)." },
          { kind: "choice", prompt: "Maska pro prefix /26:", options: ["255.255.255.128", "255.255.255.192", "255.255.255.224", "255.255.255.0"], correct: 1 },
          { kind: "choice", prompt: "Síťová adresa pro 192.168.1.100/26:", options: ["192.168.1.0", "192.168.1.64", "192.168.1.96", "192.168.1.128"], correct: 1, explain: "Bloky po 64: 0, 64, 128 → 100 leží v 64–127." },
          { kind: "choice", prompt: "Broadcast pro 10.0.5.20/28:", options: ["10.0.5.31", "10.0.5.15", "10.0.5.255", "10.0.5.32"], correct: 0, explain: "Blok 16: síť 10.0.5.16, broadcast 10.0.5.31." },
          { kind: "choice", prompt: "Která adresa je privátní?", options: ["172.32.1.1", "172.20.10.5", "11.0.0.1", "193.168.1.1"], correct: 1, explain: "172.16.0.0/12 = 172.16.0.0–172.31.255.255." },
          { kind: "choice", prompt: "PC má adresu 169.254.33.10. Co to znamená?", options: ["Je v privátní síti 192.168", "Nedostal adresu z DHCP (APIPA)", "Je to loopback", "Má veřejnou adresu"], correct: 1 },
          { kind: "choice", prompt: "Nejmenší prefix (nejmenší síť), do které se vejde 50 hostů:", options: ["/25", "/26", "/27", "/28"], correct: 1, explain: "/26 dá 62 hostů, /27 jen 30." },
          { kind: "choice", prompt: "Jaký prefix se typicky používá na sériové lince mezi dvěma routery?", options: ["/24", "/28", "/30", "/32"], correct: 2, explain: "/30 = 2 použitelné adresy (dnes i /31)." },
        ],
        cards: [
          ["Počet hostů v síti", "2^(32 − prefix) − 2"],
          ["/24, /25, /26, /27 – hostů", "254, 126, 62, 30"],
          ["Privátní rozsahy IPv4", "10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16"],
          ["169.254.x.x", "APIPA – zařízení nedostalo adresu z DHCP"],
          ["127.0.0.1", "Loopback (localhost)"],
          ["Velikost bloku podsítě", "256 − hodnota masky v daném oktetu"],
          ["IPv6 – délka adresy", "128 bitů"],
          ["Link-local IPv6", "fe80::/10"],
        ],
      },
      {
        title: "Procvičování: Model OSI a TCP/IP",
        description: "Vrstvy, PDU, zařízení a protokoly na jednotlivých vrstvách, zapouzdření",
        difficulty: 3,
        note: `# Model OSI a TCP/IP

| # | OSI vrstva | PDU | zařízení / příklady |
| --- | --- | --- | --- |
| 7 | aplikační | data | HTTP, DNS, SMTP, FTP |
| 6 | prezentační | data | kódování, šifrování (TLS), komprese |
| 5 | relační | data | řízení relací |
| 4 | transportní | **segment** | TCP, UDP, porty |
| 3 | síťová | **paket** | IP, ICMP, **router** |
| 2 | linková | **rámec** | Ethernet, MAC, **switch** |
| 1 | fyzická | **bity** | kabely, hub, signály |

Pomůcka (odspodu): **P**lease **D**o **N**ot **T**hrow **S**ausage **P**izza **A**way.

## TCP/IP (4 vrstvy)
Aplikační (OSI 5–7), transportní, internetová (síťová), vrstva síťového rozhraní (OSI 1–2).

## Zapouzdření
Data → segment (+ TCP/UDP hlavička s porty) → paket (+ IP hlavička s IP adresami) → rámec (+ MAC adresy a FCS) → bity.

## TCP vs UDP
- **TCP:** spojovaný, 3-way handshake (SYN, SYN-ACK, ACK), potvrzování, řazení, spolehlivý (web, e-mail).
- **UDP:** nespojovaný, bez potvrzení, rychlý (DNS, VoIP, streaming, hry).`,
        questions: [
          { kind: "choice", prompt: "Na které vrstvě OSI pracuje switch?", options: ["fyzické", "linkové", "síťové", "transportní"], correct: 1 },
          { kind: "choice", prompt: "Na které vrstvě OSI pracuje router?", options: ["linkové", "síťové", "transportní", "aplikační"], correct: 1 },
          { kind: "choice", prompt: "Jak se jmenuje PDU na transportní vrstvě?", options: ["rámec", "paket", "segment", "bit"], correct: 2 },
          { kind: "choice", prompt: "Jak se jmenuje PDU na linkové vrstvě?", options: ["rámec", "paket", "segment", "datagram"], correct: 0 },
          { kind: "choice", prompt: "Který protokol je nespojovaný?", options: ["TCP", "UDP", "HTTP", "SSH"], correct: 1 },
          { kind: "choice", prompt: "Pořadí zpráv TCP 3-way handshake:", options: ["SYN, ACK, SYN-ACK", "SYN, SYN-ACK, ACK", "ACK, SYN, FIN", "SYN, FIN, ACK"], correct: 1 },
          { kind: "choice", prompt: "Na které vrstvě OSI probíhá šifrování a kódování dat?", options: ["prezentační", "relační", "síťové", "fyzické"], correct: 0 },
          { kind: "choice", prompt: "Kolik vrstev má model TCP/IP?", options: ["3", "4", "5", "7"], correct: 1 },
          { kind: "choice", prompt: "Které adresy obsahuje hlavička rámce Ethernet?", options: ["IP adresy", "porty", "MAC adresy", "doménová jména"], correct: 2 },
        ],
        cards: [
          ["Vrstvy OSI odspodu", "fyzická, linková, síťová, transportní, relační, prezentační, aplikační"],
          ["PDU podle vrstev (1–4)", "bity, rámec, paket, segment"],
          ["Vrstva switche / routeru", "switch = 2 (linková), router = 3 (síťová)"],
          ["TCP vs UDP", "TCP spojovaný a spolehlivý; UDP nespojovaný a rychlý"],
          ["3-way handshake", "SYN → SYN-ACK → ACK"],
          ["Zapouzdření", "data → segment → paket → rámec → bity"],
        ],
      },
      {
        title: "Procvičování: Porty a síťové služby",
        description: "Známé porty, DHCP, DNS, NAT, ARP",
        difficulty: 3,
        note: `# Porty a síťové služby

| služba | port | protokol |
| --- | --- | --- |
| FTP | 20/21 | TCP |
| SSH | 22 | TCP |
| Telnet | 23 | TCP (nešifrovaný!) |
| SMTP | 25 | TCP |
| DNS | 53 | UDP i TCP |
| DHCP | 67/68 | UDP |
| HTTP | 80 | TCP |
| POP3 | 110 | TCP |
| IMAP | 143 | TCP |
| HTTPS | 443 | TCP |
| RDP | 3389 | TCP |

Rozsahy: 0–1023 dobře známé, 1024–49151 registrované, 49152–65535 dynamické.

## Služby
- **DHCP** – automatické přidělení IP, masky, brány, DNS. Proces **DORA**: Discover, Offer, Request, Acknowledge.
- **DNS** – překlad jména na IP. Záznamy: A (IPv4), AAAA (IPv6), MX (pošta), CNAME (alias), NS.
- **ARP** – zjistí MAC adresu k IP adrese v lokální síti (broadcast dotaz).
- **NAT/PAT** – překlad privátních adres na veřejnou; PAT rozlišuje spojení podle portů.
- **ICMP** – ping, traceroute, chybová hlášení.`,
        questions: [
          { kind: "numeric", prompt: "Na jakém portu běží HTTPS?", answer: 443 },
          { kind: "numeric", prompt: "Na jakém portu běží SSH?", answer: 22 },
          { kind: "numeric", prompt: "Na jakém portu běží DNS?", answer: 53 },
          { kind: "numeric", prompt: "Na jakém portu běží RDP (vzdálená plocha Windows)?", answer: 3389 },
          { kind: "choice", prompt: "Správné pořadí zpráv DHCP:", options: ["Discover, Offer, Request, Acknowledge", "Request, Offer, Discover, Acknowledge", "Offer, Discover, Acknowledge, Request", "Discover, Request, Offer, Acknowledge"], correct: 0 },
          { kind: "choice", prompt: "Který protokol zjišťuje MAC adresu podle IP adresy?", options: ["DNS", "ARP", "DHCP", "ICMP"], correct: 1 },
          { kind: "choice", prompt: "Který DNS záznam určuje poštovní server domény?", options: ["A", "CNAME", "MX", "AAAA"], correct: 2 },
          { kind: "choice", prompt: "Proč se nemá používat Telnet?", options: ["je pomalý", "posílá vše včetně hesla nešifrovaně", "nefunguje přes TCP", "funguje jen v IPv6"], correct: 1 },
          { kind: "choice", prompt: "Co dělá PAT (NAT overload)?", options: ["přiděluje IP adresy", "překládá mnoho privátních adres na jednu veřejnou pomocí portů", "šifruje provoz", "překládá jména na IP"], correct: 1 },
        ],
        cards: [
          ["HTTP / HTTPS port", "80 / 443"],
          ["SSH / Telnet port", "22 / 23"],
          ["DNS port", "53 (UDP, větší přenosy TCP)"],
          ["DHCP porty", "67 server, 68 klient (UDP)"],
          ["SMTP / POP3 / IMAP", "25 / 110 / 143"],
          ["DORA", "Discover, Offer, Request, Acknowledge (DHCP)"],
          ["ARP", "Překlad IP → MAC v lokální síti"],
          ["DNS záznam A / AAAA / MX", "IPv4 adresa / IPv6 adresa / poštovní server"],
        ],
      },
      {
        title: "Procvičování: Switching, VLAN a STP",
        description: "Přepínání, MAC tabulka, VLAN, trunk, STP, EtherChannel, port security",
        difficulty: 4,
        note: `# Switching, VLAN a STP

## Switch
- Učí se zdrojové MAC adresy do **MAC (CAM) tabulky**; neznámý cíl → **flooding** na všechny porty kromě zdrojového.
- Každý port = samostatná **kolizní doména**; celý switch (bez VLAN) = jedna **broadcastová doména**.

## VLAN
- Logické rozdělení sítě na více broadcastových domén (bezpečnost, výkon, organizace).
- **Access port** – jedna VLAN (koncová zařízení). **Trunk** – více VLAN, rámce se označí tagem **802.1Q**; **native VLAN** jde bez tagu.
- Komunikace mezi VLAN potřebuje **router** (router-on-a-stick se subrozhraními) nebo **L3 switch** (SVI).

## STP (Spanning Tree Protocol, 802.1D)
- Brání **smyčkám** na 2. vrstvě (broadcast storm) blokováním redundantních linek.
- Volba **root bridge** = nejnižší Bridge ID (priorita + MAC). Role portů: root, designated, blocked (alternate).
- Rychlejší varianta: **RSTP** (802.1w), Cisco **PVST+**.

## Další
- **EtherChannel** – spojení více linek do jedné logické (LACP / PAgP).
- **Port security** – omezení počtu/konkrétních MAC na portu; akce shutdown/restrict/protect.`,
        questions: [
          { kind: "choice", prompt: "Co udělá switch s rámcem pro MAC adresu, kterou nemá v tabulce?", options: ["zahodí ho", "pošle ho na všechny porty kromě zdrojového", "pošle ho routeru", "vrátí ho odesílateli"], correct: 1 },
          { kind: "choice", prompt: "Který standard označuje rámce na trunku?", options: ["802.3", "802.11", "802.1Q", "802.1X"], correct: 2 },
          { kind: "choice", prompt: "Co je potřeba ke komunikaci mezi dvěma VLAN?", options: ["hub", "zařízení 3. vrstvy (router nebo L3 switch)", "jen trunk", "STP"], correct: 1 },
          { kind: "choice", prompt: "K čemu slouží STP?", options: ["k přidělení IP adres", "k zabránění smyčkám na 2. vrstvě", "ke šifrování", "ke směrování mezi sítěmi"], correct: 1 },
          { kind: "choice", prompt: "Podle čeho se volí root bridge?", options: ["nejvyšší IP adresa", "nejnižší Bridge ID (priorita + MAC)", "nejvíc portů", "nejrychlejší linka"], correct: 1 },
          { kind: "choice", prompt: "Kolik broadcastových domén vytvoří switch se 3 VLAN?", options: ["1", "3", "podle počtu portů", "0"], correct: 1 },
          { kind: "choice", prompt: "Který protokol se používá pro standardní EtherChannel?", options: ["LACP", "OSPF", "CDP", "VTP"], correct: 0 },
        ],
        cards: [
          ["Access vs trunk port", "Access = jedna VLAN; trunk = více VLAN s tagem 802.1Q"],
          ["Native VLAN", "VLAN, jejíž rámce jdou po trunku bez tagu"],
          ["Router-on-a-stick", "Směrování mezi VLAN přes subrozhraní jednoho portu routeru"],
          ["STP – účel", "Zabraňuje smyčkám a broadcast storm blokováním redundantních linek"],
          ["Root bridge", "Switch s nejnižším Bridge ID"],
          ["EtherChannel", "Více fyzických linek jako jedna logická (LACP/PAgP)"],
          ["Port security", "Omezení MAC adres na portu; při porušení shutdown/restrict/protect"],
        ],
      },
      {
        title: "Procvičování: Směrování (routing)",
        description: "Směrovací tabulka, statické a dynamické směrování, OSPF, RIP, administrativní vzdálenost",
        difficulty: 4,
        note: `# Směrování

## Směrovací tabulka
- Router vybírá cestu podle **nejdelší shody prefixu** (longest prefix match).
- Zdroje cest: přímo připojené (C), lokální (L), statické (S), dynamické (O = OSPF, R = RIP, D = EIGRP).
- **Výchozí cesta** (default route) 0.0.0.0/0 – „všechno ostatní“.

## Administrativní vzdálenost (AD) – důvěryhodnost zdroje
| zdroj | AD |
| --- | --- |
| přímo připojená | 0 |
| statická | 1 |
| EIGRP | 90 |
| OSPF | 110 |
| RIP | 120 |

## Protokoly
- **RIP** – distance vector, metrika = **počet skoků** (max 15), pomalá konvergence.
- **OSPF** – link-state, metrika = **cena** (podle šířky pásma), oblasti (area 0 = páteř), algoritmus **Dijkstra (SPF)**.
- **EIGRP** – Cisco, pokročilý distance vector.
- **BGP** – mezi autonomními systémy (internet).

## Příkaz
\`ip route 192.168.2.0 255.255.255.0 10.0.0.2\` – statická cesta do sítě 192.168.2.0/24 přes next-hop 10.0.0.2.`,
        questions: [
          { kind: "numeric", prompt: "Jaká je administrativní vzdálenost OSPF?", answer: 110 },
          { kind: "numeric", prompt: "Jaká je administrativní vzdálenost statické cesty?", answer: 1 },
          { kind: "choice", prompt: "Metrika protokolu RIP:", options: ["šířka pásma", "počet skoků (hop count)", "zpoždění", "cena podle Dijkstry"], correct: 1 },
          { kind: "choice", prompt: "OSPF je protokol typu:", options: ["distance vector", "link-state", "path vector", "statický"], correct: 1 },
          { kind: "choice", prompt: "Co je 0.0.0.0/0 ve směrovací tabulce?", options: ["loopback", "výchozí cesta (default route)", "broadcast", "chyba konfigurace"], correct: 1 },
          { kind: "choice", prompt: "Paket pro 10.1.1.5. V tabulce je 10.0.0.0/8 a 10.1.1.0/24. Kterou cestu router použije?", options: ["10.0.0.0/8", "10.1.1.0/24", "obě střídavě", "výchozí cestu"], correct: 1, explain: "Nejdelší shoda prefixu vyhrává." },
          { kind: "choice", prompt: "Jak se jmenuje páteřní oblast OSPF?", options: ["area 1", "area 0", "backbone 100", "area 255"], correct: 1 },
          { kind: "choice", prompt: "Který protokol směruje mezi autonomními systémy v internetu?", options: ["OSPF", "RIP", "BGP", "EIGRP"], correct: 2 },
        ],
        cards: [
          ["Longest prefix match", "Router vybere cestu s nejdelším shodným prefixem"],
          ["AD: connected / static / OSPF / RIP", "0 / 1 / 110 / 120"],
          ["RIP – metrika a limit", "Počet skoků, max 15"],
          ["OSPF – metrika a algoritmus", "Cena (šířka pásma), Dijkstra (SPF)"],
          ["Default route", "0.0.0.0/0 – cesta pro všechno, co není v tabulce"],
          ["Statická cesta (Cisco)", "ip route <síť> <maska> <next-hop>"],
        ],
      },
      {
        title: "Procvičování: Kybernetická bezpečnost",
        description: "Typy útoků, malware, šifrování, autentizace, ochrana sítě",
        difficulty: 3,
        note: `# Kybernetická bezpečnost

## Triáda CIA
**Důvěrnost** (Confidentiality), **integrita** (Integrity), **dostupnost** (Availability).

## Útoky
- **Phishing** – podvodný e-mail/web láká na zadání údajů. **Spear phishing** = cílený.
- **Sociální inženýrství** – manipulace lidí (telefonát „z IT“).
- **DoS / DDoS** – zahlcení služby (z mnoha zdrojů = botnet).
- **MITM** – útočník mezi dvěma stranami odposlouchává/mění provoz.
- **Brute force / slovníkový útok** na hesla.
- **SQL injection, XSS** – útoky na webové aplikace.

## Malware
Virus (připojí se k souboru), červ (šíří se sám sítí), trojský kůň (vydává se za užitečný program), **ransomware** (zašifruje data a chce výkupné), spyware, keylogger, rootkit.

## Ochrana
- **Firewall** (filtrace provozu), **IDS/IPS** (detekce/prevence průniku), **VPN** (šifrovaný tunel).
- **MFA** (vícefaktorové ověření: něco vím + mám + jsem).
- Aktualizace, zálohy (pravidlo **3-2-1**: 3 kopie, 2 média, 1 mimo místo), princip nejnižších oprávnění.

## Šifrování
- **Symetrické** (AES) – jeden klíč, rychlé.
- **Asymetrické** (RSA, ECC) – veřejný a soukromý klíč; podpis, výměna klíčů.
- **Hash** (SHA-256) – jednosměrný otisk, kontrola integrity, ukládání hesel (se solí).`,
        questions: [
          { kind: "choice", prompt: "Co znamená „A“ v triádě CIA?", options: ["Authentication", "Availability (dostupnost)", "Authorization", "Audit"], correct: 1 },
          { kind: "choice", prompt: "Malware, který zašifruje data a požaduje výkupné:", options: ["červ", "ransomware", "spyware", "rootkit"], correct: 1 },
          { kind: "choice", prompt: "Který malware se šíří sítí sám, bez hostitelského souboru?", options: ["virus", "červ", "trojský kůň", "adware"], correct: 1 },
          { kind: "choice", prompt: "Šifrování, kde se používá veřejný a soukromý klíč:", options: ["symetrické", "asymetrické", "hashování", "kódování Base64"], correct: 1 },
          { kind: "choice", prompt: "Co zajišťuje hashovací funkce?", options: ["důvěrnost dat", "kontrolu integrity (otisk)", "dostupnost", "kompresi"], correct: 1 },
          { kind: "choice", prompt: "Útok zahlcením služby z mnoha počítačů najednou:", options: ["MITM", "DDoS", "phishing", "SQL injection"], correct: 1 },
          { kind: "choice", prompt: "Pravidlo zálohování 3-2-1 znamená:", options: ["3 zálohy denně, 2 týdně, 1 měsíčně", "3 kopie, 2 různá média, 1 mimo pracoviště", "3 disky v RAID 2 a 1", "3 hesla, 2 faktory, 1 účet"], correct: 1 },
          { kind: "choice", prompt: "Co je MFA?", options: ["typ firewallu", "ověření více nezávislými faktory", "šifrovací algoritmus", "protokol pro VPN"], correct: 1 },
        ],
        cards: [
          ["Triáda CIA", "Důvěrnost, integrita, dostupnost"],
          ["Phishing", "Podvodná zpráva/web, který láká na zadání údajů"],
          ["Ransomware", "Zašifruje data a chce výkupné"],
          ["Virus vs červ", "Virus potřebuje hostitelský soubor; červ se šíří sítí sám"],
          ["Symetrické vs asymetrické šifrování", "Jeden sdílený klíč (AES) vs pár veřejný/soukromý (RSA)"],
          ["IDS vs IPS", "IDS útok jen detekuje; IPS ho i zablokuje"],
          ["Zálohy 3-2-1", "3 kopie, 2 média, 1 mimo místo"],
        ],
      },
      {
        title: "Procvičování: Elektrotechnika – obvody",
        description: "Ohmův zákon, Kirchhoffovy zákony, zapojení rezistorů a kondenzátorů, výkon",
        difficulty: 3,
        note: `# Elektrotechnika – obvody

## Ohmův zákon a výkon
$$U = R \\cdot I \\qquad P = U \\cdot I = R I^2 = \\frac{U^2}{R}$$
Jednotky: U [V], I [A], R [Ω], P [W]. Práce \\( W = P \\cdot t \\) [J, Wh].

## Kirchhoffovy zákony
- **1. (proudový):** součet proudů do uzlu = součet proudů z uzlu.
- **2. (napěťový):** součet napětí v uzavřené smyčce = 0.

## Zapojení rezistorů
- **Sériově:** \\( R = R_1 + R_2 + \\ldots \\) (stejný proud, napětí se dělí).
- **Paralelně:** \\( \\frac{1}{R} = \\frac{1}{R_1} + \\frac{1}{R_2} \\); pro dva: \\( R = \\frac{R_1 R_2}{R_1 + R_2} \\) (stejné napětí).
- **Dělič napětí:** \\( U_2 = U \\cdot \\frac{R_2}{R_1 + R_2} \\).

## Kondenzátory (opačně než rezistory)
Paralelně \\( C = C_1 + C_2 \\), sériově \\( \\frac{1}{C} = \\frac{1}{C_1} + \\frac{1}{C_2} \\).

## Polovodiče v kostce
Dioda propouští proud jedním směrem (úbytek ~0,7 V u Si), LED potřebuje předřadný rezistor: \\( R = \\frac{U - U_{LED}}{I} \\). Tranzistor = spínač/zesilovač (bipolární NPN/PNP, unipolární MOSFET).`,
        questions: [
          { kind: "numeric", prompt: "Rezistorem 220 Ω teče proud 0,05 A. Jaké je na něm napětí (V)?", answer: 11, tolerance: 0.001, explain: "\\( U = 220 \\cdot 0{,}05 = 11 \\) V." },
          { kind: "numeric", prompt: "Spotřebič na 230 V má příkon 2 300 W. Jaký proud odebírá (A)?", answer: 10, explain: "\\( I = P / U = 10 \\) A." },
          { kind: "numeric", prompt: "Sériově zapojené rezistory 100 Ω, 220 Ω a 330 Ω. Celkový odpor (Ω)?", answer: 650 },
          { kind: "numeric", prompt: "Paralelně zapojené rezistory 60 Ω a 30 Ω. Celkový odpor (Ω)?", answer: 20, explain: "\\( \\frac{60 \\cdot 30}{90} = 20 \\) Ω." },
          { kind: "numeric", prompt: "Dělič napětí: U = 12 V, R₁ = 10 kΩ, R₂ = 20 kΩ. Napětí na R₂ (V)?", answer: 8, explain: "\\( 12 \\cdot \\frac{20}{30} = 8 \\) V." },
          { kind: "numeric", prompt: "LED (2 V, 20 mA) na zdroji 5 V. Jaký předřadný rezistor (Ω)?", answer: 150, explain: "\\( \\frac{5 - 2}{0{,}02} = 150 \\) Ω." },
          { kind: "numeric", prompt: "Kondenzátory 10 µF a 22 µF paralelně. Celková kapacita (µF)?", answer: 32 },
          { kind: "numeric", prompt: "Rezistor 100 Ω, napětí 10 V. Výkon (W)?", answer: 1, explain: "\\( P = U^2/R = 100/100 = 1 \\) W." },
          { kind: "choice", prompt: "Do uzlu vtékají proudy 2 A a 3 A, vytéká proud I a 1 A. Kolik je I?", options: ["2 A", "4 A", "5 A", "6 A"], correct: 1, explain: "1. Kirchhoffův zákon: \\( 2 + 3 = I + 1 \\)." },
        ],
        cards: [
          ["Ohmův zákon", "U = R · I"],
          ["Elektrický výkon", "P = U · I = R·I² = U²/R"],
          ["Rezistory sériově", "R = R₁ + R₂ + …"],
          ["Rezistory paralelně (dva)", "R = R₁·R₂ / (R₁ + R₂)"],
          ["Kondenzátory paralelně", "C = C₁ + C₂"],
          ["1. Kirchhoffův zákon", "Součet proudů do uzlu = součet proudů z uzlu"],
          ["2. Kirchhoffův zákon", "Součet napětí v uzavřené smyčce = 0"],
          ["Předřadný rezistor LED", "R = (U_zdroje − U_LED) / I"],
        ],
      },
      {
        title: "Procvičování: Logické obvody a Booleova algebra",
        description: "Hradla, pravdivostní tabulky, De Morgan, klopné obvody",
        difficulty: 3,
        note: `# Logické obvody

## Hradla
| hradlo | výstup 1, když… | zápis |
| --- | --- | --- |
| AND | oba vstupy 1 | \\( A \\cdot B \\) |
| OR | aspoň jeden 1 | \\( A + B \\) |
| NOT | vstup 0 | \\( \\overline{A} \\) |
| NAND | ne oba 1 | \\( \\overline{A \\cdot B} \\) |
| NOR | oba 0 | \\( \\overline{A + B} \\) |
| XOR | vstupy různé | \\( A \\oplus B \\) |

NAND a NOR jsou **univerzální** – lze z nich sestavit jakoukoli funkci.

## Booleova algebra
- \\( A + 0 = A,\\ A \\cdot 1 = A,\\ A + 1 = 1,\\ A \\cdot 0 = 0 \\)
- \\( A + \\overline{A} = 1,\\ A \\cdot \\overline{A} = 0 \\), \\( A + A \\cdot B = A \\) (absorpce)
- **De Morgan:** \\( \\overline{A \\cdot B} = \\overline{A} + \\overline{B} \\), \\( \\overline{A + B} = \\overline{A} \\cdot \\overline{B} \\)
- Minimalizace: **Karnaughova mapa**.

## Kombinační vs sekvenční
- **Kombinační** – výstup závisí jen na vstupech (sčítačka, multiplexor, dekodér).
- **Sekvenční** – mají paměť (klopné obvody **RS, D, JK, T**, čítače, registry).
- Pravdivostní tabulka pro \\( n \\) vstupů má \\( 2^n \\) řádků.`,
        questions: [
          { kind: "choice", prompt: "Které hradlo dává 1 jen při různých vstupech?", options: ["AND", "OR", "XOR", "NAND"], correct: 2 },
          { kind: "choice", prompt: "Výstup NAND pro A = 1, B = 1:", options: ["0", "1", "nedefinováno", "závisí na předchozím stavu"], correct: 0 },
          { kind: "choice", prompt: "Výstup NOR pro A = 0, B = 0:", options: ["0", "1"], correct: 1 },
          { kind: "choice", prompt: "Podle De Morgana platí: negace (A · B) =", options: ["Ā · B̄", "Ā + B̄", "A + B", "negace (A + B)"], correct: 1 },
          { kind: "choice", prompt: "Zjednoduš A + A·B:", options: ["A", "B", "A·B", "1"], correct: 0, explain: "Absorpce: \\( A(1 + B) = A \\)." },
          { kind: "numeric", prompt: "Kolik řádků má pravdivostní tabulka funkce se 4 vstupy?", answer: 16 },
          { kind: "choice", prompt: "Který obvod je sekvenční?", options: ["multiplexor", "polosčítačka", "klopný obvod D", "dekodér"], correct: 2 },
          { kind: "choice", prompt: "Která hradla jsou univerzální?", options: ["AND a OR", "NAND a NOR", "XOR a XNOR", "jen NOT"], correct: 1 },
        ],
        cards: [
          ["XOR", "Výstup 1, když jsou vstupy různé"],
          ["NAND", "Výstup 0 jen když jsou oba vstupy 1"],
          ["De Morgan 1", "¬(A·B) = ¬A + ¬B"],
          ["De Morgan 2", "¬(A+B) = ¬A · ¬B"],
          ["Absorpce", "A + A·B = A"],
          ["Univerzální hradla", "NAND a NOR"],
          ["Kombinační vs sekvenční obvod", "Sekvenční má paměť (klopné obvody), kombinační ne"],
        ],
      },
      {
        title: "Procvičování: Hardware počítače",
        description: "CPU, paměti, sběrnice, úložiště, RAID, periferie",
        difficulty: 3,
        note: `# Hardware počítače

## Procesor (CPU)
- Části: **ALU** (aritmetika a logika), **řadič** (řídí vykonávání), **registry**, **cache** (L1, L2, L3).
- Cyklus: načtení (fetch) → dekódování → vykonání → zápis.
- Parametry: frekvence (GHz), počet jader/vláken, cache, TDP, socket.
- Architektury: **von Neumann** (společná paměť pro data a program) vs **Harvard** (oddělené – mikrokontroléry).

## Paměti
- **RAM** – operační, volatilní (DRAM, typy DDR4/DDR5); **ROM/Flash** – trvalá (BIOS/UEFI).
- Hierarchie rychlosti: registry > cache > RAM > SSD > HDD.
- **SSD** (flash, bez pohyblivých částí, NVMe přes PCIe) vs **HDD** (plotny, hlavičky).

## Sběrnice a rozhraní
PCIe (grafika, NVMe), SATA (disky), USB, DisplayPort/HDMI. Čipová sada (chipset) propojuje CPU s periferiemi.

## RAID
| RAID | princip | min. disků | odolnost |
| --- | --- | --- | --- |
| 0 | prokládání | 2 | žádná |
| 1 | zrcadlení | 2 | 1 disk |
| 5 | prokládání + parita | 3 | 1 disk |
| 6 | dvojitá parita | 4 | 2 disky |
| 10 | zrcadlení + prokládání | 4 | 1 v každém páru |

## BIOS/UEFI a POST
Po zapnutí proběhne **POST** (test hardwaru), pak UEFI najde zavaděč OS. UEFI podporuje GPT, Secure Boot.`,
        questions: [
          { kind: "choice", prompt: "Která část CPU provádí výpočty?", options: ["řadič", "ALU", "cache", "chipset"], correct: 1 },
          { kind: "choice", prompt: "Která paměť je nejrychlejší?", options: ["RAM", "L1 cache", "SSD", "L3 cache"], correct: 1, explain: "Registry jsou ještě rychlejší, ale z nabídky je to L1." },
          { kind: "choice", prompt: "Který RAID nemá žádnou odolnost proti výpadku disku?", options: ["RAID 0", "RAID 1", "RAID 5", "RAID 10"], correct: 0 },
          { kind: "numeric", prompt: "RAID 5 ze 4 disků po 2 TB: využitelná kapacita (TB)?", answer: 6, explain: "Jeden disk připadne na paritu: \\( (4 - 1) \\cdot 2 = 6 \\) TB." },
          { kind: "numeric", prompt: "RAID 1 ze 2 disků po 1 TB: využitelná kapacita (TB)?", answer: 1 },
          { kind: "choice", prompt: "Přes jakou sběrnici je připojen NVMe SSD?", options: ["SATA", "PCIe", "USB 2.0", "IDE"], correct: 1 },
          { kind: "choice", prompt: "Co je volatilní paměť?", options: ["ztratí obsah po odpojení napájení", "nedá se přepisovat", "je jen pro čtení", "je na disku"], correct: 0 },
          { kind: "choice", prompt: "Architektura s oddělenou pamětí pro program a data:", options: ["von Neumannova", "harvardská", "RISC", "CISC"], correct: 1 },
        ],
        cards: [
          ["ALU", "Aritmeticko-logická jednotka – provádí výpočty"],
          ["Hierarchie pamětí (rychlost)", "registry > cache > RAM > SSD > HDD"],
          ["RAID 0 / 1", "prokládání bez ochrany / zrcadlení"],
          ["RAID 5", "prokládání s paritou, min. 3 disky, vydrží výpadek 1 disku"],
          ["von Neumann vs Harvard", "Společná vs oddělená paměť pro program a data"],
          ["POST", "Power-On Self-Test – test HW po zapnutí"],
          ["UEFI vs BIOS", "UEFI: GPT disky, Secure Boot, grafické rozhraní"],
        ],
      },
      {
        title: "Procvičování: Průmyslová automatizace",
        description: "PLC, senzory, akční členy, regulace, průmyslové sítě, Průmysl 4.0",
        difficulty: 3,
        note: `# Průmyslová automatizace

## Řízení vs regulace
- **Ovládání (řízení v otevřené smyčce)** – bez zpětné vazby (pračka podle programu).
- **Regulace (uzavřená smyčka)** – se **zpětnou vazbou**: měří se regulovaná veličina a porovnává s žádanou hodnotou.
- **PID regulátor:** P (proporcionální – reaguje na velikost odchylky), I (integrační – odstraní trvalou odchylku), D (derivační – reaguje na rychlost změny).

## PLC
- Programovatelný logický automat; cyklus: **čtení vstupů → vykonání programu → zápis výstupů**.
- Jazyky dle **IEC 61131-3**: LD (žebříček), FBD, ST (strukturovaný text), IL, SFC.
- Digitální vstupy/výstupy (0/1), analogové (4–20 mA, 0–10 V).

## Senzory
Indukční (kovy), kapacitní (i nekovy, hladiny), optické (světelná závora), ultrazvukové (vzdálenost), termočlánek a Pt100 (teplota), enkodér (otáčky, poloha), tenzometr (síla).

## Akční členy
Elektromotory (DC, krokový, servomotor, asynchronní s frekvenčním měničem), pneumatické a hydraulické válce, ventily, relé a stykače.

## Průmyslové sítě a Průmysl 4.0
Profibus, **Profinet**, Modbus, EtherCAT, OPC UA. Průmysl 4.0 = propojení strojů (IoT), data v reálném čase, digitální dvojče, prediktivní údržba, SCADA/MES/ERP.`,
        questions: [
          { kind: "choice", prompt: "Čím se liší regulace od ovládání?", options: ["používá PLC", "má zpětnou vazbu", "je rychlejší", "používá jen analogové signály"], correct: 1 },
          { kind: "choice", prompt: "Která složka PID regulátoru odstraňuje trvalou regulační odchylku?", options: ["P", "I", "D", "žádná"], correct: 1 },
          { kind: "choice", prompt: "Správné pořadí pracovního cyklu PLC:", options: ["program → vstupy → výstupy", "vstupy → program → výstupy", "výstupy → vstupy → program", "vstupy → výstupy → program"], correct: 1 },
          { kind: "choice", prompt: "Který senzor detekuje jen kovové předměty?", options: ["kapacitní", "indukční", "optický", "ultrazvukový"], correct: 1 },
          { kind: "choice", prompt: "Standardní proudová smyčka analogového signálu:", options: ["0–5 mA", "4–20 mA", "10–50 mA", "0–230 V"], correct: 1, explain: "Začíná na 4 mA, takže jde poznat přerušení vodiče (0 mA)." },
          { kind: "choice", prompt: "Norma pro programovací jazyky PLC:", options: ["IEC 61131-3", "ISO 9001", "IEEE 802.3", "ČSN 33 2000"], correct: 0 },
          { kind: "choice", prompt: "Který motor se natočí o přesný úhel podle počtu impulzů?", options: ["asynchronní", "krokový", "stejnosměrný s komutátorem", "lineární hydraulický"], correct: 1 },
          { kind: "choice", prompt: "Co je prediktivní údržba?", options: ["oprava až po poruše", "údržba podle pevného kalendáře", "údržba podle dat ze senzorů dřív, než porucha nastane", "výměna celého stroje"], correct: 2 },
        ],
        cards: [
          ["Regulace", "Řízení se zpětnou vazbou (uzavřená smyčka)"],
          ["PID – složky", "P: velikost odchylky, I: odstraní trvalou odchylku, D: rychlost změny"],
          ["Cyklus PLC", "Čtení vstupů → program → zápis výstupů"],
          ["Jazyky PLC (IEC 61131-3)", "LD, FBD, ST, IL, SFC"],
          ["Indukční vs kapacitní snímač", "Indukční = jen kovy; kapacitní = i nekovy a kapaliny"],
          ["4–20 mA", "Standardní analogový proudový signál (4 mA = 0 %)"],
          ["Průmysl 4.0", "Propojené stroje, data v reálném čase, digitální dvojče, prediktivní údržba"],
        ],
      },
    ],
  },
];
