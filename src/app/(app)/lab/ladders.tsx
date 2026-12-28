import { Ladder, type Message } from "./steps";

const DHCP: Message[] = [
  { from: 0, to: 1, name: "DISCOVER", note: "0.0.0.0 → 255.255.255.255", text: "Klient ještě nemá IP, tak se broadcastem ptá: je tu nějaký DHCP server? Klient používá UDP port 68, server 67." },
  { from: 1, to: 0, name: "OFFER", note: "192.168.1.1 nabízí 192.168.1.50", text: "Server vybere volnou adresu z rozsahu (poolu) a nabídne ji i s maskou, bránou, DNS a dobou zapůjčení. Serverů může odpovědět víc." },
  { from: 0, to: 1, name: "REQUEST", note: "0.0.0.0 → 255.255.255.255", text: "Klient si jednu nabídku vybere a zase broadcastem oznámí, kterou chce. Ostatní servery tak poznají, že jejich nabídka propadla." },
  { from: 1, to: 0, name: "ACK", note: "192.168.1.50 zapůjčeno", text: "Server zapůjčení potvrdí a klient začne adresu používat. Kdyby už nebyla volná, server pošle NAK a začíná se znovu." },
  { from: 0, to: 1, name: "Obnovení", note: "po 50 % doby zapůjčení", text: "V polovině doby (T1) klient požádá svůj server o prodloužení. Když se neozve, zkusí v 87,5 % (T2) broadcastem kterýkoli server. Po vypršení o adresu přijde." },
];
export const DhcpLab = () => <Ladder actors={["Klient", "DHCP server"]} messages={DHCP} tip="Pomůcka: DORA = Discover, Offer, Request, Ack." />;

const TCP: Message[] = [
  { from: 0, to: 1, name: "SYN", note: "seq = 100", text: "Klient chce navázat spojení. Pošle své počáteční sekvenční číslo. V praxi je náhodné, tady je 100, ať se to dobře počítá." },
  { from: 1, to: 0, name: "SYN + ACK", note: "seq = 300, ack = 101", text: "Server pošle svoje číslo 300 a potvrdí klientovo. Potvrzení vždy říká, jaký další bajt čeká, proto 101. SYN se počítá jako jeden bajt." },
  { from: 0, to: 1, name: "ACK", note: "seq = 101, ack = 301", text: "Klient potvrdí číslo serveru. Three-way handshake je hotový, obě strany znají čísla toho druhého a spojení je navázané." },
  { from: 0, to: 1, name: "Data", note: "seq = 101, délka 50 B", text: "Klient pošle bajty 101 až 150. Kdyby potvrzení nepřišlo včas, pošle je znovu. Tímhle se TCP liší od UDP, které nic nepotvrzuje." },
  { from: 1, to: 0, name: "ACK", note: "seq = 301, ack = 151", text: "Server potvrdí příjem: mám všechno do 150, čekám bajt 151. Zároveň posílá velikost okna, tedy kolik dat ještě zvládne přijmout." },
  { from: 0, to: 1, name: "FIN", note: "seq = 151, ack = 301", text: "Klient už nemá co poslat a svůj směr ukončuje. Server ještě pořád může posílat." },
  { from: 1, to: 0, name: "FIN + ACK", note: "seq = 301, ack = 152", text: "Server potvrdí konec a ukončí i svůj směr. Často jsou to dvě zprávy (ACK a pak FIN), proto se říká, že ukončení má čtyři kroky." },
  { from: 0, to: 1, name: "ACK", note: "seq = 152, ack = 302", text: "Poslední potvrzení. Klient ještě chvíli čeká (TIME_WAIT), kdyby se zpráva ztratila, a pak je spojení uzavřené." },
];
export const TcpLab = () => <Ladder actors={["Klient", "Server"]} messages={TCP} tip="Pomůcka k navázání: SYN, SYN + ACK, ACK." />;

const DNS: Message[] = [
  { from: 0, to: 1, name: "Dotaz klienta", note: "www.example.cz?", text: "Počítač se nejdřív podívá do vlastní cache a souboru hosts. Když nic nenajde, zeptá se resolveru (UDP port 53). Je to rekurzivní dotaz: chce hotovou odpověď." },
  { from: 1, to: 2, name: "Dotaz na kořen", note: "www.example.cz?", text: "Resolver to nemá v cache, tak začne od kořenových serverů. Ptá se iterativně, tedy krok po kroku sám." },
  { from: 2, to: 1, name: "Odkaz", note: "zeptej se serverů .cz", text: "Kořenový server adresu nezná, ale ví, kdo spravuje doménu nejvyšší úrovně .cz." },
  { from: 1, to: 3, name: "Dotaz na TLD", note: "www.example.cz?", text: "Resolver se ptá serverů pro .cz. Doménu .cz spravuje sdružení CZ.NIC." },
  { from: 3, to: 1, name: "Odkaz", note: "NS pro example.cz", text: "Server .cz vrátí záznam NS: jména autoritativních serverů, které mají na starosti example.cz." },
  { from: 1, to: 4, name: "Dotaz na autoritu", note: "www.example.cz?", text: "Teprve autoritativní server má skutečné záznamy domény: A (IPv4), AAAA (IPv6), MX (pošta), CNAME (alias) a další." },
  { from: 4, to: 1, name: "Odpověď", note: "A = 203.0.113.5", text: "Přijde IP adresa i doba platnosti (TTL). Resolver si ji po tu dobu uloží do cache, takže příště odpoví hned." },
  { from: 1, to: 0, name: "Hotovo", note: "203.0.113.5", text: "Klient dostane adresu a může navázat spojení se serverem. Celé to obvykle trvá jen desítky milisekund." },
];
export const DnsLab = () => <Ladder actors={["PC", "Resolver", "Kořen", ".cz", "Autorita"]} messages={DNS} tip="Klient se ptá rekurzivně, resolver iterativně." />;
