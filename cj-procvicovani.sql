begin;
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'cj', $mf$Procvičování: Tropy a figury$mf$, $mf$Básnické prostředky – co to je a jak je poznat$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'cj')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'cj', (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Tropy a figury$mf$, 'note', $mf$# Tropy a figury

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
Rým sdružený AABB, střídavý ABAB, obkročný ABBA. Trochej (– ∪), jamb (∪ –), daktyl (– ∪ ∪).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Tropy a figury$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'cj', c.ord - 1, c.content
from m, unnest(array[$mf$# Tropy a figury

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
Rým sdružený AABB, střídavý ABAB, obkročný ABBA. Trochej (– ∪), jamb (∪ –), daktyl (– ∪ ∪).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Celé město ztichlo.“ – jaký jde o prostředek?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["metafora","metonymie","oxymóron","epiteton"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Celé město ztichlo.“ – jaký jde o prostředek?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Město = lidé ve městě (vnitřní souvislost).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Noha stolu“ je příklad:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["metonymie","metafory","hyperboly","personifikace"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Noha stolu“ je příklad:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Přenesení na základě vnější podobnosti.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Výmluvné mlčení“ je příklad:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["oxymóronu","epitetu","eufemismu","litotes"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Výmluvné mlčení“ je příklad:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Byl to jen zvuk, byl to jen dech, byl to jen sen“ – opakování na začátku je:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["epifora","anafora","epizeuxis","gradace"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Byl to jen zvuk, byl to jen dech, byl to jen sen“ – opakování na začátku je:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Hvězdy na nás mrkaly.“$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["přirovnání","personifikace","ironie","synekdocha"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Hvězdy na nás mrkaly.“$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Už na tebe čekám věčnost!“$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["litotes","hyperbola","eufemismus","apostrofa"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Už na tebe čekám věčnost!“$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Usnul navěky.“ (místo zemřel)$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["eufemismus","ironie","metafora","elipsa"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Usnul navěky.“ (místo zemřel)$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Rýmové schéma ABAB se nazývá:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["sdružené","střídavé","obkročné","přerývané"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Rýmové schéma ABAB se nazývá:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$„Ó Měsíčku, kde jsi?“ – oslovení nepřítomného je:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["apostrofa","anafora","inverze","aliterace"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$„Ó Měsíčku, kde jsi?“ – oslovení nepřítomného je:$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Metafora$mf$, $mf$Přenesení pojmenování na základě vnější podobnosti$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Metafora$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Metonymie$mf$, $mf$Přenesení na základě vnitřní souvislosti (autor → dílo, místo → lidé)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Metonymie$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Synekdocha$mf$, $mf$Část za celek nebo celek za část$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Synekdocha$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Oxymóron$mf$, $mf$Spojení slov protikladného významu (živá mrtvola)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Oxymóron$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Epiteton$mf$, $mf$Básnický přívlastek (zlaté slunce)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Epiteton$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Litotes$mf$, $mf$Zápor opaku (není to špatné = je to dobré)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Litotes$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Anafora / epifora$mf$, $mf$Opakování slov na začátku / na konci veršů$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Anafora / epifora$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Epizeuxis$mf$, $mf$Opakování slova bezprostředně za sebou$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Epizeuxis$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Apostrofa$mf$, $mf$Básnické oslovení nepřítomné osoby nebo věci$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Apostrofa$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1), $mf$Rým AABB / ABAB / ABBA$mf$, $mf$sdružený / střídavý / obkročný$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Tropy a figury$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rým AABB / ABAB / ABBA$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'cj', $mf$Procvičování: Literární druhy a žánry$mf$, $mf$Lyrika, epika, drama a jejich žánry; kompozice, vypravěč, promluvy postav$mf$, 2,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'cj')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'cj', (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Literární druhy a žánry$mf$, 'note', $mf$# Literární druhy a žánry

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
- **Přímá řeč** (v uvozovkách), **nepřímá**, **polopřímá** (myšlenky postavy bez uvozovek v er-formě), **nevlastní přímá**, **vnitřní monolog**, **proud vědomí**.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Literární druhy a žánry$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'cj', c.ord - 1, c.content
from m, unnest(array[$mf$# Literární druhy a žánry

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
- **Přímá řeč** (v uvozovkách), **nepřímá**, **polopřímá** (myšlenky postavy bez uvozovek v er-formě), **nevlastní přímá**, **vnitřní monolog**, **proud vědomí**.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Kolik veršů má sonet?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["12","14","16","10"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik veršů má sonet?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Lyricko-epický žánr s tragickým koncem:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["romance","balada","óda","bajka"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Lyricko-epický žánr s tragickým koncem:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Vyprávění v 1. osobě se nazývá:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["er-forma","ich-forma","du-forma","polopřímá řeč"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyprávění v 1. osobě se nazývá:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Kompozice „příběh v příběhu“ se nazývá:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["retrospektivní","chronologická","rámcová","řetězová"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kompozice „příběh v příběhu“ se nazývá:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Který žánr patří do lyriky?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["novela","elegie","pověst","fraška"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Který žánr patří do lyriky?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Prozaický žánr kratší než román, s jednou dějovou linií a pointou:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["epos","novela","povídka v cyklu","kronika"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Prozaický žánr kratší než román, s jednou dějovou linií a pointou:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Fáze dramatu, kdy nastává obrat v ději:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["expozice","kolize","peripetie","katastrofa"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Fáze dramatu, kdy nastává obrat v ději:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Myšlenky postavy zapsané v er-formě bez uvozovek jsou:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["přímá řeč","polopřímá řeč","nepřímá řeč","dialog"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Myšlenky postavy zapsané v er-formě bez uvozovek jsou:$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Tři literární druhy$mf$, $mf$Lyrika, epika, drama$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Tři literární druhy$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Balada vs romance$mf$, $mf$Balada = tragický konec; romance = šťastný konec$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Balada vs romance$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Sonet$mf$, $mf$14 veršů: 2 čtyřverší + 2 trojverší$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Sonet$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Er-forma / ich-forma$mf$, $mf$Vypráví 3. osoba / 1. osoba$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Er-forma / ich-forma$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Polopřímá řeč$mf$, $mf$Myšlenky postavy v er-formě, bez uvozovek$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Polopřímá řeč$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Rámcová kompozice$mf$, $mf$Příběh vložený do jiného příběhu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rámcová kompozice$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1), $mf$Fáze dramatu$mf$, $mf$Expozice, kolize, krize, peripetie, katastrofa$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární druhy a žánry$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Fáze dramatu$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'cj', $mf$Procvičování: Literární směry a autoři$mf$, $mf$Přiřazení autorů a děl ke směrům a obdobím$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'cj')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'cj', (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Literární směry a autoři$mf$, 'note', $mf$# Literární směry a autoři – přehled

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

> Ústní maturita chce **zasadit dílo do kontextu**: doba, směr, další autoři té doby.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Literární směry a autoři$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'cj', c.ord - 1, c.content
from m, unnest(array[$mf$# Literární směry a autoři – přehled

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

> Ústní maturita chce **zasadit dílo do kontextu**: doba, směr, další autoři té doby.$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$K. H. Mácha (Máj) patří do:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["realismu","romantismu","klasicismu","symbolismu"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$K. H. Mácha (Máj) patří do:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Honoré de Balzac (Otec Goriot) je představitel:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["romantismu","realismu","naturalismu","renesance"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Honoré de Balzac (Otec Goriot) je představitel:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Émile Zola je hlavní představitel:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["naturalismu","romantismu","poetismu","klasicismu"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Émile Zola je hlavní představitel:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Autor díla Kytice z pověstí národních:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["K. H. Mácha","K. J. Erben","J. Neruda","B. Němcová"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Autor díla Kytice z pověstí národních:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Vítězslav Nezval je spojen se směrem:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["poetismus","realismus","romantismus","naturalismus"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vítězslav Nezval je spojen se směrem:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Kdo napsal román 1984?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["A. Huxley","G. Orwell","R. Bradbury","K. Čapek"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kdo napsal román 1984?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Autor Osudů dobrého vojáka Švejka za světové války:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["K. Čapek","J. Hašek","V. Vančura","B. Hrabal"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Autor Osudů dobrého vojáka Švejka za světové války:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Molière (Lakomec) patří do:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["renesance","klasicismu","romantismu","realismu"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Molière (Lakomec) patří do:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Prokletí básníci (Baudelaire, Verlaine, Rimbaud) – období:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["renesance","moderní směry přelomu 19. a 20. století","meziválečná avantgarda","beat generation"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Prokletí básníci (Baudelaire, Verlaine, Rimbaud) – období:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Kdo napsal Na západní frontě klid?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["E. Hemingway","E. M. Remarque","R. Rolland","H. Barbusse"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kdo napsal Na západní frontě klid?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Jack Kerouac (Na cestě) patří k:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["beat generation","ztracené generaci","romantismu","existencialismu"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Jack Kerouac (Na cestě) patří k:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Bohumil Hrabal napsal:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Žert","Ostře sledované vlaky","Spalovač mrtvol","Zbabělci"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Bohumil Hrabal napsal:$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Hlavní znak realismu:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["útěk do exotiky a snu","objektivní zobrazení skutečnosti a typických postav","jednota místa, času a děje","hra se slovy a obrazy"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Hlavní znak realismu:$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Autor díla R.U.R. (slovo robot):$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["K. Čapek","J. Hašek","V. Nezval","J. Wolker"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Autor díla R.U.R. (slovo robot):$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Slovo *robot* vymyslel jeho bratr Josef Čapek.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Romantismus – znaky$mf$, $mf$Cit, vzdor, rozpor ideálu a skutečnosti, romantický hrdina, exotika$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Romantismus – znaky$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Realismus – znaky$mf$, $mf$Objektivní, kritické zobrazení skutečnosti, typické postavy$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Realismus – znaky$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Naturalismus$mf$, $mf$Člověk určen dědičností a prostředím; Zola$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Naturalismus$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Čeští romantici$mf$, $mf$K. H. Mácha (Máj), K. J. Erben (Kytice)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Čeští romantici$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Prokletí básníci$mf$, $mf$Baudelaire, Verlaine, Rimbaud$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Prokletí básníci$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Ztracená generace$mf$, $mf$Hemingway, Remarque, Fitzgerald – po 1. sv. válce$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Ztracená generace$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Beat generation$mf$, $mf$Kerouac, Ginsberg – 50. léta USA$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Beat generation$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1), $mf$Poetismus$mf$, $mf$Česká meziválečná avantgarda – Nezval, Seifert$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Literární směry a autoři$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Poetismus$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'cj', $mf$Procvičování: Pravopis a mluvnice$mf$, $mf$Typické chyby z didaktického testu: i/y, s/z, mě/mně, čárky, slovní druhy, větné členy$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'cj')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'cj', (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Balíček – Procvičování: Pravopis a mluvnice$mf$, 'note', $mf$# Pravopis a mluvnice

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
Podmět, přísudek (slovesný / jmenný se sponou), předmět, přívlastek (shodný / neshodný), příslovečné určení (místa, času, způsobu, příčiny…), doplněk.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procvičování: Pravopis a mluvnice$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'cj', c.ord - 1, c.content
from m, unnest(array[$mf$# Pravopis a mluvnice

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
Podmět, přísudek (slovesný / jmenný se sponou), předmět, přívlastek (shodný / neshodný), příslovečné určení (místa, času, způsobu, příčiny…), doplněk.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Doplň: Děti si hrál_ na zahradě.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["i","y","a"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Doplň: Děti si hrál_ na zahradě.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Děti* jsou v množném čísle rodu ženského → příčestí končí na *-y*: děti si hrály.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Doplň: Chlapci a dívky běžel_ do školy.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["i","y"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Doplň: Chlapci a dívky běžel_ do školy.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Smíšený podmět s mužským životným → -i.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Doplň: Řekni to m_.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["ě (mě)","ně (mně)"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Doplň: Řekni to m_.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$3. pád (komu? čemu?) → mně.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Doplň: Bez m_ nikam nechoď.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["ě (mě)","ně (mně)"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Doplň: Bez m_ nikam nechoď.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$2. pád (koho? čeho?) → mě.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Které slovo je napsané správně?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["zčervenat","sčervenat","schoupnout","zběhnout se (ve významu sejít se)"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Které slovo je napsané správně?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Změna stavu → z-.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Ve větě „Rychle běžel domů.“ je slovo „rychle“:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["přídavné jméno","příslovce","sloveso","částice"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Ve větě „Rychle běžel domů.“ je slovo „rychle“:$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Ve které větě je čárka správně?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Přišel, a sedl si.","Je chudý, a přece šťastný.","Koupil jsem chleba, a mléko.","Šel domů, a večeřel."]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Ve které větě je čárka správně?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Odporovací poměr – před *a* je čárka.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Kolik slovních druhů je ohebných?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["4","5","6","10"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik slovních druhů je ohebných?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Ve větě „Bratr je lékař.“ je přísudek:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["slovesný","jmenný se sponou","neslovesný","složený slovesný"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Ve větě „Bratr je lékař.“ je přísudek:$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Doplň: Opice si navzájem v_skají srst.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["i (vískají)","ý (výskají)"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Doplň: Opice si navzájem v_skají srst.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Vískat* = probírat srst; *výskat* = radostně křičet.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$mě vs mně$mf$, $mf$mně = 3. a 6. pád (komu, o kom); mě = 2. a 4. pád (koho)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$mě vs mně$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Smíšený podmět s mužským životným$mf$, $mf$příčestí -i (chlapci a dívky šli)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Smíšený podmět s mužským životným$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$s- vs z- u sloves$mf$, $mf$s- = dolů, dohromady, dokonavost; z- = změna stavu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$s- vs z- u sloves$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Čárka před „a“$mf$, $mf$Jen v odporovacím nebo důsledkovém poměru, nebo na konci vložené věty$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Čárka před „a“$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Ohebné slovní druhy$mf$, $mf$Podstatná jména, přídavná jména, zájmena, číslovky, slovesa$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Ohebné slovní druhy$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Jmenný přísudek se sponou$mf$, $mf$být + jméno (Bratr je lékař.)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Jmenný přísudek se sponou$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1), $mf$Shodný vs neshodný přívlastek$mf$, $mf$Shodný se shoduje v pádě (červené auto); neshodný ne (auto souseda)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'cj' and lower(btrim(title)) = lower(btrim($mf$Procvičování: Pravopis a mluvnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Shodný vs neshodný přívlastek$mf$)));
commit;
