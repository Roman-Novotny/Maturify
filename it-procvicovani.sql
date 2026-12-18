begin;
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Číselné soustavy a jednotky$mf$, $mf$Převody mezi dvojkovou, desítkovou a šestnáctkovou soustavou, jednotky dat$mf$, 2,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Číselné soustavy a jednotky$mf$, 'note', $mf$# Číselné soustavy a jednotky

## Převody
- **Dvojková → desítková:** sečti mocniny dvojky u jedniček: \( 1011_2 = 8 + 2 + 1 = 11 \).
- **Desítková → dvojková:** opakovaně děl 2 a zbytky čti **odspodu**.
- **Šestnáctková:** 0–9, A=10 … F=15. Jedna hex číslice = **4 bity** (nibble): \( \text{F3}_{16} = 1111\,0011_2 \).
- Rychle: \( \text{FF}_{16} = 255 \), \( 100_{16} = 256 \).

## Mocniny dvojky
| 2⁰ | 2¹ | 2² | 2³ | 2⁴ | 2⁵ | 2⁶ | 2⁷ | 2⁸ | 2¹⁰ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 1024 |

## Jednotky
- 1 B (bajt) = 8 b (bitů).
- SI předpony: kB = 1000 B, MB = 10⁶ B. Binární: KiB = 1024 B, MiB = 1024² B.
- Rychlost sítě se udává v **bitech** za sekundu (Mb/s), velikost souboru v **bajtech** → dělit 8.

## Doplňkový kód (záporná čísla)
Invertuj bity a přičti 1: \( -5 \) v 8 bitech = \( 1111\,1011 \).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Číselné soustavy a jednotky$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Číselné soustavy a jednotky

## Převody
- **Dvojková → desítková:** sečti mocniny dvojky u jedniček: \( 1011_2 = 8 + 2 + 1 = 11 \).
- **Desítková → dvojková:** opakovaně děl 2 a zbytky čti **odspodu**.
- **Šestnáctková:** 0–9, A=10 … F=15. Jedna hex číslice = **4 bity** (nibble): \( \text{F3}_{16} = 1111\,0011_2 \).
- Rychle: \( \text{FF}_{16} = 255 \), \( 100_{16} = 256 \).

## Mocniny dvojky
| 2⁰ | 2¹ | 2² | 2³ | 2⁴ | 2⁵ | 2⁶ | 2⁷ | 2⁸ | 2¹⁰ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 1024 |

## Jednotky
- 1 B (bajt) = 8 b (bitů).
- SI předpony: kB = 1000 B, MB = 10⁶ B. Binární: KiB = 1024 B, MiB = 1024² B.
- Rychlost sítě se udává v **bitech** za sekundu (Mb/s), velikost souboru v **bajtech** → dělit 8.

## Doplňkový kód (záporná čísla)
Invertuj bity a přičti 1: \( -5 \) v 8 bitech = \( 1111\,1011 \).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Převeď 1101 0110 (dvojkově) do desítkové soustavy.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 214, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Převeď 1101 0110 (dvojkově) do desítkové soustavy.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 128 + 64 + 16 + 4 + 2 = 214 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Převeď 3F (šestnáctkově) do desítkové soustavy.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 63, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Převeď 3F (šestnáctkově) do desítkové soustavy.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 3 \cdot 16 + 15 = 63 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Převeď A7 (šestnáctkově) do desítkové soustavy.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 167, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Převeď A7 (šestnáctkově) do desítkové soustavy.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 10 \cdot 16 + 7 = 167 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Číslo 45 ve dvojkové soustavě:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["101101","110101","101011","100111"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Číslo 45 ve dvojkové soustavě:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 32 + 8 + 4 + 1 = 45 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Číslo 200 v šestnáctkové soustavě:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["C8","D0","C2","B8"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Číslo 200 v šestnáctkové soustavě:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 200 = 12 \cdot 16 + 8 \) → C8.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Kolik různých hodnot lze uložit do 10 bitů?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1024, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik různých hodnot lze uložit do 10 bitů?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2^{10} = 1024 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Soubor 500 MB stahuji rychlostí 100 Mb/s. Kolik sekund to trvá (bez režie)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 40, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Soubor 500 MB stahuji rychlostí 100 Mb/s. Kolik sekund to trvá (bez režie)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 500 \cdot 8 = 4000 \) Mb, \( 4000 : 100 = 40 \) s.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Kolik bajtů je 1 KiB?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1024, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik bajtů je 1 KiB?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$1 hex číslice = kolik bitů?$mf$, $mf$4 bity (nibble)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$1 hex číslice = kolik bitů?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$FF (hex) = ?$mf$, $mf$255 = 1111 1111$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$FF (hex) = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$1 B = ? b$mf$, $mf$8 bitů$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$1 B = ? b$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$kB vs KiB$mf$, $mf$kB = 1000 B, KiB = 1024 B$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$kB vs KiB$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Desítková → dvojková$mf$, $mf$Dělím 2, zbytky čtu odspodu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Desítková → dvojková$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1), $mf$Doplňkový kód$mf$, $mf$Invertuji bity a přičtu 1$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Číselné soustavy a jednotky$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Doplňkový kód$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: IPv4 adresace a podsítě$mf$, $mf$Třídy, masky, prefix, síťová a broadcast adresa, počet hostů, privátní rozsahy$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: IPv4 adresace a podsítě$mf$, 'note', $mf$# IPv4 adresace a podsítě

## Adresa a maska
- IPv4 = 32 bitů, 4 oktety. Maska určuje, která část je **síť** a která **host**.
- Prefix /24 = 255.255.255.0, /16 = 255.255.0.0, /26 = 255.255.255.192.
- **Počet použitelných hostů:** \( 2^{h} - 2 \), kde \( h = 32 - \text{prefix} \) (odečítám adresu sítě a broadcast).

## Postup výpočtu
1. Velikost bloku = \( 256 - \) hodnota masky v „zajímavém“ oktetu (/26 → 256 − 192 = **64**).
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
128 bitů, zápis hex po 16 bitech, zkracování nul (::), žádný broadcast (multicast), link-local fe80::/10.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: IPv4 adresace a podsítě$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# IPv4 adresace a podsítě

## Adresa a maska
- IPv4 = 32 bitů, 4 oktety. Maska určuje, která část je **síť** a která **host**.
- Prefix /24 = 255.255.255.0, /16 = 255.255.0.0, /26 = 255.255.255.192.
- **Počet použitelných hostů:** \( 2^{h} - 2 \), kde \( h = 32 - \text{prefix} \) (odečítám adresu sítě a broadcast).

## Postup výpočtu
1. Velikost bloku = \( 256 - \) hodnota masky v „zajímavém“ oktetu (/26 → 256 − 192 = **64**).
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
128 bitů, zápis hex po 16 bitech, zkracování nul (::), žádný broadcast (multicast), link-local fe80::/10.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Kolik použitelných adres hostů má síť s prefixem /27?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 30, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik použitelných adres hostů má síť s prefixem /27?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2^5 - 2 = 30 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Kolik použitelných adres hostů má síť /22?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1022, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik použitelných adres hostů má síť /22?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2^{10} - 2 = 1022 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Maska pro prefix /26:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["255.255.255.128","255.255.255.192","255.255.255.224","255.255.255.0"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Maska pro prefix /26:$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Síťová adresa pro 192.168.1.100/26:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["192.168.1.0","192.168.1.64","192.168.1.96","192.168.1.128"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Síťová adresa pro 192.168.1.100/26:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Bloky po 64: 0, 64, 128 → 100 leží v 64–127.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Broadcast pro 10.0.5.20/28:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["10.0.5.31","10.0.5.15","10.0.5.255","10.0.5.32"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Broadcast pro 10.0.5.20/28:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Blok 16: síť 10.0.5.16, broadcast 10.0.5.31.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Která adresa je privátní?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["172.32.1.1","172.20.10.5","11.0.0.1","193.168.1.1"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Která adresa je privátní?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$172.16.0.0/12 = 172.16.0.0–172.31.255.255.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$PC má adresu 169.254.33.10. Co to znamená?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Je v privátní síti 192.168","Nedostal adresu z DHCP (APIPA)","Je to loopback","Má veřejnou adresu"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$PC má adresu 169.254.33.10. Co to znamená?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Nejmenší prefix (nejmenší síť), do které se vejde 50 hostů:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["/25","/26","/27","/28"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Nejmenší prefix (nejmenší síť), do které se vejde 50 hostů:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$/26 dá 62 hostů, /27 jen 30.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Jaký prefix se typicky používá na sériové lince mezi dvěma routery?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["/24","/28","/30","/32"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Jaký prefix se typicky používá na sériové lince mezi dvěma routery?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$/30 = 2 použitelné adresy (dnes i /31).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Počet hostů v síti$mf$, $mf$2^(32 − prefix) − 2$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Počet hostů v síti$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$/24, /25, /26, /27 – hostů$mf$, $mf$254, 126, 62, 30$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$/24, /25, /26, /27 – hostů$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Privátní rozsahy IPv4$mf$, $mf$10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Privátní rozsahy IPv4$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$169.254.x.x$mf$, $mf$APIPA – zařízení nedostalo adresu z DHCP$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$169.254.x.x$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$127.0.0.1$mf$, $mf$Loopback (localhost)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$127.0.0.1$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Velikost bloku podsítě$mf$, $mf$256 − hodnota masky v daném oktetu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Velikost bloku podsítě$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$IPv6 – délka adresy$mf$, $mf$128 bitů$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$IPv6 – délka adresy$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1), $mf$Link-local IPv6$mf$, $mf$fe80::/10$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: IPv4 adresace a podsítě$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Link-local IPv6$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Model OSI a TCP/IP$mf$, $mf$Vrstvy, PDU, zařízení a protokoly na jednotlivých vrstvách, zapouzdření$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Model OSI a TCP/IP$mf$, 'note', $mf$# Model OSI a TCP/IP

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
- **UDP:** nespojovaný, bez potvrzení, rychlý (DNS, VoIP, streaming, hry).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Model OSI a TCP/IP$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Model OSI a TCP/IP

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
- **UDP:** nespojovaný, bez potvrzení, rychlý (DNS, VoIP, streaming, hry).$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Na které vrstvě OSI pracuje switch?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["fyzické","linkové","síťové","transportní"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na které vrstvě OSI pracuje switch?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Na které vrstvě OSI pracuje router?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["linkové","síťové","transportní","aplikační"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na které vrstvě OSI pracuje router?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Jak se jmenuje PDU na transportní vrstvě?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["rámec","paket","segment","bit"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Jak se jmenuje PDU na transportní vrstvě?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Jak se jmenuje PDU na linkové vrstvě?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["rámec","paket","segment","datagram"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Jak se jmenuje PDU na linkové vrstvě?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Který protokol je nespojovaný?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["TCP","UDP","HTTP","SSH"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který protokol je nespojovaný?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Pořadí zpráv TCP 3-way handshake:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["SYN, ACK, SYN-ACK","SYN, SYN-ACK, ACK","ACK, SYN, FIN","SYN, FIN, ACK"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Pořadí zpráv TCP 3-way handshake:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Na které vrstvě OSI probíhá šifrování a kódování dat?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["prezentační","relační","síťové","fyzické"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na které vrstvě OSI probíhá šifrování a kódování dat?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Kolik vrstev má model TCP/IP?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["3","4","5","7"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik vrstev má model TCP/IP?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Které adresy obsahuje hlavička rámce Ethernet?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["IP adresy","porty","MAC adresy","doménová jména"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Které adresy obsahuje hlavička rámce Ethernet?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Vrstvy OSI odspodu$mf$, $mf$fyzická, linková, síťová, transportní, relační, prezentační, aplikační$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vrstvy OSI odspodu$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$PDU podle vrstev (1–4)$mf$, $mf$bity, rámec, paket, segment$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$PDU podle vrstev (1–4)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Vrstva switche / routeru$mf$, $mf$switch = 2 (linková), router = 3 (síťová)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vrstva switche / routeru$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$TCP vs UDP$mf$, $mf$TCP spojovaný a spolehlivý; UDP nespojovaný a rychlý$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$TCP vs UDP$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$3-way handshake$mf$, $mf$SYN → SYN-ACK → ACK$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$3-way handshake$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1), $mf$Zapouzdření$mf$, $mf$data → segment → paket → rámec → bity$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Model OSI a TCP/IP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Zapouzdření$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Porty a síťové služby$mf$, $mf$Známé porty, DHCP, DNS, NAT, ARP$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Porty a síťové služby$mf$, 'note', $mf$# Porty a síťové služby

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
- **ICMP** – ping, traceroute, chybová hlášení.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Porty a síťové služby$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Porty a síťové služby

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
- **ICMP** – ping, traceroute, chybová hlášení.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Na jakém portu běží HTTPS?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 443, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na jakém portu běží HTTPS?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Na jakém portu běží SSH?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 22, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na jakém portu běží SSH?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Na jakém portu běží DNS?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 53, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na jakém portu běží DNS?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Na jakém portu běží RDP (vzdálená plocha Windows)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 3389, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na jakém portu běží RDP (vzdálená plocha Windows)?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Správné pořadí zpráv DHCP:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Discover, Offer, Request, Acknowledge","Request, Offer, Discover, Acknowledge","Offer, Discover, Acknowledge, Request","Discover, Request, Offer, Acknowledge"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Správné pořadí zpráv DHCP:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Který protokol zjišťuje MAC adresu podle IP adresy?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["DNS","ARP","DHCP","ICMP"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který protokol zjišťuje MAC adresu podle IP adresy?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Který DNS záznam určuje poštovní server domény?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["A","CNAME","MX","AAAA"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který DNS záznam určuje poštovní server domény?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Proč se nemá používat Telnet?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["je pomalý","posílá vše včetně hesla nešifrovaně","nefunguje přes TCP","funguje jen v IPv6"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Proč se nemá používat Telnet?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$Co dělá PAT (NAT overload)?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["přiděluje IP adresy","překládá mnoho privátních adres na jednu veřejnou pomocí portů","šifruje provoz","překládá jména na IP"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co dělá PAT (NAT overload)?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$HTTP / HTTPS port$mf$, $mf$80 / 443$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$HTTP / HTTPS port$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$SSH / Telnet port$mf$, $mf$22 / 23$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$SSH / Telnet port$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$DNS port$mf$, $mf$53 (UDP, větší přenosy TCP)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$DNS port$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$DHCP porty$mf$, $mf$67 server, 68 klient (UDP)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$DHCP porty$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$SMTP / POP3 / IMAP$mf$, $mf$25 / 110 / 143$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$SMTP / POP3 / IMAP$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$DORA$mf$, $mf$Discover, Offer, Request, Acknowledge (DHCP)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$DORA$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$ARP$mf$, $mf$Překlad IP → MAC v lokální síti$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$ARP$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1), $mf$DNS záznam A / AAAA / MX$mf$, $mf$IPv4 adresa / IPv6 adresa / poštovní server$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Porty a síťové služby$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$DNS záznam A / AAAA / MX$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Switching, VLAN a STP$mf$, $mf$Přepínání, MAC tabulka, VLAN, trunk, STP, EtherChannel, port security$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Switching, VLAN a STP$mf$, 'note', $mf$# Switching, VLAN a STP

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
- **Port security** – omezení počtu/konkrétních MAC na portu; akce shutdown/restrict/protect.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Switching, VLAN a STP$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Switching, VLAN a STP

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
- **Port security** – omezení počtu/konkrétních MAC na portu; akce shutdown/restrict/protect.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Co udělá switch s rámcem pro MAC adresu, kterou nemá v tabulce?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["zahodí ho","pošle ho na všechny porty kromě zdrojového","pošle ho routeru","vrátí ho odesílateli"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co udělá switch s rámcem pro MAC adresu, kterou nemá v tabulce?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Který standard označuje rámce na trunku?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["802.3","802.11","802.1Q","802.1X"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který standard označuje rámce na trunku?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Co je potřeba ke komunikaci mezi dvěma VLAN?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["hub","zařízení 3. vrstvy (router nebo L3 switch)","jen trunk","STP"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co je potřeba ke komunikaci mezi dvěma VLAN?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$K čemu slouží STP?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["k přidělení IP adres","k zabránění smyčkám na 2. vrstvě","ke šifrování","ke směrování mezi sítěmi"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$K čemu slouží STP?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Podle čeho se volí root bridge?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["nejvyšší IP adresa","nejnižší Bridge ID (priorita + MAC)","nejvíc portů","nejrychlejší linka"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Podle čeho se volí root bridge?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Kolik broadcastových domén vytvoří switch se 3 VLAN?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["1","3","podle počtu portů","0"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik broadcastových domén vytvoří switch se 3 VLAN?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Který protokol se používá pro standardní EtherChannel?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["LACP","OSPF","CDP","VTP"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který protokol se používá pro standardní EtherChannel?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Access vs trunk port$mf$, $mf$Access = jedna VLAN; trunk = více VLAN s tagem 802.1Q$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Access vs trunk port$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Native VLAN$mf$, $mf$VLAN, jejíž rámce jdou po trunku bez tagu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Native VLAN$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Router-on-a-stick$mf$, $mf$Směrování mezi VLAN přes subrozhraní jednoho portu routeru$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Router-on-a-stick$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$STP – účel$mf$, $mf$Zabraňuje smyčkám a broadcast storm blokováním redundantních linek$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$STP – účel$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Root bridge$mf$, $mf$Switch s nejnižším Bridge ID$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Root bridge$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$EtherChannel$mf$, $mf$Více fyzických linek jako jedna logická (LACP/PAgP)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$EtherChannel$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1), $mf$Port security$mf$, $mf$Omezení MAC adres na portu; při porušení shutdown/restrict/protect$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Switching, VLAN a STP$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Port security$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Směrování (routing)$mf$, $mf$Směrovací tabulka, statické a dynamické směrování, OSPF, RIP, administrativní vzdálenost$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Směrování (routing)$mf$, 'note', $mf$# Směrování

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
`ip route 192.168.2.0 255.255.255.0 10.0.0.2` – statická cesta do sítě 192.168.2.0/24 přes next-hop 10.0.0.2.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Směrování (routing)$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Směrování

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
`ip route 192.168.2.0 255.255.255.0 10.0.0.2` – statická cesta do sítě 192.168.2.0/24 přes next-hop 10.0.0.2.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Jaká je administrativní vzdálenost OSPF?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 110, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Jaká je administrativní vzdálenost OSPF?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Jaká je administrativní vzdálenost statické cesty?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Jaká je administrativní vzdálenost statické cesty?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Metrika protokolu RIP:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["šířka pásma","počet skoků (hop count)","zpoždění","cena podle Dijkstry"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Metrika protokolu RIP:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$OSPF je protokol typu:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["distance vector","link-state","path vector","statický"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$OSPF je protokol typu:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Co je 0.0.0.0/0 ve směrovací tabulce?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["loopback","výchozí cesta (default route)","broadcast","chyba konfigurace"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co je 0.0.0.0/0 ve směrovací tabulce?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Paket pro 10.1.1.5. V tabulce je 10.0.0.0/8 a 10.1.1.0/24. Kterou cestu router použije?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["10.0.0.0/8","10.1.1.0/24","obě střídavě","výchozí cestu"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Paket pro 10.1.1.5. V tabulce je 10.0.0.0/8 a 10.1.1.0/24. Kterou cestu router použije?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Nejdelší shoda prefixu vyhrává.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Jak se jmenuje páteřní oblast OSPF?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["area 1","area 0","backbone 100","area 255"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Jak se jmenuje páteřní oblast OSPF?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Který protokol směruje mezi autonomními systémy v internetu?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["OSPF","RIP","BGP","EIGRP"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který protokol směruje mezi autonomními systémy v internetu?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Longest prefix match$mf$, $mf$Router vybere cestu s nejdelším shodným prefixem$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Longest prefix match$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$AD: connected / static / OSPF / RIP$mf$, $mf$0 / 1 / 110 / 120$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$AD: connected / static / OSPF / RIP$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$RIP – metrika a limit$mf$, $mf$Počet skoků, max 15$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$RIP – metrika a limit$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$OSPF – metrika a algoritmus$mf$, $mf$Cena (šířka pásma), Dijkstra (SPF)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$OSPF – metrika a algoritmus$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Default route$mf$, $mf$0.0.0.0/0 – cesta pro všechno, co není v tabulce$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Default route$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1), $mf$Statická cesta (Cisco)$mf$, $mf$ip route <síť> <maska> <next-hop>$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Směrování (routing)$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Statická cesta (Cisco)$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Kybernetická bezpečnost$mf$, $mf$Typy útoků, malware, šifrování, autentizace, ochrana sítě$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Kybernetická bezpečnost$mf$, 'note', $mf$# Kybernetická bezpečnost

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
- **Hash** (SHA-256) – jednosměrný otisk, kontrola integrity, ukládání hesel (se solí).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Kybernetická bezpečnost$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Kybernetická bezpečnost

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
- **Hash** (SHA-256) – jednosměrný otisk, kontrola integrity, ukládání hesel (se solí).$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Co znamená „A“ v triádě CIA?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Authentication","Availability (dostupnost)","Authorization","Audit"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co znamená „A“ v triádě CIA?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Malware, který zašifruje data a požaduje výkupné:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["červ","ransomware","spyware","rootkit"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Malware, který zašifruje data a požaduje výkupné:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Který malware se šíří sítí sám, bez hostitelského souboru?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["virus","červ","trojský kůň","adware"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který malware se šíří sítí sám, bez hostitelského souboru?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Šifrování, kde se používá veřejný a soukromý klíč:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["symetrické","asymetrické","hashování","kódování Base64"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Šifrování, kde se používá veřejný a soukromý klíč:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Co zajišťuje hashovací funkce?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["důvěrnost dat","kontrolu integrity (otisk)","dostupnost","kompresi"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co zajišťuje hashovací funkce?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Útok zahlcením služby z mnoha počítačů najednou:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["MITM","DDoS","phishing","SQL injection"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Útok zahlcením služby z mnoha počítačů najednou:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Pravidlo zálohování 3-2-1 znamená:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["3 zálohy denně, 2 týdně, 1 měsíčně","3 kopie, 2 různá média, 1 mimo pracoviště","3 disky v RAID 2 a 1","3 hesla, 2 faktory, 1 účet"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Pravidlo zálohování 3-2-1 znamená:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Co je MFA?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["typ firewallu","ověření více nezávislými faktory","šifrovací algoritmus","protokol pro VPN"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co je MFA?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Triáda CIA$mf$, $mf$Důvěrnost, integrita, dostupnost$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Triáda CIA$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Phishing$mf$, $mf$Podvodná zpráva/web, který láká na zadání údajů$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Phishing$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Ransomware$mf$, $mf$Zašifruje data a chce výkupné$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Ransomware$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Virus vs červ$mf$, $mf$Virus potřebuje hostitelský soubor; červ se šíří sítí sám$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Virus vs červ$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Symetrické vs asymetrické šifrování$mf$, $mf$Jeden sdílený klíč (AES) vs pár veřejný/soukromý (RSA)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Symetrické vs asymetrické šifrování$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$IDS vs IPS$mf$, $mf$IDS útok jen detekuje; IPS ho i zablokuje$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$IDS vs IPS$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1), $mf$Zálohy 3-2-1$mf$, $mf$3 kopie, 2 média, 1 mimo místo$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Kybernetická bezpečnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Zálohy 3-2-1$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Elektrotechnika – obvody$mf$, $mf$Ohmův zákon, Kirchhoffovy zákony, zapojení rezistorů a kondenzátorů, výkon$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Elektrotechnika – obvody$mf$, 'note', $mf$# Elektrotechnika – obvody

## Ohmův zákon a výkon
$$U = R \cdot I \qquad P = U \cdot I = R I^2 = \frac{U^2}{R}$$
Jednotky: U [V], I [A], R [Ω], P [W]. Práce \( W = P \cdot t \) [J, Wh].

## Kirchhoffovy zákony
- **1. (proudový):** součet proudů do uzlu = součet proudů z uzlu.
- **2. (napěťový):** součet napětí v uzavřené smyčce = 0.

## Zapojení rezistorů
- **Sériově:** \( R = R_1 + R_2 + \ldots \) (stejný proud, napětí se dělí).
- **Paralelně:** \( \frac{1}{R} = \frac{1}{R_1} + \frac{1}{R_2} \); pro dva: \( R = \frac{R_1 R_2}{R_1 + R_2} \) (stejné napětí).
- **Dělič napětí:** \( U_2 = U \cdot \frac{R_2}{R_1 + R_2} \).

## Kondenzátory (opačně než rezistory)
Paralelně \( C = C_1 + C_2 \), sériově \( \frac{1}{C} = \frac{1}{C_1} + \frac{1}{C_2} \).

## Polovodiče v kostce
Dioda propouští proud jedním směrem (úbytek ~0,7 V u Si), LED potřebuje předřadný rezistor: \( R = \frac{U - U_{LED}}{I} \). Tranzistor = spínač/zesilovač (bipolární NPN/PNP, unipolární MOSFET).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Elektrotechnika – obvody$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Elektrotechnika – obvody

## Ohmův zákon a výkon
$$U = R \cdot I \qquad P = U \cdot I = R I^2 = \frac{U^2}{R}$$
Jednotky: U [V], I [A], R [Ω], P [W]. Práce \( W = P \cdot t \) [J, Wh].

## Kirchhoffovy zákony
- **1. (proudový):** součet proudů do uzlu = součet proudů z uzlu.
- **2. (napěťový):** součet napětí v uzavřené smyčce = 0.

## Zapojení rezistorů
- **Sériově:** \( R = R_1 + R_2 + \ldots \) (stejný proud, napětí se dělí).
- **Paralelně:** \( \frac{1}{R} = \frac{1}{R_1} + \frac{1}{R_2} \); pro dva: \( R = \frac{R_1 R_2}{R_1 + R_2} \) (stejné napětí).
- **Dělič napětí:** \( U_2 = U \cdot \frac{R_2}{R_1 + R_2} \).

## Kondenzátory (opačně než rezistory)
Paralelně \( C = C_1 + C_2 \), sériově \( \frac{1}{C} = \frac{1}{C_1} + \frac{1}{C_2} \).

## Polovodiče v kostce
Dioda propouští proud jedním směrem (úbytek ~0,7 V u Si), LED potřebuje předřadný rezistor: \( R = \frac{U - U_{LED}}{I} \). Tranzistor = spínač/zesilovač (bipolární NPN/PNP, unipolární MOSFET).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Rezistorem 220 Ω teče proud 0,05 A. Jaké je na něm napětí (V)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 11, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Rezistorem 220 Ω teče proud 0,05 A. Jaké je na něm napětí (V)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( U = 220 \cdot 0{,}05 = 11 \) V.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Spotřebič na 230 V má příkon 2 300 W. Jaký proud odebírá (A)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 10, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Spotřebič na 230 V má příkon 2 300 W. Jaký proud odebírá (A)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( I = P / U = 10 \) A.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Sériově zapojené rezistory 100 Ω, 220 Ω a 330 Ω. Celkový odpor (Ω)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 650, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Sériově zapojené rezistory 100 Ω, 220 Ω a 330 Ω. Celkový odpor (Ω)?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Paralelně zapojené rezistory 60 Ω a 30 Ω. Celkový odpor (Ω)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 20, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Paralelně zapojené rezistory 60 Ω a 30 Ω. Celkový odpor (Ω)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{60 \cdot 30}{90} = 20 \) Ω.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Dělič napětí: U = 12 V, R₁ = 10 kΩ, R₂ = 20 kΩ. Napětí na R₂ (V)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 8, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Dělič napětí: U = 12 V, R₁ = 10 kΩ, R₂ = 20 kΩ. Napětí na R₂ (V)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 12 \cdot \frac{20}{30} = 8 \) V.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$LED (2 V, 20 mA) na zdroji 5 V. Jaký předřadný rezistor (Ω)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 150, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$LED (2 V, 20 mA) na zdroji 5 V. Jaký předřadný rezistor (Ω)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{5 - 2}{0{,}02} = 150 \) Ω.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Kondenzátory 10 µF a 22 µF paralelně. Celková kapacita (µF)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 32, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kondenzátory 10 µF a 22 µF paralelně. Celková kapacita (µF)?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Rezistor 100 Ω, napětí 10 V. Výkon (W)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Rezistor 100 Ω, napětí 10 V. Výkon (W)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( P = U^2/R = 100/100 = 1 \) W.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Do uzlu vtékají proudy 2 A a 3 A, vytéká proud I a 1 A. Kolik je I?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["2 A","4 A","5 A","6 A"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Do uzlu vtékají proudy 2 A a 3 A, vytéká proud I a 1 A. Kolik je I?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$1. Kirchhoffův zákon: \( 2 + 3 = I + 1 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Ohmův zákon$mf$, $mf$U = R · I$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Ohmův zákon$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Elektrický výkon$mf$, $mf$P = U · I = R·I² = U²/R$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Elektrický výkon$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Rezistory sériově$mf$, $mf$R = R₁ + R₂ + …$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rezistory sériově$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Rezistory paralelně (dva)$mf$, $mf$R = R₁·R₂ / (R₁ + R₂)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rezistory paralelně (dva)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Kondenzátory paralelně$mf$, $mf$C = C₁ + C₂$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kondenzátory paralelně$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$1. Kirchhoffův zákon$mf$, $mf$Součet proudů do uzlu = součet proudů z uzlu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$1. Kirchhoffův zákon$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$2. Kirchhoffův zákon$mf$, $mf$Součet napětí v uzavřené smyčce = 0$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$2. Kirchhoffův zákon$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1), $mf$Předřadný rezistor LED$mf$, $mf$R = (U_zdroje − U_LED) / I$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Elektrotechnika – obvody$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Předřadný rezistor LED$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Logické obvody a Booleova algebra$mf$, $mf$Hradla, pravdivostní tabulky, De Morgan, klopné obvody$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Logické obvody a Booleova algebra$mf$, 'note', $mf$# Logické obvody

## Hradla
| hradlo | výstup 1, když… | zápis |
| --- | --- | --- |
| AND | oba vstupy 1 | \( A \cdot B \) |
| OR | aspoň jeden 1 | \( A + B \) |
| NOT | vstup 0 | \( \overline{A} \) |
| NAND | ne oba 1 | \( \overline{A \cdot B} \) |
| NOR | oba 0 | \( \overline{A + B} \) |
| XOR | vstupy různé | \( A \oplus B \) |

NAND a NOR jsou **univerzální** – lze z nich sestavit jakoukoli funkci.

## Booleova algebra
- \( A + 0 = A,\ A \cdot 1 = A,\ A + 1 = 1,\ A \cdot 0 = 0 \)
- \( A + \overline{A} = 1,\ A \cdot \overline{A} = 0 \), \( A + A \cdot B = A \) (absorpce)
- **De Morgan:** \( \overline{A \cdot B} = \overline{A} + \overline{B} \), \( \overline{A + B} = \overline{A} \cdot \overline{B} \)
- Minimalizace: **Karnaughova mapa**.

## Kombinační vs sekvenční
- **Kombinační** – výstup závisí jen na vstupech (sčítačka, multiplexor, dekodér).
- **Sekvenční** – mají paměť (klopné obvody **RS, D, JK, T**, čítače, registry).
- Pravdivostní tabulka pro \( n \) vstupů má \( 2^n \) řádků.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Logické obvody a Booleova algebra$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Logické obvody

## Hradla
| hradlo | výstup 1, když… | zápis |
| --- | --- | --- |
| AND | oba vstupy 1 | \( A \cdot B \) |
| OR | aspoň jeden 1 | \( A + B \) |
| NOT | vstup 0 | \( \overline{A} \) |
| NAND | ne oba 1 | \( \overline{A \cdot B} \) |
| NOR | oba 0 | \( \overline{A + B} \) |
| XOR | vstupy různé | \( A \oplus B \) |

NAND a NOR jsou **univerzální** – lze z nich sestavit jakoukoli funkci.

## Booleova algebra
- \( A + 0 = A,\ A \cdot 1 = A,\ A + 1 = 1,\ A \cdot 0 = 0 \)
- \( A + \overline{A} = 1,\ A \cdot \overline{A} = 0 \), \( A + A \cdot B = A \) (absorpce)
- **De Morgan:** \( \overline{A \cdot B} = \overline{A} + \overline{B} \), \( \overline{A + B} = \overline{A} \cdot \overline{B} \)
- Minimalizace: **Karnaughova mapa**.

## Kombinační vs sekvenční
- **Kombinační** – výstup závisí jen na vstupech (sčítačka, multiplexor, dekodér).
- **Sekvenční** – mají paměť (klopné obvody **RS, D, JK, T**, čítače, registry).
- Pravdivostní tabulka pro \( n \) vstupů má \( 2^n \) řádků.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Které hradlo dává 1 jen při různých vstupech?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["AND","OR","XOR","NAND"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Které hradlo dává 1 jen při různých vstupech?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Výstup NAND pro A = 1, B = 1:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["0","1","nedefinováno","závisí na předchozím stavu"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Výstup NAND pro A = 1, B = 1:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Výstup NOR pro A = 0, B = 0:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["0","1"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Výstup NOR pro A = 0, B = 0:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Podle De Morgana platí: negace (A · B) =$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Ā · B̄","Ā + B̄","A + B","negace (A + B)"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Podle De Morgana platí: negace (A · B) =$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Zjednoduš A + A·B:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["A","B","A·B","1"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Zjednoduš A + A·B:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Absorpce: \( A(1 + B) = A \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Kolik řádků má pravdivostní tabulka funkce se 4 vstupy?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 16, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik řádků má pravdivostní tabulka funkce se 4 vstupy?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Který obvod je sekvenční?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["multiplexor","polosčítačka","klopný obvod D","dekodér"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který obvod je sekvenční?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Která hradla jsou univerzální?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["AND a OR","NAND a NOR","XOR a XNOR","jen NOT"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Která hradla jsou univerzální?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$XOR$mf$, $mf$Výstup 1, když jsou vstupy různé$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$XOR$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$NAND$mf$, $mf$Výstup 0 jen když jsou oba vstupy 1$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$NAND$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$De Morgan 1$mf$, $mf$¬(A·B) = ¬A + ¬B$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$De Morgan 1$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$De Morgan 2$mf$, $mf$¬(A+B) = ¬A · ¬B$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$De Morgan 2$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Absorpce$mf$, $mf$A + A·B = A$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Absorpce$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Univerzální hradla$mf$, $mf$NAND a NOR$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Univerzální hradla$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1), $mf$Kombinační vs sekvenční obvod$mf$, $mf$Sekvenční má paměť (klopné obvody), kombinační ne$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Logické obvody a Booleova algebra$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kombinační vs sekvenční obvod$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Hardware počítače$mf$, $mf$CPU, paměti, sběrnice, úložiště, RAID, periferie$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Hardware počítače$mf$, 'note', $mf$# Hardware počítače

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
Po zapnutí proběhne **POST** (test hardwaru), pak UEFI najde zavaděč OS. UEFI podporuje GPT, Secure Boot.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Hardware počítače$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Hardware počítače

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
Po zapnutí proběhne **POST** (test hardwaru), pak UEFI najde zavaděč OS. UEFI podporuje GPT, Secure Boot.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Která část CPU provádí výpočty?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["řadič","ALU","cache","chipset"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Která část CPU provádí výpočty?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Která paměť je nejrychlejší?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["RAM","L1 cache","SSD","L3 cache"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Která paměť je nejrychlejší?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Registry jsou ještě rychlejší, ale z nabídky je to L1.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Který RAID nemá žádnou odolnost proti výpadku disku?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["RAID 0","RAID 1","RAID 5","RAID 10"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který RAID nemá žádnou odolnost proti výpadku disku?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$RAID 5 ze 4 disků po 2 TB: využitelná kapacita (TB)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 6, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$RAID 5 ze 4 disků po 2 TB: využitelná kapacita (TB)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Jeden disk připadne na paritu: \( (4 - 1) \cdot 2 = 6 \) TB.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$RAID 1 ze 2 disků po 1 TB: využitelná kapacita (TB)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$RAID 1 ze 2 disků po 1 TB: využitelná kapacita (TB)?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Přes jakou sběrnici je připojen NVMe SSD?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["SATA","PCIe","USB 2.0","IDE"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Přes jakou sběrnici je připojen NVMe SSD?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Co je volatilní paměť?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["ztratí obsah po odpojení napájení","nedá se přepisovat","je jen pro čtení","je na disku"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co je volatilní paměť?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Architektura s oddělenou pamětí pro program a data:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["von Neumannova","harvardská","RISC","CISC"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Architektura s oddělenou pamětí pro program a data:$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$ALU$mf$, $mf$Aritmeticko-logická jednotka – provádí výpočty$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$ALU$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$Hierarchie pamětí (rychlost)$mf$, $mf$registry > cache > RAM > SSD > HDD$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Hierarchie pamětí (rychlost)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$RAID 0 / 1$mf$, $mf$prokládání bez ochrany / zrcadlení$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$RAID 0 / 1$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$RAID 5$mf$, $mf$prokládání s paritou, min. 3 disky, vydrží výpadek 1 disku$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$RAID 5$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$von Neumann vs Harvard$mf$, $mf$Společná vs oddělená paměť pro program a data$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$von Neumann vs Harvard$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$POST$mf$, $mf$Power-On Self-Test – test HW po zapnutí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$POST$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1), $mf$UEFI vs BIOS$mf$, $mf$UEFI: GPT disky, Secure Boot, grafické rozhraní$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Hardware počítače$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$UEFI vs BIOS$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'it', $mf$Procvičování: Průmyslová automatizace$mf$, $mf$PLC, senzory, akční členy, regulace, průmyslové sítě, Průmysl 4.0$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'it')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'it', (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Průmyslová automatizace$mf$, 'note', $mf$# Průmyslová automatizace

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
Profibus, **Profinet**, Modbus, EtherCAT, OPC UA. Průmysl 4.0 = propojení strojů (IoT), data v reálném čase, digitální dvojče, prediktivní údržba, SCADA/MES/ERP.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Průmyslová automatizace$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'it', c.ord - 1, c.content
from m, unnest(array[$mf$# Průmyslová automatizace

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
Profibus, **Profinet**, Modbus, EtherCAT, OPC UA. Průmysl 4.0 = propojení strojů (IoT), data v reálném čase, digitální dvojče, prediktivní údržba, SCADA/MES/ERP.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Čím se liší regulace od ovládání?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["používá PLC","má zpětnou vazbu","je rychlejší","používá jen analogové signály"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Čím se liší regulace od ovládání?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Která složka PID regulátoru odstraňuje trvalou regulační odchylku?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["P","I","D","žádná"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Která složka PID regulátoru odstraňuje trvalou regulační odchylku?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Správné pořadí pracovního cyklu PLC:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["program → vstupy → výstupy","vstupy → program → výstupy","výstupy → vstupy → program","vstupy → výstupy → program"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Správné pořadí pracovního cyklu PLC:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Který senzor detekuje jen kovové předměty?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["kapacitní","indukční","optický","ultrazvukový"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který senzor detekuje jen kovové předměty?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Standardní proudová smyčka analogového signálu:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["0–5 mA","4–20 mA","10–50 mA","0–230 V"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Standardní proudová smyčka analogového signálu:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Začíná na 4 mA, takže jde poznat přerušení vodiče (0 mA).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Norma pro programovací jazyky PLC:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["IEC 61131-3","ISO 9001","IEEE 802.3","ČSN 33 2000"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Norma pro programovací jazyky PLC:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Který motor se natočí o přesný úhel podle počtu impulzů?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["asynchronní","krokový","stejnosměrný s komutátorem","lineární hydraulický"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který motor se natočí o přesný úhel podle počtu impulzů?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Co je prediktivní údržba?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["oprava až po poruše","údržba podle pevného kalendáře","údržba podle dat ze senzorů dřív, než porucha nastane","výměna celého stroje"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Co je prediktivní údržba?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Regulace$mf$, $mf$Řízení se zpětnou vazbou (uzavřená smyčka)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Regulace$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$PID – složky$mf$, $mf$P: velikost odchylky, I: odstraní trvalou odchylku, D: rychlost změny$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$PID – složky$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Cyklus PLC$mf$, $mf$Čtení vstupů → program → zápis výstupů$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Cyklus PLC$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Jazyky PLC (IEC 61131-3)$mf$, $mf$LD, FBD, ST, IL, SFC$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Jazyky PLC (IEC 61131-3)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Indukční vs kapacitní snímač$mf$, $mf$Indukční = jen kovy; kapacitní = i nekovy a kapaliny$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Indukční vs kapacitní snímač$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$4–20 mA$mf$, $mf$Standardní analogový proudový signál (4 mA = 0 %)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$4–20 mA$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1), $mf$Průmysl 4.0$mf$, $mf$Propojené stroje, data v reálném čase, digitální dvojče, prediktivní údržba$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'it' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Průmyslová automatizace$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Průmysl 4.0$mf$)));
commit;
