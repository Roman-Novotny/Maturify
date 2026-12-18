begin;
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Číselné obory, zlomky a mocniny$mf$, $mf$Zlomky, mocniny, odmocniny, absolutní hodnota, dělitelnost$mf$, 2,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Balíček – Číselné obory, zlomky a mocniny$mf$, 'note', $mf$# Číselné obory, zlomky a mocniny

## Číselné obory
\( \mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R} \) – přirozená, celá, racionální (zlomky), reálná čísla. Iracionální čísla (např. \( \sqrt{2}, \pi \)) nejdou zapsat zlomkem.

## Zlomky
- Sčítání: převést na **společný jmenovatel** (nejmenší společný násobek).
- Násobení: čitatel × čitatel, jmenovatel × jmenovatel.
- Dělení: násobíme **převrácenou hodnotou**: \( \frac{a}{b} : \frac{c}{d} = \frac{a}{b} \cdot \frac{d}{c} \).
- Složený zlomek: hlavní zlomková čára = dělení.

## Mocniny
$$a^m \cdot a^n = a^{m+n} \qquad \frac{a^m}{a^n} = a^{m-n} \qquad (a^m)^n = a^{mn}$$
$$a^0 = 1 \qquad a^{-n} = \frac{1}{a^n} \qquad a^{\frac{m}{n}} = \sqrt[n]{a^m}$$

## Odmocniny
- \( \sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b} \), ale **\( \sqrt{a+b} \neq \sqrt{a}+\sqrt{b} \)**.
- Usměrnění: \( \frac{1}{\sqrt{2}} = \frac{\sqrt{2}}{2} \).
- \( \sqrt{a^2} = |a| \).

## Absolutní hodnota
Vzdálenost čísla od nuly na číselné ose: \( |-5| = 5 \). \( |x - a| \) = vzdálenost čísel \( x \) a \( a \).

## Dělitelnost
- NSD (největší společný dělitel) a nsn (nejmenší společný násobek) přes rozklad na prvočísla.
- \( \text{NSD}(a,b) \cdot \text{nsn}(a,b) = a \cdot b \).

> **Tip k testu:** u zlomků nejdřív krátit, pak teprve násobit – ušetříš počítání a chyby.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and title = $mf$Balíček – Číselné obory, zlomky a mocniny$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Číselné obory, zlomky a mocniny

## Číselné obory
\( \mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R} \) – přirozená, celá, racionální (zlomky), reálná čísla. Iracionální čísla (např. \( \sqrt{2}, \pi \)) nejdou zapsat zlomkem.

## Zlomky
- Sčítání: převést na **společný jmenovatel** (nejmenší společný násobek).
- Násobení: čitatel × čitatel, jmenovatel × jmenovatel.
- Dělení: násobíme **převrácenou hodnotou**: \( \frac{a}{b} : \frac{c}{d} = \frac{a}{b} \cdot \frac{d}{c} \).
- Složený zlomek: hlavní zlomková čára = dělení.

## Mocniny
$$a^m \cdot a^n = a^{m+n} \qquad \frac{a^m}{a^n} = a^{m-n} \qquad (a^m)^n = a^{mn}$$
$$a^0 = 1 \qquad a^{-n} = \frac{1}{a^n} \qquad a^{\frac{m}{n}} = \sqrt[n]{a^m}$$

## Odmocniny
- \( \sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b} \), ale **\( \sqrt{a+b} \neq \sqrt{a}+\sqrt{b} \)**.
- Usměrnění: \( \frac{1}{\sqrt{2}} = \frac{\sqrt{2}}{2} \).
- \( \sqrt{a^2} = |a| \).

## Absolutní hodnota
Vzdálenost čísla od nuly na číselné ose: \( |-5| = 5 \). \( |x - a| \) = vzdálenost čísel \( x \) a \( a \).

## Dělitelnost
- NSD (největší společný dělitel) a nsn (nejmenší společný násobek) přes rozklad na prvočísla.
- \( \text{NSD}(a,b) \cdot \text{nsn}(a,b) = a \cdot b \).

> **Tip k testu:** u zlomků nejdřív krátit, pak teprve násobit – ušetříš počítání a chyby.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Vypočítej a výsledek zapiš desetinným číslem: 3/4 + 5/6 − 1/3$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1.25, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej a výsledek zapiš desetinným číslem: 3/4 + 5/6 − 1/3$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Společný jmenovatel 12: \( \frac{9}{12} + \frac{10}{12} - \frac{4}{12} = \frac{15}{12} = \frac{5}{4} = 1{,}25 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Vypočítej: (2/3) : (4/9)  (zapiš desetinným číslem)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1.5, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej: (2/3) : (4/9)  (zapiš desetinným číslem)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{2}{3} \cdot \frac{9}{4} = \frac{18}{12} = \frac{3}{2} = 1{,}5 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Vypočítej: 2⁵ · 2⁻³$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 4, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej: 2⁵ · 2⁻³$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2^{5+(-3)} = 2^2 = 4 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Vypočítej: 27^(2/3)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 9, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej: 27^(2/3)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 27^{2/3} = (\sqrt[3]{27})^2 = 3^2 = 9 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Urči nejmenší společný násobek čísel 12 a 18.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 36, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Urči nejmenší společný násobek čísel 12 a 18.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 12 = 2^2 \cdot 3,\ 18 = 2 \cdot 3^2 \) → nsn \( = 2^2 \cdot 3^2 = 36 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Urči největší společný dělitel čísel 84 a 120.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 12, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Urči největší společný dělitel čísel 84 a 120.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 84 = 2^2 \cdot 3 \cdot 7,\ 120 = 2^3 \cdot 3 \cdot 5 \) → NSD \( = 2^2 \cdot 3 = 12 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Které z čísel je iracionální?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["√16","0,333…","√8","−7/3"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Které z čísel je iracionální?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{8} = 2\sqrt{2} \) nejde zapsat zlomkem. \( \sqrt{16} = 4 \) a periodické číslo jsou racionální.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Kolik je |3 − 7| − |−2|?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["−6","2","6","−2"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik je |3 − 7| − |−2|?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( |{-4}| - 2 = 4 - 2 = 2 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Vypočítej: √50 · √2$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 10, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej: √50 · √2$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{50 \cdot 2} = \sqrt{100} = 10 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$aᵐ · aⁿ = ?$mf$, $mf$aᵐ⁺ⁿ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$aᵐ · aⁿ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$aᵐ : aⁿ = ?$mf$, $mf$aᵐ⁻ⁿ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$aᵐ : aⁿ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$(aᵐ)ⁿ = ?$mf$, $mf$aᵐ·ⁿ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$(aᵐ)ⁿ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$a⁻ⁿ = ?$mf$, $mf$1 / aⁿ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$a⁻ⁿ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$a^(m/n) = ?$mf$, $mf$n-tá odmocnina z aᵐ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$a^(m/n) = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Dělení zlomkem$mf$, $mf$Násobím převrácenou hodnotou: (a/b) : (c/d) = (a/b) · (d/c)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Dělení zlomkem$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$√(a²) = ?$mf$, $mf$|a| (absolutní hodnota)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$√(a²) = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1), $mf$Vztah NSD a nsn$mf$, $mf$NSD(a,b) · nsn(a,b) = a · b$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Číselné obory, zlomky a mocniny$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vztah NSD a nsn$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Procenta a slovní úlohy$mf$, $mf$Procenta, poměr, úměrnost, jednoduché a složené úrokování$mf$, 2,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Balíček – Procenta a slovní úlohy$mf$, 'note', $mf$# Procenta a slovní úlohy

## Procenta
- 1 % = setina celku. **Základ** \( z \), **počet procent** \( p \), **procentová část** \( č \):
$$č = \frac{p}{100} \cdot z$$
- Zvýšení o \( p \) %: násobím \( (1 + \frac{p}{100}) \). Snížení o \( p \) %: násobím \( (1 - \frac{p}{100}) \).
- **Pozor:** zdražení o 20 % a pak zlevnění o 20 % **není** původní cena (\( 1{,}2 \cdot 0{,}8 = 0{,}96 \)).

## Poměr a úměrnost
- Rozdělit 120 v poměru 2 : 3 → 5 dílů po 24 → 48 a 72.
- **Přímá úměrnost:** \( y = k \cdot x \) (dvojnásobek → dvojnásobek).
- **Nepřímá úměrnost:** \( y = \frac{k}{x} \) (2× víc dělníků → poloviční čas).

## Úrokování
- Jednoduché: \( K_n = K_0 (1 + n \cdot i) \)
- Složené: \( K_n = K_0 (1 + i)^n \), kde \( i \) = úroková míra (např. 3 % = 0,03).
- Daň z úroku 15 %: čistý úrok = 0,85 × hrubý úrok.

## Slovní úlohy – postup
1. Označ neznámou (co přesně hledám, v jakých jednotkách).
2. Sestav rovnici z textu.
3. Vyřeš a **zkontroluj dosazením do textu**, ne do rovnice.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and title = $mf$Balíček – Procenta a slovní úlohy$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Procenta a slovní úlohy

## Procenta
- 1 % = setina celku. **Základ** \( z \), **počet procent** \( p \), **procentová část** \( č \):
$$č = \frac{p}{100} \cdot z$$
- Zvýšení o \( p \) %: násobím \( (1 + \frac{p}{100}) \). Snížení o \( p \) %: násobím \( (1 - \frac{p}{100}) \).
- **Pozor:** zdražení o 20 % a pak zlevnění o 20 % **není** původní cena (\( 1{,}2 \cdot 0{,}8 = 0{,}96 \)).

## Poměr a úměrnost
- Rozdělit 120 v poměru 2 : 3 → 5 dílů po 24 → 48 a 72.
- **Přímá úměrnost:** \( y = k \cdot x \) (dvojnásobek → dvojnásobek).
- **Nepřímá úměrnost:** \( y = \frac{k}{x} \) (2× víc dělníků → poloviční čas).

## Úrokování
- Jednoduché: \( K_n = K_0 (1 + n \cdot i) \)
- Složené: \( K_n = K_0 (1 + i)^n \), kde \( i \) = úroková míra (např. 3 % = 0,03).
- Daň z úroku 15 %: čistý úrok = 0,85 × hrubý úrok.

## Slovní úlohy – postup
1. Označ neznámou (co přesně hledám, v jakých jednotkách).
2. Sestav rovnici z textu.
3. Vyřeš a **zkontroluj dosazením do textu**, ne do rovnice.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Kolik je 15 % z 840?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 126, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik je 15 % z 840?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 0{,}15 \cdot 840 = 126 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Cena 2 400 Kč se zvýšila o 20 % a potom snížila o 20 %. Jaká je výsledná cena v Kč?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2304, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Cena 2 400 Kč se zvýšila o 20 % a potom snížila o 20 %. Jaká je výsledná cena v Kč?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2400 \cdot 1{,}2 \cdot 0{,}8 = 2304 \) Kč – o 4 % méně než původně.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Po slevě 30 % stojí bunda 1 750 Kč. Kolik stála původně (Kč)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2500, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Po slevě 30 % stojí bunda 1 750 Kč. Kolik stála původně (Kč)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 0{,}7 \cdot x = 1750 \Rightarrow x = 2500 \) Kč.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Rozděl 450 Kč v poměru 4 : 5. Kolik Kč připadne na větší díl?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 250, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Rozděl 450 Kč v poměru 4 : 5. Kolik Kč připadne na větší díl?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$9 dílů po 50 Kč → 200 a 250 Kč.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$6 dělníků udělá práci za 10 dní. Za kolik dní ji udělá 4 dělníci (stejným tempem)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 15, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$6 dělníků udělá práci za 10 dní. Za kolik dní ji udělá 4 dělníci (stejným tempem)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Nepřímá úměrnost: \( 6 \cdot 10 = 60 \) dělnodní, \( 60 : 4 = 15 \) dní.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Vklad 50 000 Kč, složené úročení 4 % ročně (bez daně). Kolik Kč bude na účtu po 2 letech?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 54080, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vklad 50 000 Kč, složené úročení 4 % ročně (bez daně). Kolik Kč bude na účtu po 2 letech?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 50000 \cdot 1{,}04^2 = 50000 \cdot 1{,}0816 = 54\,080 \) Kč.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Číslo se zvětšilo z 80 na 100. O kolik procent?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["o 20 %","o 25 %","o 80 %","o 125 %"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Číslo se zvětšilo z 80 na 100. O kolik procent?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Základ je **původní** hodnota: \( 20 : 80 = 0{,}25 = 25 \) %.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Mapa má měřítko 1 : 25 000. Kolik km ve skutečnosti odpovídá 8 cm na mapě?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Mapa má měřítko 1 : 25 000. Kolik km ve skutečnosti odpovídá 8 cm na mapě?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 8 \cdot 25000 = 200\,000 \) cm = 2 000 m = 2 km.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Procentová část$mf$, $mf$č = (p/100) · z$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Procentová část$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Zvýšení o p %$mf$, $mf$násobím (1 + p/100), např. +15 % → · 1,15$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Zvýšení o p %$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Snížení o p %$mf$, $mf$násobím (1 − p/100), např. −30 % → · 0,7$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Snížení o p %$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Složené úročení$mf$, $mf$Kₙ = K₀ · (1 + i)ⁿ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Složené úročení$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Jednoduché úročení$mf$, $mf$Kₙ = K₀ · (1 + n·i)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Jednoduché úročení$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Nepřímá úměrnost$mf$, $mf$y = k / x – součin x·y je stálý$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Nepřímá úměrnost$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1), $mf$Procentní změna$mf$, $mf$(nová − stará) / stará · 100 %$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Procenta a slovní úlohy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Procentní změna$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Algebraické výrazy a vzorce$mf$, $mf$Úpravy výrazů, rozklad na součin, lomené výrazy, podmínky$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Balíček – Algebraické výrazy a vzorce$mf$, 'note', $mf$# Algebraické výrazy a vzorce

## Vzorce pro zkrácené násobení
$$(a+b)^2 = a^2 + 2ab + b^2$$
$$(a-b)^2 = a^2 - 2ab + b^2$$
$$a^2 - b^2 = (a+b)(a-b)$$
$$(a \pm b)^3 = a^3 \pm 3a^2b + 3ab^2 \pm b^3$$
$$a^3 \pm b^3 = (a \pm b)(a^2 \mp ab + b^2)$$

## Rozklad na součin
1. **Vytknout** společného činitele: \( 6x^2 - 9x = 3x(2x - 3) \).
2. **Vzorec**: \( x^2 - 16 = (x-4)(x+4) \).
3. **Kvadratický trojčlen**: \( x^2 + 5x + 6 = (x+2)(x+3) \) – hledám čísla se součinem 6 a součtem 5.

## Lomené výrazy
- **Podmínky:** jmenovatel ≠ 0 (piš je hned na začátku, platí pro celý postup).
- Krátit jde jen **součin**, ne součet: \( \frac{x+2}{x} \) nejde krátit \( x \).
- Sčítání přes společný jmenovatel, dělení = násobení převrácenou hodnotou (+ další podmínka: čitatel dělitele ≠ 0).

## Vyjádření neznámé ze vzorce
Postupně „odbaluj“ opačnými operacemi: \( S = \frac{(a+c) \cdot v}{2} \Rightarrow v = \frac{2S}{a+c} \).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and title = $mf$Balíček – Algebraické výrazy a vzorce$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Algebraické výrazy a vzorce

## Vzorce pro zkrácené násobení
$$(a+b)^2 = a^2 + 2ab + b^2$$
$$(a-b)^2 = a^2 - 2ab + b^2$$
$$a^2 - b^2 = (a+b)(a-b)$$
$$(a \pm b)^3 = a^3 \pm 3a^2b + 3ab^2 \pm b^3$$
$$a^3 \pm b^3 = (a \pm b)(a^2 \mp ab + b^2)$$

## Rozklad na součin
1. **Vytknout** společného činitele: \( 6x^2 - 9x = 3x(2x - 3) \).
2. **Vzorec**: \( x^2 - 16 = (x-4)(x+4) \).
3. **Kvadratický trojčlen**: \( x^2 + 5x + 6 = (x+2)(x+3) \) – hledám čísla se součinem 6 a součtem 5.

## Lomené výrazy
- **Podmínky:** jmenovatel ≠ 0 (piš je hned na začátku, platí pro celý postup).
- Krátit jde jen **součin**, ne součet: \( \frac{x+2}{x} \) nejde krátit \( x \).
- Sčítání přes společný jmenovatel, dělení = násobení převrácenou hodnotou (+ další podmínka: čitatel dělitele ≠ 0).

## Vyjádření neznámé ze vzorce
Postupně „odbaluj“ opačnými operacemi: \( S = \frac{(a+c) \cdot v}{2} \Rightarrow v = \frac{2S}{a+c} \).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Roznásob: (2x − 3)²$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["4x² − 9","4x² − 6x + 9","4x² − 12x + 9","2x² − 12x + 9"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Roznásob: (2x − 3)²$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( (2x)^2 - 2 \cdot 2x \cdot 3 + 3^2 = 4x^2 - 12x + 9 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Rozlož na součin: 9a² − 25$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["(3a − 5)²","(3a − 5)(3a + 5)","(9a − 25)(9a + 25)","nejde rozložit"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Rozlož na součin: 9a² − 25$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Rozdíl čtverců: \( (3a)^2 - 5^2 = (3a-5)(3a+5) \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Rozlož: x² − x − 12$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["(x − 4)(x + 3)","(x + 4)(x − 3)","(x − 6)(x + 2)","(x − 12)(x + 1)"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Rozlož: x² − x − 12$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Součin −12, součet −1: čísla −4 a 3.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Pro která x má smysl výraz (x + 1) / (x² − 4)?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["x ≠ −1","x ≠ 2","x ≠ ±2","x ≠ 4"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Pro která x má smysl výraz (x + 1) / (x² − 4)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( x^2 - 4 = (x-2)(x+2) \neq 0 \Rightarrow x \neq \pm 2 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Zjednoduš (pro x ≠ ±3): (x² − 9) / (x² + 3x)$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["(x − 3)/x","−3/x","(x + 3)/x","x − 3"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Zjednoduš (pro x ≠ ±3): (x² − 9) / (x² + 3x)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{(x-3)(x+3)}{x(x+3)} = \frac{x-3}{x} \) (navíc \( x \neq 0 \)).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Hodnota výrazu a² − 2ab + b² pro a = 7, b = 4?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 9, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Hodnota výrazu a² − 2ab + b² pro a = 7, b = 4?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( (a-b)^2 = 3^2 = 9 \) – rychleji přes vzorec.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Ze vzorce V = (1/3)·π·r²·v vyjádři v.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["v = 3V / (π r²)","v = V / (3π r²)","v = 3π r² / V","v = (V − π r²)/3"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Ze vzorce V = (1/3)·π·r²·v vyjádři v.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Vynásobím 3, vydělím \( \pi r^2 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$(a + b)² = ?$mf$, $mf$a² + 2ab + b²$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$(a + b)² = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$(a − b)² = ?$mf$, $mf$a² − 2ab + b²$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$(a − b)² = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$a² − b² = ?$mf$, $mf$(a + b)(a − b)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$a² − b² = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$a³ − b³ = ?$mf$, $mf$(a − b)(a² + ab + b²)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$a³ − b³ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$a³ + b³ = ?$mf$, $mf$(a + b)(a² − ab + b²)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$a³ + b³ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Co se smí krátit v lomeném výrazu?$mf$, $mf$Jen činitele (součin), nikdy sčítance.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Co se smí krátit v lomeném výrazu?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1), $mf$Kdy psát podmínky u lomeného výrazu?$mf$, $mf$Hned na začátku: každý jmenovatel ≠ 0, u dělení i čitatel dělitele ≠ 0.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Algebraické výrazy a vzorce$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kdy psát podmínky u lomeného výrazu?$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Lineární rovnice, nerovnice a soustavy$mf$, $mf$Lineární rovnice a nerovnice, soustavy dvou rovnic, rovnice s parametrem$mf$, 2,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Balíček – Lineární rovnice, nerovnice a soustavy$mf$, 'note', $mf$# Lineární rovnice, nerovnice a soustavy

## Lineární rovnice
Ekvivalentní úpravy: přičíst/odečíst totéž, násobit/dělit **nenulovým** číslem.
- Výsledek \( 0 = 5 \) → **žádné řešení**; \( 0 = 0 \) → **nekonečně mnoho** řešení.

## Lineární nerovnice
Stejně jako rovnice, **ale** při násobení/dělení **záporným číslem se otáčí znaménko**.
- \( -2x < 6 \Rightarrow x > -3 \Rightarrow x \in (-3; \infty) \).
- Interval: kulatá závorka = krajní bod nepatří, hranatá = patří.

## Soustava dvou rovnic
- **Dosazovací metoda:** vyjádřím jednu neznámou a dosadím.
- **Sčítací metoda:** vynásobím rovnice tak, aby se po sečtení jedna neznámá odečetla.
- Geometricky: průsečík dvou přímek (rovnoběžky = bez řešení, totožné = nekonečně mnoho).

## Rovnice s absolutní hodnotou
\( |x - 2| = 5 \Rightarrow x - 2 = 5 \) nebo \( x - 2 = -5 \Rightarrow x \in \{7; -3\} \).

> **Zkouška** dosazením je u testu rychlá jistota – vždy ji udělej.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and title = $mf$Balíček – Lineární rovnice, nerovnice a soustavy$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Lineární rovnice, nerovnice a soustavy

## Lineární rovnice
Ekvivalentní úpravy: přičíst/odečíst totéž, násobit/dělit **nenulovým** číslem.
- Výsledek \( 0 = 5 \) → **žádné řešení**; \( 0 = 0 \) → **nekonečně mnoho** řešení.

## Lineární nerovnice
Stejně jako rovnice, **ale** při násobení/dělení **záporným číslem se otáčí znaménko**.
- \( -2x < 6 \Rightarrow x > -3 \Rightarrow x \in (-3; \infty) \).
- Interval: kulatá závorka = krajní bod nepatří, hranatá = patří.

## Soustava dvou rovnic
- **Dosazovací metoda:** vyjádřím jednu neznámou a dosadím.
- **Sčítací metoda:** vynásobím rovnice tak, aby se po sečtení jedna neznámá odečetla.
- Geometricky: průsečík dvou přímek (rovnoběžky = bez řešení, totožné = nekonečně mnoho).

## Rovnice s absolutní hodnotou
\( |x - 2| = 5 \Rightarrow x - 2 = 5 \) nebo \( x - 2 = -5 \Rightarrow x \in \{7; -3\} \).

> **Zkouška** dosazením je u testu rychlá jistota – vždy ji udělej.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Vyřeš: 3(x − 2) = 2x + 5$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 11, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyřeš: 3(x − 2) = 2x + 5$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 3x - 6 = 2x + 5 \Rightarrow x = 11 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Vyřeš: x/2 − (x − 1)/3 = 2$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 10, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyřeš: x/2 − (x − 1)/3 = 2$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$·6: \( 3x - 2(x-1) = 12 \Rightarrow x + 2 = 12 \Rightarrow x = 10 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Řešení nerovnice 5 − 2x ≥ 11:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["x ≥ −3","x ≤ −3","x ≥ 3","x ≤ 3"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Řešení nerovnice 5 − 2x ≥ 11:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( -2x \ge 6 \) → dělím −2, otočím: \( x \le -3 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Soustava: x + y = 10, x − y = 4. Urči x.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 7, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Soustava: x + y = 10, x − y = 4. Urči x.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Sečtu: \( 2x = 14 \Rightarrow x = 7,\ y = 3 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Soustava: 2x + 3y = 12, x − y = 1. Urči y.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Soustava: 2x + 3y = 12, x − y = 1. Urči y.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( x = y + 1 \Rightarrow 2y + 2 + 3y = 12 \Rightarrow y = 2 \) (a \( x = 3 \)).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Kolik řešení má rovnice 2(x + 3) = 2x + 5?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["jedno","žádné","nekonečně mnoho","dvě"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik řešení má rovnice 2(x + 3) = 2x + 5?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2x + 6 = 2x + 5 \Rightarrow 6 = 5 \) – spor, žádné řešení.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Řešení rovnice |x + 1| = 4:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["x = 3","x ∈ {3; −5}","x ∈ {−3; 5}","x = −5"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Řešení rovnice |x + 1| = 4:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( x + 1 = 4 \) nebo \( x + 1 = -4 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$V kleci jsou králíci a slepice, dohromady 20 hlav a 56 noh. Kolik je králíků?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 8, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$V kleci jsou králíci a slepice, dohromady 20 hlav a 56 noh. Kolik je králíků?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( k + s = 20,\ 4k + 2s = 56 \Rightarrow 2k = 16 \Rightarrow k = 8 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Kdy se v nerovnici otáčí znaménko?$mf$, $mf$Při násobení nebo dělení záporným číslem.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kdy se v nerovnici otáčí znaménko?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Rovnice vyjde 0 = 5$mf$, $mf$Spor → žádné řešení.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rovnice vyjde 0 = 5$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Rovnice vyjde 0 = 0$mf$, $mf$Nekonečně mnoho řešení (každé x).$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rovnice vyjde 0 = 0$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Interval (a; b⟩$mf$, $mf$a nepatří, b patří.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Interval (a; b⟩$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$Sčítací metoda$mf$, $mf$Upravím rovnice tak, aby se po sečtení jedna neznámá vyrušila.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Sčítací metoda$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1), $mf$|x − a| = c (c > 0)$mf$, $mf$x − a = c nebo x − a = −c$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Lineární rovnice, nerovnice a soustavy$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$|x − a| = c (c > 0)$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Kvadratické rovnice a nerovnice$mf$, $mf$Diskriminant, Vietovy vzorce, rozklad, kvadratické nerovnice$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Balíček – Kvadratické rovnice a nerovnice$mf$, 'note', $mf$# Kvadratické rovnice a nerovnice

## Obecný tvar
\( ax^2 + bx + c = 0,\ a \neq 0 \)
$$D = b^2 - 4ac \qquad x_{1,2} = \frac{-b \pm \sqrt{D}}{2a}$$
- \( D > 0 \): dva kořeny, \( D = 0 \): jeden (dvojnásobný), \( D < 0 \): žádný reálný.

## Neúplné rovnice (bez diskriminantu)
- \( ax^2 + bx = 0 \): vytknu \( x(ax + b) = 0 \Rightarrow x = 0 \) nebo \( x = -\frac{b}{a} \).
- \( ax^2 + c = 0 \): \( x^2 = -\frac{c}{a} \).

## Vietovy vzorce (pro \( x^2 + px + q = 0 \))
\( x_1 + x_2 = -p,\quad x_1 \cdot x_2 = q \). Rozklad: \( a(x - x_1)(x - x_2) \).

## Kvadratická nerovnice
1. Najdu kořeny (nulové body).
2. Parabola \( a > 0 \) je „usměvavá“: **záporná mezi kořeny**, kladná vně.
3. Např. \( x^2 - 5x + 6 < 0 \Rightarrow x \in (2; 3) \).

## Rovnice s neznámou ve jmenovateli / pod odmocninou
- Ve jmenovateli: nejdřív podmínky, nakonec zkontrolovat.
- Pod odmocninou: umocnění **není ekvivalentní** → **zkouška je povinná**.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and title = $mf$Balíček – Kvadratické rovnice a nerovnice$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Kvadratické rovnice a nerovnice

## Obecný tvar
\( ax^2 + bx + c = 0,\ a \neq 0 \)
$$D = b^2 - 4ac \qquad x_{1,2} = \frac{-b \pm \sqrt{D}}{2a}$$
- \( D > 0 \): dva kořeny, \( D = 0 \): jeden (dvojnásobný), \( D < 0 \): žádný reálný.

## Neúplné rovnice (bez diskriminantu)
- \( ax^2 + bx = 0 \): vytknu \( x(ax + b) = 0 \Rightarrow x = 0 \) nebo \( x = -\frac{b}{a} \).
- \( ax^2 + c = 0 \): \( x^2 = -\frac{c}{a} \).

## Vietovy vzorce (pro \( x^2 + px + q = 0 \))
\( x_1 + x_2 = -p,\quad x_1 \cdot x_2 = q \). Rozklad: \( a(x - x_1)(x - x_2) \).

## Kvadratická nerovnice
1. Najdu kořeny (nulové body).
2. Parabola \( a > 0 \) je „usměvavá“: **záporná mezi kořeny**, kladná vně.
3. Např. \( x^2 - 5x + 6 < 0 \Rightarrow x \in (2; 3) \).

## Rovnice s neznámou ve jmenovateli / pod odmocninou
- Ve jmenovateli: nejdřív podmínky, nakonec zkontrolovat.
- Pod odmocninou: umocnění **není ekvivalentní** → **zkouška je povinná**.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Kořeny rovnice x² − 7x + 10 = 0:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["2 a 5","−2 a −5","1 a 10","−1 a 10"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kořeny rovnice x² − 7x + 10 = 0:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Součet 7, součin 10 → 2 a 5.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Diskriminant rovnice 2x² − 3x − 5 = 0?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 49, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Diskriminant rovnice 2x² − 3x − 5 = 0?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( D = 9 + 40 = 49 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Větší kořen rovnice 2x² − 3x − 5 = 0? (desetinným číslem)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2.5, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Větší kořen rovnice 2x² − 3x − 5 = 0? (desetinným číslem)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( x = \frac{3 \pm 7}{4} \Rightarrow 2{,}5 \) a \( -1 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Kolik reálných kořenů má x² + 4x + 5 = 0?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["žádný","jeden","dva","nekonečně mnoho"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik reálných kořenů má x² + 4x + 5 = 0?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( D = 16 - 20 = -4 < 0 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Řešení rovnice 3x² − 12x = 0:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["x = 4","x ∈ {0; 4}","x ∈ {0; −4}","x ∈ {±2}"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Řešení rovnice 3x² − 12x = 0:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 3x(x - 4) = 0 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Řešení nerovnice x² − 9 > 0:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["(−3; 3)","(−∞; −3) ∪ (3; ∞)","(3; ∞)","⟨−3; 3⟩"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Řešení nerovnice x² − 9 > 0:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Parabola nahoru, kladná vně kořenů ±3.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Pro jaké c má rovnice x² + 6x + c = 0 právě jeden (dvojnásobný) kořen?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 9, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Pro jaké c má rovnice x² + 6x + c = 0 právě jeden (dvojnásobný) kořen?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( D = 36 - 4c = 0 \Rightarrow c = 9 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Vyřeš: √(x + 7) = x − 5 (uveď jediné řešení po zkoušce)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 9, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyřeš: √(x + 7) = x − 5 (uveď jediné řešení po zkoušce)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( x + 7 = x^2 - 10x + 25 \Rightarrow x^2 - 11x + 18 = 0 \Rightarrow x \in \{2; 9\} \). Zkouška: \( x = 2 \) dá \( 3 = -3 \) ✗, platí jen \( x = 9 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Diskriminant$mf$, $mf$D = b² − 4ac$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Diskriminant$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Vzorec pro kořeny$mf$, $mf$x₁,₂ = (−b ± √D) / (2a)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vzorec pro kořeny$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$D < 0$mf$, $mf$Žádný reálný kořen.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$D < 0$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Vietovy vzorce (x² + px + q = 0)$mf$, $mf$x₁ + x₂ = −p, x₁ · x₂ = q$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vietovy vzorce (x² + px + q = 0)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Rozklad kvadratického trojčlenu$mf$, $mf$a(x − x₁)(x − x₂)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rozklad kvadratického trojčlenu$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$x² − 5x + 6 < 0 – kde hledat řešení?$mf$, $mf$Mezi kořeny (parabola nahoru je záporná mezi nimi): (2; 3)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$x² − 5x + 6 < 0 – kde hledat řešení?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1), $mf$Rovnice s odmocninou$mf$, $mf$Umocnění není ekvivalentní úprava → povinná zkouška.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kvadratické rovnice a nerovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Rovnice s odmocninou$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$, $mf$Definiční obor, obor hodnot, graf, průsečíky, vlastnosti funkcí$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Balíček – Funkce – lineární, kvadratická, nepřímá úměrnost$mf$, 'note', $mf$# Funkce

## Základní pojmy
- **Definiční obor** \( D(f) \): pro která \( x \) funkce existuje (jmenovatel ≠ 0, pod sudou odmocninou ≥ 0, v logaritmu > 0).
- **Obor hodnot** \( H(f) \): jaké hodnoty \( y \) nabývá.
- Průsečík s osou y: dosadím \( x = 0 \). S osou x: řeším \( f(x) = 0 \).

## Lineární funkce \( y = kx + q \)
- \( k \) = směrnice (\( k > 0 \) rostoucí, \( k < 0 \) klesající), \( q \) = průsečík s osou y.
- Přímka body \( A, B \): \( k = \frac{y_B - y_A}{x_B - x_A} \).

## Kvadratická funkce \( y = ax^2 + bx + c \)
- Graf = parabola; \( a > 0 \) otevřená nahoru (minimum), \( a < 0 \) dolů (maximum).
- Vrchol: \( x_V = -\frac{b}{2a} \), \( y_V = f(x_V) \).
- Vrcholový tvar: \( y = a(x - m)^2 + n \), vrchol \( [m; n] \).

## Nepřímá úměrnost \( y = \frac{k}{x} \)
Graf = hyperbola, \( D(f) = \mathbb{R} \setminus \{0\} \). Lineární lomená \( y = \frac{k}{x - m} + n \) má asymptoty \( x = m \), \( y = n \).

## Vlastnosti
Rostoucí/klesající, sudá (\( f(-x) = f(x) \), souměrná podle osy y), lichá (\( f(-x) = -f(x) \), souměrná podle počátku), omezená, prostá.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and title = $mf$Balíček – Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Funkce

## Základní pojmy
- **Definiční obor** \( D(f) \): pro která \( x \) funkce existuje (jmenovatel ≠ 0, pod sudou odmocninou ≥ 0, v logaritmu > 0).
- **Obor hodnot** \( H(f) \): jaké hodnoty \( y \) nabývá.
- Průsečík s osou y: dosadím \( x = 0 \). S osou x: řeším \( f(x) = 0 \).

## Lineární funkce \( y = kx + q \)
- \( k \) = směrnice (\( k > 0 \) rostoucí, \( k < 0 \) klesající), \( q \) = průsečík s osou y.
- Přímka body \( A, B \): \( k = \frac{y_B - y_A}{x_B - x_A} \).

## Kvadratická funkce \( y = ax^2 + bx + c \)
- Graf = parabola; \( a > 0 \) otevřená nahoru (minimum), \( a < 0 \) dolů (maximum).
- Vrchol: \( x_V = -\frac{b}{2a} \), \( y_V = f(x_V) \).
- Vrcholový tvar: \( y = a(x - m)^2 + n \), vrchol \( [m; n] \).

## Nepřímá úměrnost \( y = \frac{k}{x} \)
Graf = hyperbola, \( D(f) = \mathbb{R} \setminus \{0\} \). Lineární lomená \( y = \frac{k}{x - m} + n \) má asymptoty \( x = m \), \( y = n \).

## Vlastnosti
Rostoucí/klesající, sudá (\( f(-x) = f(x) \), souměrná podle osy y), lichá (\( f(-x) = -f(x) \), souměrná podle počátku), omezená, prostá.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Lineární funkce prochází body A[1; 3] a B[4; 9]. Urči směrnici k.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Lineární funkce prochází body A[1; 3] a B[4; 9]. Urči směrnici k.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( k = \frac{9-3}{4-1} = 2 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Funkce y = 2x − 6 protíná osu x v bodě [x; 0]. Urči x.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 3, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Funkce y = 2x − 6 protíná osu x v bodě [x; 0]. Urči x.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2x - 6 = 0 \Rightarrow x = 3 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$x-ová souřadnice vrcholu paraboly y = x² − 6x + 5?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 3, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$x-ová souřadnice vrcholu paraboly y = x² − 6x + 5?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( x_V = -\frac{-6}{2} = 3 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Nejmenší hodnota funkce y = x² − 6x + 5?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, -4, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Nejmenší hodnota funkce y = x² − 6x + 5?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( f(3) = 9 - 18 + 5 = -4 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Definiční obor funkce y = √(4 − x):$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["x ≥ 4","x ≤ 4","x > 4","všechna reálná x"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Definiční obor funkce y = √(4 − x):$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 4 - x \ge 0 \Rightarrow x \le 4 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Která funkce je sudá?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["y = x³","y = x + 1","y = x² − 3","y = 2x"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Která funkce je sudá?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( (-x)^2 - 3 = x^2 - 3 \) – graf souměrný podle osy y.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Asymptoty grafu y = 3/(x − 2) + 1:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["x = 2, y = 1","x = −2, y = 1","x = 2, y = 3","x = 1, y = 2"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Asymptoty grafu y = 3/(x − 2) + 1:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Posun hyperboly o 2 doprava a o 1 nahoru.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Funkce y = −2x + 7 je:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["rostoucí","klesající","konstantní","sudá"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Funkce y = −2x + 7 je:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Směrnice \( k = -2 < 0 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Směrnice přímky přes A, B$mf$, $mf$k = (y_B − y_A) / (x_B − x_A)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Směrnice přímky přes A, B$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Vrchol paraboly y = ax² + bx + c$mf$, $mf$x_V = −b / (2a), y_V = f(x_V)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vrchol paraboly y = ax² + bx + c$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Vrcholový tvar paraboly$mf$, $mf$y = a(x − m)² + n, vrchol [m; n]$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vrcholový tvar paraboly$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Sudá funkce$mf$, $mf$f(−x) = f(x), graf souměrný podle osy y$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Sudá funkce$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Lichá funkce$mf$, $mf$f(−x) = −f(x), graf souměrný podle počátku$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Lichá funkce$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$Definiční obor – na co si dát pozor$mf$, $mf$jmenovatel ≠ 0, sudá odmocnina ≥ 0, logaritmus > 0$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Definiční obor – na co si dát pozor$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1), $mf$y = k/(x − m) + n – asymptoty$mf$, $mf$x = m a y = n$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Funkce – lineární, kvadratická, nepřímá úměrnost$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$y = k/(x − m) + n – asymptoty$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Exponenciální a logaritmické funkce a rovnice$mf$, $mf$Exponenciála, logaritmus, pravidla, exponenciální a logaritmické rovnice$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Balíček – Exponenciální a logaritmické funkce a rovnice$mf$, 'note', $mf$# Exponenciální a logaritmické funkce

## Exponenciální funkce \( y = a^x \) (\( a > 0, a \neq 1 \))
- \( a > 1 \) rostoucí, \( 0 < a < 1 \) klesající. Vždy prochází bodem \( [0; 1] \), \( H(f) = (0; \infty) \).

## Logaritmus
$$\log_a x = y \iff a^y = x \qquad (x > 0)$$
- \( \log x = \log_{10} x \), \( \ln x = \log_e x \).
- \( \log_a 1 = 0,\ \log_a a = 1 \).

## Pravidla
$$\log_a (xy) = \log_a x + \log_a y \qquad \log_a \frac{x}{y} = \log_a x - \log_a y$$
$$\log_a x^n = n \log_a x \qquad \log_a x = \frac{\log x}{\log a}$$

## Exponenciální rovnice
- Převést na **stejný základ**: \( 4^x = 32 \Rightarrow 2^{2x} = 2^5 \Rightarrow x = \frac{5}{2} \).
- Jinak zlogaritmovat: \( 3^x = 7 \Rightarrow x = \frac{\log 7}{\log 3} \).
- Substituce: \( 4^x - 3 \cdot 2^x - 4 = 0 \), \( t = 2^x > 0 \).

## Logaritmické rovnice
Podmínky (argument > 0), převést na \( \log_a (\ldots) = \log_a (\ldots) \) nebo podle definice, **zkouška**.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and title = $mf$Balíček – Exponenciální a logaritmické funkce a rovnice$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Exponenciální a logaritmické funkce

## Exponenciální funkce \( y = a^x \) (\( a > 0, a \neq 1 \))
- \( a > 1 \) rostoucí, \( 0 < a < 1 \) klesající. Vždy prochází bodem \( [0; 1] \), \( H(f) = (0; \infty) \).

## Logaritmus
$$\log_a x = y \iff a^y = x \qquad (x > 0)$$
- \( \log x = \log_{10} x \), \( \ln x = \log_e x \).
- \( \log_a 1 = 0,\ \log_a a = 1 \).

## Pravidla
$$\log_a (xy) = \log_a x + \log_a y \qquad \log_a \frac{x}{y} = \log_a x - \log_a y$$
$$\log_a x^n = n \log_a x \qquad \log_a x = \frac{\log x}{\log a}$$

## Exponenciální rovnice
- Převést na **stejný základ**: \( 4^x = 32 \Rightarrow 2^{2x} = 2^5 \Rightarrow x = \frac{5}{2} \).
- Jinak zlogaritmovat: \( 3^x = 7 \Rightarrow x = \frac{\log 7}{\log 3} \).
- Substituce: \( 4^x - 3 \cdot 2^x - 4 = 0 \), \( t = 2^x > 0 \).

## Logaritmické rovnice
Podmínky (argument > 0), převést na \( \log_a (\ldots) = \log_a (\ldots) \) nebo podle definice, **zkouška**.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Vypočítej log₂ 32.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 5, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej log₂ 32.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2^5 = 32 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Vypočítej log₃ (1/9).$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, -2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej log₃ (1/9).$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 3^{-2} = \frac{1}{9} \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Vypočítej log 4 + log 25.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vypočítej log 4 + log 25.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \log (4 \cdot 25) = \log 100 = 2 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Vyřeš: 2^(x + 1) = 16$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 3, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyřeš: 2^(x + 1) = 16$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2^{x+1} = 2^4 \Rightarrow x = 3 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Vyřeš: 9^x = 27  (desetinným číslem)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1.5, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyřeš: 9^x = 27  (desetinným číslem)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 3^{2x} = 3^3 \Rightarrow x = 1{,}5 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Vyřeš: log₂ (x − 3) = 3$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 11, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyřeš: log₂ (x − 3) = 3$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( x - 3 = 2^3 = 8 \Rightarrow x = 11 \) (podmínka \( x > 3 \) splněna).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Vyřeš: 4^x − 3·2^x − 4 = 0$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vyřeš: 4^x − 3·2^x − 4 = 0$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( t = 2^x \): \( t^2 - 3t - 4 = 0 \Rightarrow t = 4 \) (\( t = -1 \) nevyhovuje, \( 2^x > 0 \)) → \( x = 2 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Definiční obor funkce y = log (x + 2):$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["x > −2","x ≥ −2","x > 2","x ≠ −2"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Definiční obor funkce y = log (x + 2):$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Argument logaritmu musí být kladný.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Funkce y = (1/2)^x je:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["rostoucí","klesající","sudá","nemá průsečík s osou y"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Funkce y = (1/2)^x je:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Základ mezi 0 a 1 → klesající, prochází [0; 1].$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Definice logaritmu$mf$, $mf$logₐ x = y ⇔ aʸ = x (x > 0, a > 0, a ≠ 1)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Definice logaritmu$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$logₐ (x · y) = ?$mf$, $mf$logₐ x + logₐ y$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$logₐ (x · y) = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$logₐ (x / y) = ?$mf$, $mf$logₐ x − logₐ y$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$logₐ (x / y) = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$logₐ xⁿ = ?$mf$, $mf$n · logₐ x$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$logₐ xⁿ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Převod základu logaritmu$mf$, $mf$logₐ x = log x / log a$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Převod základu logaritmu$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Bod, kterým prochází každá y = aˣ$mf$, $mf$[0; 1]$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Bod, kterým prochází každá y = aˣ$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Bod, kterým prochází každá y = logₐ x$mf$, $mf$[1; 0]$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Bod, kterým prochází každá y = logₐ x$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1), $mf$Exponenciální rovnice – první krok$mf$, $mf$Převést obě strany na stejný základ, jinak zlogaritmovat.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Exponenciální a logaritmické funkce a rovnice$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Exponenciální rovnice – první krok$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Goniometrie a trigonometrie$mf$, $mf$Pravoúhlý trojúhelník, jednotková kružnice, sinová a kosinová věta$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Balíček – Goniometrie a trigonometrie$mf$, 'note', $mf$# Goniometrie a trigonometrie

## Pravoúhlý trojúhelník
$$\sin \alpha = \frac{\text{protilehlá}}{\text{přepona}} \quad \cos \alpha = \frac{\text{přilehlá}}{\text{přepona}} \quad \text{tg}\, \alpha = \frac{\text{protilehlá}}{\text{přilehlá}}$$

## Důležité hodnoty
| úhel | 0° | 30° | 45° | 60° | 90° |
| --- | --- | --- | --- | --- | --- |
| sin | 0 | 1/2 | √2/2 | √3/2 | 1 |
| cos | 1 | √3/2 | √2/2 | 1/2 | 0 |
| tg | 0 | √3/3 | 1 | √3 | — |

## Oblouková míra
\( 180° = \pi \) rad, tedy \( 1° = \frac{\pi}{180} \) rad.

## Vztahy
\( \sin^2 x + \cos^2 x = 1 \), \( \text{tg}\, x = \frac{\sin x}{\cos x} \), \( \sin 2x = 2 \sin x \cos x \), \( \cos 2x = \cos^2 x - \sin^2 x \).

## Obecný trojúhelník
- **Sinová věta:** \( \frac{a}{\sin \alpha} = \frac{b}{\sin \beta} = \frac{c}{\sin \gamma} \) – známe stranu a dva úhly / dvě strany a úhel proti jedné z nich.
- **Kosinová věta:** \( c^2 = a^2 + b^2 - 2ab \cos \gamma \) – známe dvě strany a úhel mezi nimi / tři strany.
- Obsah: \( S = \frac{1}{2} ab \sin \gamma \).

## Znaménka v kvadrantech
I: vše +, II: jen sin +, III: jen tg +, IV: jen cos +.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and title = $mf$Balíček – Goniometrie a trigonometrie$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Goniometrie a trigonometrie

## Pravoúhlý trojúhelník
$$\sin \alpha = \frac{\text{protilehlá}}{\text{přepona}} \quad \cos \alpha = \frac{\text{přilehlá}}{\text{přepona}} \quad \text{tg}\, \alpha = \frac{\text{protilehlá}}{\text{přilehlá}}$$

## Důležité hodnoty
| úhel | 0° | 30° | 45° | 60° | 90° |
| --- | --- | --- | --- | --- | --- |
| sin | 0 | 1/2 | √2/2 | √3/2 | 1 |
| cos | 1 | √3/2 | √2/2 | 1/2 | 0 |
| tg | 0 | √3/3 | 1 | √3 | — |

## Oblouková míra
\( 180° = \pi \) rad, tedy \( 1° = \frac{\pi}{180} \) rad.

## Vztahy
\( \sin^2 x + \cos^2 x = 1 \), \( \text{tg}\, x = \frac{\sin x}{\cos x} \), \( \sin 2x = 2 \sin x \cos x \), \( \cos 2x = \cos^2 x - \sin^2 x \).

## Obecný trojúhelník
- **Sinová věta:** \( \frac{a}{\sin \alpha} = \frac{b}{\sin \beta} = \frac{c}{\sin \gamma} \) – známe stranu a dva úhly / dvě strany a úhel proti jedné z nich.
- **Kosinová věta:** \( c^2 = a^2 + b^2 - 2ab \cos \gamma \) – známe dvě strany a úhel mezi nimi / tři strany.
- Obsah: \( S = \frac{1}{2} ab \sin \gamma \).

## Znaménka v kvadrantech
I: vše +, II: jen sin +, III: jen tg +, IV: jen cos +.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$V pravoúhlém trojúhelníku je přepona 10 cm a úhel α = 30°. Jak dlouhá je odvěsna protilehlá k α (cm)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 5, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$V pravoúhlém trojúhelníku je přepona 10 cm a úhel α = 30°. Jak dlouhá je odvěsna protilehlá k α (cm)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( a = 10 \cdot \sin 30° = 5 \) cm.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Kolik je cos 60°?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["1/2","√3/2","√2/2","1"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik je cos 60°?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Převeď 135° na radiány.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["π/4","3π/4","3π/2","5π/4"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Převeď 135° na radiány.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 135 \cdot \frac{\pi}{180} = \frac{3\pi}{4} \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Žebřík dlouhý 5 m je opřený o zeď pod úhlem 60° se zemí. Jak daleko od zdi je jeho pata (m)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2.5, 0.01
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Žebřík dlouhý 5 m je opřený o zeď pod úhlem 60° se zemí. Jak daleko od zdi je jeho pata (m)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Přilehlá odvěsna: \( 5 \cdot \cos 60° = 2{,}5 \) m.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Trojúhelník: a = 5, b = 8, γ = 60°. Urči c.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 7, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Trojúhelník: a = 5, b = 8, γ = 60°. Urči c.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( c^2 = 25 + 64 - 2 \cdot 5 \cdot 8 \cdot \frac{1}{2} = 49 \Rightarrow c = 7 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Obsah trojúhelníku se stranami a = 6, b = 10 a úhlem γ = 30° mezi nimi?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 15, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Obsah trojúhelníku se stranami a = 6, b = 10 a úhlem γ = 30° mezi nimi?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( S = \frac{1}{2} \cdot 6 \cdot 10 \cdot \frac{1}{2} = 15 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$V kterém kvadrantu je sin x > 0 a cos x < 0?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["I.","II.","III.","IV."]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$V kterém kvadrantu je sin x > 0 a cos x < 0?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Pokud sin x = 0,6 a x je ostrý úhel, kolik je cos x?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 0.8, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Pokud sin x = 0,6 a x je ostrý úhel, kolik je cos x?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \cos x = \sqrt{1 - 0{,}36} = 0{,}8 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$sin α v pravoúhlém △$mf$, $mf$protilehlá / přepona$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$sin α v pravoúhlém △$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$cos α v pravoúhlém △$mf$, $mf$přilehlá / přepona$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$cos α v pravoúhlém △$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$tg α v pravoúhlém △$mf$, $mf$protilehlá / přilehlá$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$tg α v pravoúhlém △$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$sin 30°, sin 45°, sin 60°$mf$, $mf$1/2, √2/2, √3/2$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$sin 30°, sin 45°, sin 60°$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Sinová věta$mf$, $mf$a / sin α = b / sin β = c / sin γ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Sinová věta$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Kosinová věta$mf$, $mf$c² = a² + b² − 2ab · cos γ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kosinová věta$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Obsah △ ze dvou stran a úhlu$mf$, $mf$S = ½ · a · b · sin γ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Obsah △ ze dvou stran a úhlu$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$sin² x + cos² x = ?$mf$, $mf$1$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$sin² x + cos² x = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1), $mf$Stupně → radiány$mf$, $mf$násobím π/180 (180° = π)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Goniometrie a trigonometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Stupně → radiány$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Planimetrie$mf$, $mf$Trojúhelníky, čtyřúhelníky, kruh, Pythagorova věta, Euklidovy věty, podobnost$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Balíček – Planimetrie$mf$, 'note', $mf$# Planimetrie

## Trojúhelník
- Součet úhlů 180°. Trojúhelníková nerovnost: \( a + b > c \).
- Obsah \( S = \frac{a \cdot v_a}{2} \). Těžnice se protínají v těžišti (dělí je v poměru 2 : 1).
- **Pythagorova věta:** \( c^2 = a^2 + b^2 \) (\( c \) = přepona).
- **Euklidovy věty:** \( v^2 = c_a \cdot c_b \), \( a^2 = c \cdot c_a \).
- Rovnostranný: \( v = \frac{a\sqrt{3}}{2} \), \( S = \frac{a^2 \sqrt{3}}{4} \).

## Čtyřúhelníky
| útvar | obvod | obsah |
| --- | --- | --- |
| čtverec | \( 4a \) | \( a^2 \) |
| obdélník | \( 2(a+b) \) | \( ab \) |
| rovnoběžník | \( 2(a+b) \) | \( a \cdot v_a \) |
| kosočtverec | \( 4a \) | \( \frac{u_1 u_2}{2} \) |
| lichoběžník | součet stran | \( \frac{(a+c)v}{2} \) |

Úhlopříčka čtverce \( a\sqrt{2} \), obdélníku \( \sqrt{a^2 + b^2} \).

## Kruh
\( o = 2\pi r \), \( S = \pi r^2 \). Kruhová výseč s úhlem \( \alpha \): \( S = \pi r^2 \cdot \frac{\alpha}{360°} \), oblouk \( l = 2\pi r \cdot \frac{\alpha}{360°} \).
- **Thaletova věta:** úhel nad průměrem je pravý.
- Obvodový úhel = polovina středového nad stejným obloukem.

## Mnohoúhelníky a podobnost
- Součet vnitřních úhlů n-úhelníku: \( (n - 2) \cdot 180° \).
- Podobnost s koeficientem \( k \): délky × \( k \), **obsahy × \( k^2 \)**.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and title = $mf$Balíček – Planimetrie$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Planimetrie

## Trojúhelník
- Součet úhlů 180°. Trojúhelníková nerovnost: \( a + b > c \).
- Obsah \( S = \frac{a \cdot v_a}{2} \). Těžnice se protínají v těžišti (dělí je v poměru 2 : 1).
- **Pythagorova věta:** \( c^2 = a^2 + b^2 \) (\( c \) = přepona).
- **Euklidovy věty:** \( v^2 = c_a \cdot c_b \), \( a^2 = c \cdot c_a \).
- Rovnostranný: \( v = \frac{a\sqrt{3}}{2} \), \( S = \frac{a^2 \sqrt{3}}{4} \).

## Čtyřúhelníky
| útvar | obvod | obsah |
| --- | --- | --- |
| čtverec | \( 4a \) | \( a^2 \) |
| obdélník | \( 2(a+b) \) | \( ab \) |
| rovnoběžník | \( 2(a+b) \) | \( a \cdot v_a \) |
| kosočtverec | \( 4a \) | \( \frac{u_1 u_2}{2} \) |
| lichoběžník | součet stran | \( \frac{(a+c)v}{2} \) |

Úhlopříčka čtverce \( a\sqrt{2} \), obdélníku \( \sqrt{a^2 + b^2} \).

## Kruh
\( o = 2\pi r \), \( S = \pi r^2 \). Kruhová výseč s úhlem \( \alpha \): \( S = \pi r^2 \cdot \frac{\alpha}{360°} \), oblouk \( l = 2\pi r \cdot \frac{\alpha}{360°} \).
- **Thaletova věta:** úhel nad průměrem je pravý.
- Obvodový úhel = polovina středového nad stejným obloukem.

## Mnohoúhelníky a podobnost
- Součet vnitřních úhlů n-úhelníku: \( (n - 2) \cdot 180° \).
- Podobnost s koeficientem \( k \): délky × \( k \), **obsahy × \( k^2 \)**.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Odvěsny pravoúhlého trojúhelníku mají 9 cm a 12 cm. Jak dlouhá je přepona (cm)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 15, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Odvěsny pravoúhlého trojúhelníku mají 9 cm a 12 cm. Jak dlouhá je přepona (cm)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{81 + 144} = \sqrt{225} = 15 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Obsah lichoběžníku se základnami 10 cm a 6 cm a výškou 4 cm (cm²)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 32, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Obsah lichoběžníku se základnami 10 cm a 6 cm a výškou 4 cm (cm²)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{(10 + 6) \cdot 4}{2} = 32 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Kruh má průměr 10 cm. Jeho obsah v cm² (zaokrouhli na celé)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 79, 0.5
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kruh má průměr 10 cm. Jeho obsah v cm² (zaokrouhli na celé)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \pi \cdot 5^2 \approx 78{,}54 \approx 79 \) cm².$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Součet vnitřních úhlů šestiúhelníku (ve stupních)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 720, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Součet vnitřních úhlů šestiúhelníku (ve stupních)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( (6 - 2) \cdot 180° = 720° \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Obdélník má strany 2 a 3. Podobný obdélník má dvojnásobné rozměry. Kolikrát větší má obsah?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 4, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Obdélník má strany 2 a 3. Podobný obdélník má dvojnásobné rozměry. Kolikrát větší má obsah?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Obsah se mění s \( k^2 = 2^2 = 4 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Kosočtverec má úhlopříčky 8 cm a 6 cm. Jakou má stranu (cm)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 5, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kosočtverec má úhlopříčky 8 cm a 6 cm. Jakou má stranu (cm)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Úhlopříčky se půlí kolmo: \( \sqrt{4^2 + 3^2} = 5 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Velikost úhlu nad průměrem kružnice (Thaletova věta):$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["45°","60°","90°","180°"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Velikost úhlu nad průměrem kružnice (Thaletova věta):$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Mohou mít strany trojúhelníku délky 3, 4 a 8?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["ano","ne – 3 + 4 < 8","ano, je pravoúhlý","jen jako rovnoramenný"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Mohou mít strany trojúhelníku délky 3, 4 a 8?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Trojúhelníková nerovnost: součet dvou stran musí být větší než třetí.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Výseč kruhu s poloměrem 6 cm a středovým úhlem 60°: obsah v cm² (na 2 desetinná místa)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 18.85, 0.01
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Výseč kruhu s poloměrem 6 cm a středovým úhlem 60°: obsah v cm² (na 2 desetinná místa)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \pi \cdot 36 \cdot \frac{60}{360} = 6\pi \approx 18{,}85 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Pythagorova věta$mf$, $mf$c² = a² + b² (c = přepona)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Pythagorova věta$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Euklidova věta o výšce$mf$, $mf$v² = c_a · c_b$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Euklidova věta o výšce$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Euklidova věta o odvěsně$mf$, $mf$a² = c · c_a$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Euklidova věta o odvěsně$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Obsah lichoběžníku$mf$, $mf$S = (a + c) · v / 2$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Obsah lichoběžníku$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Obsah kosočtverce z úhlopříček$mf$, $mf$S = u₁ · u₂ / 2$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Obsah kosočtverce z úhlopříček$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Obvod a obsah kruhu$mf$, $mf$o = 2πr, S = πr²$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Obvod a obsah kruhu$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Výška rovnostranného △$mf$, $mf$v = a√3 / 2$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Výška rovnostranného △$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Součet vnitřních úhlů n-úhelníku$mf$, $mf$(n − 2) · 180°$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Součet vnitřních úhlů n-úhelníku$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Podobnost s koeficientem k – obsah$mf$, $mf$obsah se násobí k²$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Podobnost s koeficientem k – obsah$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1), $mf$Thaletova věta$mf$, $mf$Úhel nad průměrem kružnice je pravý.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Planimetrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Thaletova věta$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Stereometrie$mf$, $mf$Objemy a povrchy těles: hranol, válec, jehlan, kužel, koule$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Balíček – Stereometrie$mf$, 'note', $mf$# Stereometrie

| těleso | objem | povrch |
| --- | --- | --- |
| krychle | \( a^3 \) | \( 6a^2 \) |
| kvádr | \( abc \) | \( 2(ab + bc + ac) \) |
| hranol | \( S_p \cdot v \) | \( 2S_p + S_{pl} \) |
| válec | \( \pi r^2 v \) | \( 2\pi r^2 + 2\pi r v \) |
| jehlan | \( \frac{1}{3} S_p v \) | \( S_p + S_{pl} \) |
| kužel | \( \frac{1}{3} \pi r^2 v \) | \( \pi r^2 + \pi r s \) |
| koule | \( \frac{4}{3} \pi r^3 \) | \( 4\pi r^2 \) |

- \( S_p \) = obsah podstavy, \( S_{pl} \) = obsah pláště, \( s \) = strana kužele: \( s = \sqrt{r^2 + v^2} \).
- Tělesová úhlopříčka kvádru: \( u = \sqrt{a^2 + b^2 + c^2} \), krychle \( a\sqrt{3} \).
- Jehlan/kužel = **třetina** hranolu/válce se stejnou podstavou a výškou.

## Jednotky
1 dm³ = 1 litr, 1 m³ = 1 000 l, 1 cm³ = 1 ml. Při převodu objemu ×1000 na každý krok (mm³ → cm³ → dm³ → m³).

> **Podobná tělesa** s koeficientem \( k \): povrch × \( k^2 \), objem × \( k^3 \).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and title = $mf$Balíček – Stereometrie$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Stereometrie

| těleso | objem | povrch |
| --- | --- | --- |
| krychle | \( a^3 \) | \( 6a^2 \) |
| kvádr | \( abc \) | \( 2(ab + bc + ac) \) |
| hranol | \( S_p \cdot v \) | \( 2S_p + S_{pl} \) |
| válec | \( \pi r^2 v \) | \( 2\pi r^2 + 2\pi r v \) |
| jehlan | \( \frac{1}{3} S_p v \) | \( S_p + S_{pl} \) |
| kužel | \( \frac{1}{3} \pi r^2 v \) | \( \pi r^2 + \pi r s \) |
| koule | \( \frac{4}{3} \pi r^3 \) | \( 4\pi r^2 \) |

- \( S_p \) = obsah podstavy, \( S_{pl} \) = obsah pláště, \( s \) = strana kužele: \( s = \sqrt{r^2 + v^2} \).
- Tělesová úhlopříčka kvádru: \( u = \sqrt{a^2 + b^2 + c^2} \), krychle \( a\sqrt{3} \).
- Jehlan/kužel = **třetina** hranolu/válce se stejnou podstavou a výškou.

## Jednotky
1 dm³ = 1 litr, 1 m³ = 1 000 l, 1 cm³ = 1 ml. Při převodu objemu ×1000 na každý krok (mm³ → cm³ → dm³ → m³).

> **Podobná tělesa** s koeficientem \( k \): povrch × \( k^2 \), objem × \( k^3 \).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Kvádr 3 cm × 4 cm × 12 cm: délka tělesové úhlopříčky (cm)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 13, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kvádr 3 cm × 4 cm × 12 cm: délka tělesové úhlopříčky (cm)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{9 + 16 + 144} = \sqrt{169} = 13 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Válec r = 3 cm, v = 10 cm. Objem v cm³ (zaokrouhli na celé)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 283, 0.5
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Válec r = 3 cm, v = 10 cm. Objem v cm³ (zaokrouhli na celé)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \pi \cdot 9 \cdot 10 = 90\pi \approx 282{,}7 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Kolik litrů se vejde do akvária 50 cm × 30 cm × 40 cm?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 60, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik litrů se vejde do akvária 50 cm × 30 cm × 40 cm?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 5 \cdot 3 \cdot 4 = 60 \) dm³ = 60 l.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Pravidelný čtyřboký jehlan: podstavná hrana 6 cm, výška 5 cm. Objem (cm³)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 60, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Pravidelný čtyřboký jehlan: podstavná hrana 6 cm, výška 5 cm. Objem (cm³)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{1}{3} \cdot 36 \cdot 5 = 60 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Kužel r = 6 cm, v = 8 cm. Délka strany s (cm)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 10, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kužel r = 6 cm, v = 8 cm. Délka strany s (cm)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{36 + 64} = 10 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Koule má poloměr 3 cm. Povrch v cm² (na 2 desetinná místa)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 113.1, 0.01
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Koule má poloměr 3 cm. Povrch v cm² (na 2 desetinná místa)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 4\pi \cdot 9 = 36\pi \approx 113{,}10 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Hranu krychle zdvojnásobíme. Kolikrát se zvětší objem?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 8, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Hranu krychle zdvojnásobíme. Kolikrát se zvětší objem?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( k^3 = 2^3 = 8 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Povrch krychle s hranou 5 cm (cm²)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 150, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Povrch krychle s hranou 5 cm (cm²)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 6 \cdot 25 = 150 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Kužel a válec mají stejnou podstavu i výšku. Objem kužele je:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["stejný","poloviční","třetinový","dvojnásobný"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kužel a válec mají stejnou podstavu i výšku. Objem kužele je:$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Objem válce$mf$, $mf$V = πr²v$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Objem válce$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Povrch válce$mf$, $mf$S = 2πr² + 2πrv = 2πr(r + v)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Povrch válce$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Objem kužele$mf$, $mf$V = ⅓πr²v$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Objem kužele$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Povrch kužele$mf$, $mf$S = πr² + πrs, s = √(r² + v²)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Povrch kužele$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Objem koule$mf$, $mf$V = (4/3)πr³$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Objem koule$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Povrch koule$mf$, $mf$S = 4πr²$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Povrch koule$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Objem jehlanu$mf$, $mf$V = ⅓ · S_p · v$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Objem jehlanu$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Tělesová úhlopříčka kvádru$mf$, $mf$u = √(a² + b² + c²)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Tělesová úhlopříčka kvádru$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$1 dm³ = ?$mf$, $mf$1 litr (1 m³ = 1000 l)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$1 dm³ = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1), $mf$Podobná tělesa – objem$mf$, $mf$násobí se k³$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Stereometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Podobná tělesa – objem$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Analytická geometrie$mf$, $mf$Vektory, vzdálenost bodů, střed úsečky, rovnice přímky, vzájemná poloha$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Balíček – Analytická geometrie$mf$, 'note', $mf$# Analytická geometrie v rovině

## Body a vektory
- Vzdálenost: \( |AB| = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2} \).
- Střed úsečky: \( S = \left[ \frac{x_A + x_B}{2}; \frac{y_A + y_B}{2} \right] \).
- Vektor \( \vec{AB} = B - A \), velikost \( |\vec{u}| = \sqrt{u_1^2 + u_2^2} \).
- Skalární součin: \( \vec{u} \cdot \vec{v} = u_1 v_1 + u_2 v_2 \); **kolmé** ⇔ \( \vec{u} \cdot \vec{v} = 0 \).
- Úhel vektorů: \( \cos \varphi = \frac{\vec{u} \cdot \vec{v}}{|\vec{u}| |\vec{v}|} \).

## Přímka
- **Parametrická:** \( X = A + t \vec{u} \) (\( \vec{u} \) = směrový vektor).
- **Obecná:** \( ax + by + c = 0 \), normálový vektor \( \vec{n} = (a; b) \) je kolmý k přímce.
- **Směrnicová:** \( y = kx + q \).
- Převod: směrový \( (u_1; u_2) \) → normálový \( (-u_2; u_1) \).

## Vzájemná poloha přímek
Rovnoběžné (normálové vektory jsou násobky), totožné, různoběžné (průsečík = řešení soustavy). Kolmé: \( \vec{n}_1 \cdot \vec{n}_2 = 0 \).

## Vzdálenost bodu od přímky
$$d = \frac{|a x_0 + b y_0 + c|}{\sqrt{a^2 + b^2}}$$$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and title = $mf$Balíček – Analytická geometrie$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Analytická geometrie v rovině

## Body a vektory
- Vzdálenost: \( |AB| = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2} \).
- Střed úsečky: \( S = \left[ \frac{x_A + x_B}{2}; \frac{y_A + y_B}{2} \right] \).
- Vektor \( \vec{AB} = B - A \), velikost \( |\vec{u}| = \sqrt{u_1^2 + u_2^2} \).
- Skalární součin: \( \vec{u} \cdot \vec{v} = u_1 v_1 + u_2 v_2 \); **kolmé** ⇔ \( \vec{u} \cdot \vec{v} = 0 \).
- Úhel vektorů: \( \cos \varphi = \frac{\vec{u} \cdot \vec{v}}{|\vec{u}| |\vec{v}|} \).

## Přímka
- **Parametrická:** \( X = A + t \vec{u} \) (\( \vec{u} \) = směrový vektor).
- **Obecná:** \( ax + by + c = 0 \), normálový vektor \( \vec{n} = (a; b) \) je kolmý k přímce.
- **Směrnicová:** \( y = kx + q \).
- Převod: směrový \( (u_1; u_2) \) → normálový \( (-u_2; u_1) \).

## Vzájemná poloha přímek
Rovnoběžné (normálové vektory jsou násobky), totožné, různoběžné (průsečík = řešení soustavy). Kolmé: \( \vec{n}_1 \cdot \vec{n}_2 = 0 \).

## Vzdálenost bodu od přímky
$$d = \frac{|a x_0 + b y_0 + c|}{\sqrt{a^2 + b^2}}$$$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Vzdálenost bodů A[1; 2] a B[7; 10]?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 10, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vzdálenost bodů A[1; 2] a B[7; 10]?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{6^2 + 8^2} = 10 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Střed úsečky AB, A[−2; 5], B[4; 1]:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["[1; 3]","[3; 2]","[2; 6]","[1; −2]"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Střed úsečky AB, A[−2; 5], B[4; 1]:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \left[ \frac{-2+4}{2}; \frac{5+1}{2} \right] = [1; 3] \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Velikost vektoru u = (5; −12)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 13, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Velikost vektoru u = (5; −12)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{25 + 144} = 13 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Skalární součin vektorů u = (3; 4) a v = (2; −1)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Skalární součin vektorů u = (3; 4) a v = (2; −1)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 3 \cdot 2 + 4 \cdot (-1) = 2 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Pro jaké k jsou vektory (2; k) a (3; −6) kolmé?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 1, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Pro jaké k jsou vektory (2; k) a (3; −6) kolmé?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 6 - 6k = 0 \Rightarrow k = 1 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Normálový vektor přímky 3x − 2y + 5 = 0:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["(3; −2)","(2; 3)","(−2; 3)","(3; 5)"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Normálový vektor přímky 3x − 2y + 5 = 0:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Koeficienty u x a y.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Vzdálenost bodu M[3; 4] od přímky 3x + 4y − 5 = 0?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 4, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Vzdálenost bodu M[3; 4] od přímky 3x + 4y − 5 = 0?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{|9 + 16 - 5|}{\sqrt{9 + 16}} = \frac{20}{5} = 4 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Přímky 2x + y − 3 = 0 a 4x + 2y + 1 = 0 jsou:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["různoběžné","rovnoběžné různé","totožné","kolmé"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Přímky 2x + y − 3 = 0 a 4x + 2y + 1 = 0 jsou:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Normálové vektory (2; 1) a (4; 2) jsou násobky, ale rovnice ne.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Směrnicový tvar přímky přes A[0; −1] a B[2; 3]:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["y = 2x − 1","y = x − 1","y = 2x + 3","y = −2x − 1"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Směrnicový tvar přímky přes A[0; −1] a B[2; 3]:$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( k = \frac{3 - (-1)}{2 - 0} = 2,\ q = -1 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Vzdálenost bodů A, B$mf$, $mf$√((x_B − x_A)² + (y_B − y_A)²)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vzdálenost bodů A, B$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Střed úsečky$mf$, $mf$[(x_A + x_B)/2; (y_A + y_B)/2]$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Střed úsečky$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Skalární součin$mf$, $mf$u · v = u₁v₁ + u₂v₂$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Skalární součin$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Kdy jsou vektory kolmé?$mf$, $mf$Když je jejich skalární součin 0.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kdy jsou vektory kolmé?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Obecná rovnice přímky$mf$, $mf$ax + by + c = 0, normálový vektor (a; b)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Obecná rovnice přímky$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Směrový → normálový vektor$mf$, $mf$(u₁; u₂) → (−u₂; u₁)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Směrový → normálový vektor$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Vzdálenost bodu od přímky$mf$, $mf$|ax₀ + by₀ + c| / √(a² + b²)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vzdálenost bodu od přímky$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1), $mf$Parametrická rovnice přímky$mf$, $mf$X = A + t·u, t ∈ ℝ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Analytická geometrie$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Parametrická rovnice přímky$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Posloupnosti a řady$mf$, $mf$Aritmetická a geometrická posloupnost, součty, využití$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Balíček – Posloupnosti a řady$mf$, 'note', $mf$# Posloupnosti

## Aritmetická (stálý **rozdíl** \( d \))
$$a_n = a_1 + (n - 1)d \qquad s_n = \frac{n(a_1 + a_n)}{2}$$
\( a_r = a_s + (r - s)d \). Např. 3, 7, 11, 15, … (\( d = 4 \)).

## Geometrická (stálý **kvocient** \( q \))
$$a_n = a_1 \cdot q^{n - 1} \qquad s_n = a_1 \cdot \frac{q^n - 1}{q - 1}\ (q \neq 1)$$
Např. 2, 6, 18, 54, … (\( q = 3 \)).

## Nekonečná geometrická řada
Pro \( |q| < 1 \): \( s = \frac{a_1}{1 - q} \). Např. \( 0{,}\overline{3} = \frac{0{,}3}{1 - 0{,}1} = \frac{1}{3} \).

## Jak poznat typ
- Odečítám sousední členy → stejný rozdíl = aritmetická.
- Dělím sousední členy → stejný podíl = geometrická (úroky, růst populace, polo-rozpad).

## Posloupnost zadaná vzorcem
\( a_n = 2n + 1 \) → dosadím \( n = 1, 2, 3 \ldots \). Rekurentně: \( a_{n+1} = a_n + 3 \).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and title = $mf$Balíček – Posloupnosti a řady$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Posloupnosti

## Aritmetická (stálý **rozdíl** \( d \))
$$a_n = a_1 + (n - 1)d \qquad s_n = \frac{n(a_1 + a_n)}{2}$$
\( a_r = a_s + (r - s)d \). Např. 3, 7, 11, 15, … (\( d = 4 \)).

## Geometrická (stálý **kvocient** \( q \))
$$a_n = a_1 \cdot q^{n - 1} \qquad s_n = a_1 \cdot \frac{q^n - 1}{q - 1}\ (q \neq 1)$$
Např. 2, 6, 18, 54, … (\( q = 3 \)).

## Nekonečná geometrická řada
Pro \( |q| < 1 \): \( s = \frac{a_1}{1 - q} \). Např. \( 0{,}\overline{3} = \frac{0{,}3}{1 - 0{,}1} = \frac{1}{3} \).

## Jak poznat typ
- Odečítám sousední členy → stejný rozdíl = aritmetická.
- Dělím sousední členy → stejný podíl = geometrická (úroky, růst populace, polo-rozpad).

## Posloupnost zadaná vzorcem
\( a_n = 2n + 1 \) → dosadím \( n = 1, 2, 3 \ldots \). Rekurentně: \( a_{n+1} = a_n + 3 \).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Aritmetická posloupnost: a₁ = 5, d = 3. Urči a₂₀.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 62, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Aritmetická posloupnost: a₁ = 5, d = 3. Urči a₂₀.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 5 + 19 \cdot 3 = 62 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Součet prvních 100 přirozených čísel (1 + 2 + … + 100)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 5050, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Součet prvních 100 přirozených čísel (1 + 2 + … + 100)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{100 \cdot (1 + 100)}{2} = 5050 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Aritmetická posloupnost: a₃ = 10, a₇ = 22. Urči d.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 3, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Aritmetická posloupnost: a₃ = 10, a₇ = 22. Urči d.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( a_7 = a_3 + 4d \Rightarrow 12 = 4d \Rightarrow d = 3 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Geometrická posloupnost: a₁ = 3, q = 2. Urči a₆.$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 96, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Geometrická posloupnost: a₁ = 3, q = 2. Urči a₆.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 3 \cdot 2^5 = 96 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Součet prvních 5 členů geometrické posloupnosti 1, 3, 9, …?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 121, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Součet prvních 5 členů geometrické posloupnosti 1, 3, 9, …?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{3^5 - 1}{3 - 1} = \frac{242}{2} = 121 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Součet nekonečné řady 8 + 4 + 2 + 1 + …?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 16, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Součet nekonečné řady 8 + 4 + 2 + 1 + …?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{8}{1 - 0{,}5} = 16 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Posloupnost 2; −6; 18; −54; … je:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["aritmetická, d = −8","geometrická, q = −3","geometrická, q = 3","ani jedna"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Posloupnost 2; −6; 18; −54; … je:$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$V hledišti je v 1. řadě 20 sedadel, v každé další o 2 víc. Kolik sedadel je celkem ve 15 řadách?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 510, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$V hledišti je v 1. řadě 20 sedadel, v každé další o 2 víc. Kolik sedadel je celkem ve 15 řadách?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( a_{15} = 20 + 14 \cdot 2 = 48 \), \( s_{15} = \frac{15(20 + 48)}{2} = 510 \).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$n-tý člen aritmetické posloupnosti$mf$, $mf$aₙ = a₁ + (n − 1)·d$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$n-tý člen aritmetické posloupnosti$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Součet aritmetické posloupnosti$mf$, $mf$sₙ = n(a₁ + aₙ)/2$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Součet aritmetické posloupnosti$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$n-tý člen geometrické posloupnosti$mf$, $mf$aₙ = a₁ · qⁿ⁻¹$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$n-tý člen geometrické posloupnosti$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Součet geometrické posloupnosti$mf$, $mf$sₙ = a₁ · (qⁿ − 1)/(q − 1)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Součet geometrické posloupnosti$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Nekonečná geometrická řada (|q| < 1)$mf$, $mf$s = a₁ / (1 − q)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Nekonečná geometrická řada (|q| < 1)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1), $mf$Vztah mezi libovolnými členy aritm. posl.$mf$, $mf$aᵣ = aₛ + (r − s)·d$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Posloupnosti a řady$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Vztah mezi libovolnými členy aritm. posl.$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Kombinatorika$mf$, $mf$Pravidlo součinu, permutace, variace, kombinace, faktoriál$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Balíček – Kombinatorika$mf$, 'note', $mf$# Kombinatorika

## Rozhodovací otázky
1. **Záleží na pořadí?** Ano → permutace/variace. Ne → kombinace.
2. **Mohou se prvky opakovat?**
3. Vybírám **všechny** prvky (permutace), nebo jen **některé** (variace/kombinace)?

## Vzorce
| | bez opakování | s opakováním |
| --- | --- | --- |
| permutace (všech \( n \)) | \( n! \) | \( \frac{n!}{k_1! k_2! \cdots} \) |
| variace (\( k \) z \( n \), pořadí ano) | \( \frac{n!}{(n-k)!} \) | \( n^k \) |
| kombinace (\( k \) z \( n \), pořadí ne) | \( \binom{n}{k} = \frac{n!}{k!(n-k)!} \) | \( \binom{n+k-1}{k} \) |

## Užitečné
- **Pravidlo součinu:** 3 trička a 4 kalhoty → \( 3 \cdot 4 = 12 \) oblečení.
- **Pravidlo součtu:** buď jedno, nebo druhé (disjunktní) → sčítám.
- \( 0! = 1 \), \( \binom{n}{0} = \binom{n}{n} = 1 \), \( \binom{n}{k} = \binom{n}{n-k} \).
- Počet podání rukou mezi \( n \) lidmi: \( \binom{n}{2} \).
- Počet úhlopříček n-úhelníku: \( \frac{n(n-3)}{2} \).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and title = $mf$Balíček – Kombinatorika$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Kombinatorika

## Rozhodovací otázky
1. **Záleží na pořadí?** Ano → permutace/variace. Ne → kombinace.
2. **Mohou se prvky opakovat?**
3. Vybírám **všechny** prvky (permutace), nebo jen **některé** (variace/kombinace)?

## Vzorce
| | bez opakování | s opakováním |
| --- | --- | --- |
| permutace (všech \( n \)) | \( n! \) | \( \frac{n!}{k_1! k_2! \cdots} \) |
| variace (\( k \) z \( n \), pořadí ano) | \( \frac{n!}{(n-k)!} \) | \( n^k \) |
| kombinace (\( k \) z \( n \), pořadí ne) | \( \binom{n}{k} = \frac{n!}{k!(n-k)!} \) | \( \binom{n+k-1}{k} \) |

## Užitečné
- **Pravidlo součinu:** 3 trička a 4 kalhoty → \( 3 \cdot 4 = 12 \) oblečení.
- **Pravidlo součtu:** buď jedno, nebo druhé (disjunktní) → sčítám.
- \( 0! = 1 \), \( \binom{n}{0} = \binom{n}{n} = 1 \), \( \binom{n}{k} = \binom{n}{n-k} \).
- Počet podání rukou mezi \( n \) lidmi: \( \binom{n}{2} \).
- Počet úhlopříček n-úhelníku: \( \frac{n(n-3)}{2} \).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kolika způsoby lze seřadit 5 knih na poličce?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 120, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolika způsoby lze seřadit 5 knih na poličce?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 5! = 120 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Ze 10 běžců se rozdělují medaile (zlatá, stříbrná, bronzová). Kolik je možností?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 720, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Ze 10 běžců se rozdělují medaile (zlatá, stříbrná, bronzová). Kolik je možností?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Variace: \( 10 \cdot 9 \cdot 8 = 720 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kolika způsoby lze vybrat 3 členy výboru z 10 lidí?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 120, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolika způsoby lze vybrat 3 členy výboru z 10 lidí?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \binom{10}{3} = 120 \) – na pořadí nezáleží.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kolik je čtyřmístných PIN kódů z číslic 0–9 (mohou se opakovat)?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 10000, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik je čtyřmístných PIN kódů z číslic 0–9 (mohou se opakovat)?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 10^4 = 10\,000 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Na schůzce je 8 lidí a každý si podá ruku s každým. Kolik podání?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 28, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Na schůzce je 8 lidí a každý si podá ruku s každým. Kolik podání?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \binom{8}{2} = 28 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kolik různých „slov“ vznikne přeházením písmen slova MAMA?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 6, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik různých „slov“ vznikne přeházením písmen slova MAMA?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{4!}{2! \cdot 2!} = 6 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kolik úhlopříček má osmiúhelník?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 20, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik úhlopříček má osmiúhelník?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{8 \cdot 5}{2} = 20 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kolik trojmístných čísel lze sestavit z číslic 1, 2, 3, 4, 5, když se číslice neopakují?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 60, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik trojmístných čísel lze sestavit z číslic 1, 2, 3, 4, 5, když se číslice neopakují?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 5 \cdot 4 \cdot 3 = 60 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Losování 6 čísel ze 49 (na pořadí nezáleží) je:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["variace","permutace","kombinace","variace s opakováním"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Losování 6 čísel ze 49 (na pořadí nezáleží) je:$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Permutace n prvků$mf$, $mf$n!$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Permutace n prvků$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Variace k-té třídy z n (bez opakování)$mf$, $mf$n! / (n − k)!$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Variace k-té třídy z n (bez opakování)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Variace s opakováním$mf$, $mf$nᵏ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Variace s opakováním$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kombinace k z n$mf$, $mf$C(n,k) = n! / (k!(n − k)!)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kombinace k z n$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Permutace s opakováním$mf$, $mf$n! / (k₁! · k₂! · …)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Permutace s opakováním$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Kdy kombinace?$mf$, $mf$Vybírám část prvků a NEZÁLEŽÍ na pořadí.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Kdy kombinace?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$0! = ?$mf$, $mf$1$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$0! = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1), $mf$Počet úhlopříček n-úhelníku$mf$, $mf$n(n − 3)/2$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Kombinatorika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Počet úhlopříček n-úhelníku$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Pravděpodobnost a statistika$mf$, $mf$Klasická pravděpodobnost, jev opačný, nezávislé jevy, průměr, medián, modus$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Balíček – Pravděpodobnost a statistika$mf$, 'note', $mf$# Pravděpodobnost a statistika

## Klasická pravděpodobnost
$$P(A) = \frac{\text{počet příznivých výsledků}}{\text{počet všech výsledků}}, \quad 0 \le P(A) \le 1$$
- **Opačný jev:** \( P(A') = 1 - P(A) \) – „aspoň jeden“ se počítá nejsnáz přes opačný jev („ani jeden“).
- **Nezávislé jevy:** \( P(A \cap B) = P(A) \cdot P(B) \).
- **Neslučitelné jevy:** \( P(A \cup B) = P(A) + P(B) \).
- Obecně: \( P(A \cup B) = P(A) + P(B) - P(A \cap B) \).

## Statistika
- **Aritmetický průměr:** \( \bar{x} = \frac{x_1 + \cdots + x_n}{n} \). Vážený: \( \frac{\sum n_i x_i}{\sum n_i} \).
- **Medián:** prostřední hodnota **seřazeného** souboru (u sudého počtu průměr dvou prostředních).
- **Modus:** nejčastější hodnota.
- **Rozptyl:** \( s^2 = \frac{\sum (x_i - \bar{x})^2}{n} \), **směrodatná odchylka** \( s = \sqrt{s^2} \).
- **Relativní četnost:** \( \frac{n_i}{n} \) (často v %).

> Medián je odolnější vůči extrémním hodnotám než průměr (proto „mediánová mzda“).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and title = $mf$Balíček – Pravděpodobnost a statistika$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Pravděpodobnost a statistika

## Klasická pravděpodobnost
$$P(A) = \frac{\text{počet příznivých výsledků}}{\text{počet všech výsledků}}, \quad 0 \le P(A) \le 1$$
- **Opačný jev:** \( P(A') = 1 - P(A) \) – „aspoň jeden“ se počítá nejsnáz přes opačný jev („ani jeden“).
- **Nezávislé jevy:** \( P(A \cap B) = P(A) \cdot P(B) \).
- **Neslučitelné jevy:** \( P(A \cup B) = P(A) + P(B) \).
- Obecně: \( P(A \cup B) = P(A) + P(B) - P(A \cap B) \).

## Statistika
- **Aritmetický průměr:** \( \bar{x} = \frac{x_1 + \cdots + x_n}{n} \). Vážený: \( \frac{\sum n_i x_i}{\sum n_i} \).
- **Medián:** prostřední hodnota **seřazeného** souboru (u sudého počtu průměr dvou prostředních).
- **Modus:** nejčastější hodnota.
- **Rozptyl:** \( s^2 = \frac{\sum (x_i - \bar{x})^2}{n} \), **směrodatná odchylka** \( s = \sqrt{s^2} \).
- **Relativní četnost:** \( \frac{n_i}{n} \) (často v %).

> Medián je odolnější vůči extrémním hodnotám než průměr (proto „mediánová mzda“).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Hodím kostkou. Jaká je pravděpodobnost, že padne číslo větší než 4? (desetinným číslem, na 3 místa)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 0.333, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Hodím kostkou. Jaká je pravděpodobnost, že padne číslo větší než 4? (desetinným číslem, na 3 místa)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Příznivé 5 a 6: \( \frac{2}{6} = \frac{1}{3} \approx 0{,}333 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Hodím dvěma kostkami. Pravděpodobnost, že součet bude 7? (desetinným číslem, na 3 místa)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 0.167, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Hodím dvěma kostkami. Pravděpodobnost, že součet bude 7? (desetinným číslem, na 3 místa)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$6 příznivých dvojic z 36: \( \frac{1}{6} \approx 0{,}167 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Třikrát hodím mincí. Pravděpodobnost, že padne aspoň jednou orel? (desetinným číslem)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 0.875, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Třikrát hodím mincí. Pravděpodobnost, že padne aspoň jednou orel? (desetinným číslem)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 1 - \left(\frac{1}{2}\right)^3 = \frac{7}{8} = 0{,}875 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$V osudí je 5 bílých a 3 černé koule. Táhnu 2 bez vracení. Pravděpodobnost, že obě budou bílé? (na 3 desetinná místa)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 0.357, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$V osudí je 5 bílých a 3 černé koule. Táhnu 2 bez vracení. Pravděpodobnost, že obě budou bílé? (na 3 desetinná místa)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{5}{8} \cdot \frac{4}{7} = \frac{20}{56} \approx 0{,}357 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Medián souboru 7, 2, 9, 4, 5, 1?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 4.5, 0.001
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Medián souboru 7, 2, 9, 4, 5, 1?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Seřazeno: 1, 2, 4, 5, 7, 9 → \( \frac{4 + 5}{2} = 4{,}5 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Známky: 1, 1, 2, 3, 3, 3, 4. Aritmetický průměr? (na 2 desetinná místa)$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2.43, 0.01
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Známky: 1, 1, 2, 3, 3, 3, 4. Aritmetický průměr? (na 2 desetinná místa)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \frac{17}{7} \approx 2{,}43 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Modus souboru 1, 1, 2, 3, 3, 3, 4?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 3, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Modus souboru 1, 1, 2, 3, 3, 3, 4?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Průměr 4 písemek je 2,5. Jakou známku musím dostat z 5. písemky, aby byl celkový průměr 2,4?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 2, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Průměr 4 písemek je 2,5. Jakou známku musím dostat z 5. písemky, aby byl celkový průměr 2,4?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Potřebný součet \( 5 \cdot 2{,}4 = 12 \), mám \( 4 \cdot 2{,}5 = 10 \) → známka 2.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Které tvrzení platí pro opačný jev?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["P(A') = P(A)","P(A') = 1 − P(A)","P(A') = 1/P(A)","P(A') = P(A) − 1"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Které tvrzení platí pro opačný jev?$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Klasická pravděpodobnost$mf$, $mf$P = příznivé / všechny$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Klasická pravděpodobnost$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Opačný jev$mf$, $mf$P(A') = 1 − P(A)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Opačný jev$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Nezávislé jevy – oba nastanou$mf$, $mf$P(A ∩ B) = P(A) · P(B)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Nezávislé jevy – oba nastanou$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$„Aspoň jeden“ – jak počítat?$mf$, $mf$1 − P(ani jeden)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$„Aspoň jeden“ – jak počítat?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Medián$mf$, $mf$Prostřední hodnota seřazeného souboru (u sudého počtu průměr dvou prostředních).$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Medián$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Modus$mf$, $mf$Nejčastější hodnota.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Modus$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1), $mf$Směrodatná odchylka$mf$, $mf$Odmocnina z rozptylu: s = √(Σ(xᵢ − x̄)² / n)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Pravděpodobnost a statistika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Směrodatná odchylka$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Množiny a výroková logika$mf$, $mf$Množinové operace, intervaly, Vennovy diagramy, výroky a jejich negace$mf$, 2,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Balíček – Množiny a výroková logika$mf$, 'note', $mf$# Množiny a výroková logika

## Množiny
- Průnik \( A \cap B \) (v obou), sjednocení \( A \cup B \) (aspoň v jedné), rozdíl \( A \setminus B \) (v A, ne v B), doplněk \( A' \).
- Počet prvků sjednocení: \( |A \cup B| = |A| + |B| - |A \cap B| \).
- Vennovy diagramy: začínej vyplňovat **od průniku**.

## Výroky
- Výrok = tvrzení, o kterém lze říct, zda je pravdivé.
- Konjunkce \( A \wedge B \) (a zároveň), disjunkce \( A \vee B \) (nebo), implikace \( A \Rightarrow B \) (jestliže, pak – nepravdivá jen když A platí a B ne), ekvivalence \( A \Leftrightarrow B \).

## Negace
| výrok | negace |
| --- | --- |
| \( A \wedge B \) | \( \neg A \vee \neg B \) |
| \( A \vee B \) | \( \neg A \wedge \neg B \) |
| \( A \Rightarrow B \) | \( A \wedge \neg B \) |
| „Všichni …“ | „Aspoň jeden ne…“ |
| „Aspoň jeden …“ | „Žádný …“ |
| „Aspoň 3“ | „Nejvýše 2“ |$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and title = $mf$Balíček – Množiny a výroková logika$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Množiny a výroková logika

## Množiny
- Průnik \( A \cap B \) (v obou), sjednocení \( A \cup B \) (aspoň v jedné), rozdíl \( A \setminus B \) (v A, ne v B), doplněk \( A' \).
- Počet prvků sjednocení: \( |A \cup B| = |A| + |B| - |A \cap B| \).
- Vennovy diagramy: začínej vyplňovat **od průniku**.

## Výroky
- Výrok = tvrzení, o kterém lze říct, zda je pravdivé.
- Konjunkce \( A \wedge B \) (a zároveň), disjunkce \( A \vee B \) (nebo), implikace \( A \Rightarrow B \) (jestliže, pak – nepravdivá jen když A platí a B ne), ekvivalence \( A \Leftrightarrow B \).

## Negace
| výrok | negace |
| --- | --- |
| \( A \wedge B \) | \( \neg A \vee \neg B \) |
| \( A \vee B \) | \( \neg A \wedge \neg B \) |
| \( A \Rightarrow B \) | \( A \wedge \neg B \) |
| „Všichni …“ | „Aspoň jeden ne…“ |
| „Aspoň jeden …“ | „Žádný …“ |
| „Aspoň 3“ | „Nejvýše 2“ |$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Ve třídě 30 žáků: 18 hraje fotbal, 12 florbal, 5 oba sporty. Kolik žáků nehraje ani jeden?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 5, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Ve třídě 30 žáků: 18 hraje fotbal, 12 florbal, 5 oba sporty. Kolik žáků nehraje ani jeden?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( |F \cup B| = 18 + 12 - 5 = 25 \), tedy \( 30 - 25 = 5 \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace výroku „Všichni žáci napsali test.“$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Žádný žák nenapsal test.","Aspoň jeden žák nenapsal test.","Všichni žáci nenapsali test.","Aspoň jeden žák napsal test."]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Negace výroku „Všichni žáci napsali test.“$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace výroku „Prší a je zima.“$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Neprší a není zima.","Neprší nebo není zima.","Prší nebo je zima.","Jestliže prší, není zima."]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Negace výroku „Prší a je zima.“$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$De Morganovo pravidlo: negace konjunkce je disjunkce negací.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace výroku „Mám aspoň 3 sourozence.“$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["Mám nejvýše 3 sourozence.","Mám nejvýše 2 sourozence.","Mám přesně 2 sourozence.","Nemám žádného sourozence."]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Negace výroku „Mám aspoň 3 sourozence.“$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Kdy je implikace A ⇒ B nepravdivá?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["A neplatí, B platí","A platí, B neplatí","obě neplatí","obě platí"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kdy je implikace A ⇒ B nepravdivá?$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$A = (1; 5⟩, B = ⟨3; 7). Průnik A ∩ B:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["⟨3; 5⟩","(1; 7)","(3; 5)","(1; 3⟩"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$A = (1; 5⟩, B = ⟨3; 7). Průnik A ∩ B:$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$|A ∪ B| = ?$mf$, $mf$|A| + |B| − |A ∩ B|$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$|A ∪ B| = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace „A a zároveň B“$mf$, $mf$non A nebo non B$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Negace „A a zároveň B“$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace „A nebo B“$mf$, $mf$non A a zároveň non B$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Negace „A nebo B“$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace implikace A ⇒ B$mf$, $mf$A a zároveň non B$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Negace implikace A ⇒ B$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace „Všichni …“$mf$, $mf$„Aspoň jeden ne…“$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Negace „Všichni …“$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1), $mf$Negace „aspoň n“$mf$, $mf$„nejvýše n − 1“$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Množiny a výroková logika$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Negace „aspoň n“$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'ma', $mf$Komplexní čísla$mf$, $mf$Algebraický a goniometrický tvar, operace, absolutní hodnota$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'ma')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'ma', (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Balíček – Komplexní čísla$mf$, 'note', $mf$# Komplexní čísla

- \( i^2 = -1 \). Algebraický tvar \( z = a + bi \), \( a \) = reálná, \( b \) = imaginární část.
- **Komplexně sdružené:** \( \bar{z} = a - bi \). Platí \( z \cdot \bar{z} = a^2 + b^2 \).
- **Absolutní hodnota:** \( |z| = \sqrt{a^2 + b^2} \) (vzdálenost od počátku v Gaussově rovině).
- **Dělení:** rozšířím zlomek komplexně sdruženým jmenovatelem.
- Mocniny \( i \): \( i, -1, -i, 1 \) – opakují se po 4.

## Goniometrický tvar
\( z = |z| (\cos \varphi + i \sin \varphi) \). Moivreova věta: \( z^n = |z|^n (\cos n\varphi + i \sin n\varphi) \).

## Kvadratická rovnice se záporným D
\( x^2 + 2x + 5 = 0 \): \( D = -16 \), \( x = \frac{-2 \pm 4i}{2} = -1 \pm 2i \).$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and title = $mf$Balíček – Komplexní čísla$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'ma', c.ord - 1, c.content
from m, unnest(array[$mf$# Komplexní čísla

- \( i^2 = -1 \). Algebraický tvar \( z = a + bi \), \( a \) = reálná, \( b \) = imaginární část.
- **Komplexně sdružené:** \( \bar{z} = a - bi \). Platí \( z \cdot \bar{z} = a^2 + b^2 \).
- **Absolutní hodnota:** \( |z| = \sqrt{a^2 + b^2} \) (vzdálenost od počátku v Gaussově rovině).
- **Dělení:** rozšířím zlomek komplexně sdruženým jmenovatelem.
- Mocniny \( i \): \( i, -1, -i, 1 \) – opakují se po 4.

## Goniometrický tvar
\( z = |z| (\cos \varphi + i \sin \varphi) \). Moivreova věta: \( z^n = |z|^n (\cos n\varphi + i \sin n\varphi) \).

## Kvadratická rovnice se záporným D
\( x^2 + 2x + 5 = 0 \): \( D = -16 \), \( x = \frac{-2 \pm 4i}{2} = -1 \pm 2i \).$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Absolutní hodnota čísla z = 3 − 4i?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 5, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Absolutní hodnota čísla z = 3 − 4i?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( \sqrt{9 + 16} = 5 \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$(2 + 3i)(1 − i) = ?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["2 − 3i","5 + i","−1 + i","5 − i"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$(2 + 3i)(1 − i) = ?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2 - 2i + 3i - 3i^2 = 2 + i + 3 = 5 + i \).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Kolik je i²⁰²⁷?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["1","i","−1","−i"]$mf$::jsonb, 3, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kolik je i²⁰²⁷?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 2027 = 4 \cdot 506 + 3 \), \( i^3 = -i \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Kořeny rovnice x² + 4 = 0:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["±2","±2i","±4i","nemá kořeny ani v ℂ"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Kořeny rovnice x² + 4 = 0:$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Reálná část čísla (1 + i)²?$mf$, 'numeric', 3, $mf$Maturify – balíček$mf$,
    null, null, 0, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Reálná část čísla (1 + i)²?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$\( 1 + 2i + i^2 = 2i \).$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Komplexně sdružené číslo k z = −2 + 7i:$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["2 − 7i","−2 − 7i","2 + 7i","7 − 2i"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Komplexně sdružené číslo k z = −2 + 7i:$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$i² = ?$mf$, $mf$−1$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$i² = ?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Absolutní hodnota z = a + bi$mf$, $mf$|z| = √(a² + b²)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Absolutní hodnota z = a + bi$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Komplexně sdružené k a + bi$mf$, $mf$a − bi$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Komplexně sdružené k a + bi$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Jak dělit komplexní čísla?$mf$, $mf$Rozšířit zlomek komplexně sdruženým jmenovatelem.$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Jak dělit komplexní čísla?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1), $mf$Moivreova věta$mf$, $mf$zⁿ = |z|ⁿ (cos nφ + i sin nφ)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'ma' and lower(btrim(title)) = lower(btrim($mf$Komplexní čísla$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Moivreova věta$mf$)));
commit;
