begin;
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Grammar: Tenses$mf$, $mf$Gramatika k didaktickému testu – časy$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Balíček – Grammar: Tenses$mf$, 'note', $mf$# Tenses – overview

| Tense | Form | Use | Signal words |
| --- | --- | --- | --- |
| Present simple | I work / he works | habits, facts | always, usually, every day |
| Present continuous | I am working | now, temporary, future arrangements | now, at the moment, tonight |
| Past simple | I worked / went | finished action at a specific time | yesterday, ago, in 2020, last week |
| Past continuous | I was working | action in progress in the past | while, when (interrupted) |
| Present perfect | I have worked | past → present, experience, result | ever, never, already, yet, just, since, for |
| Present perfect continuous | I have been working | duration up to now | for two hours, since morning, how long |
| Past perfect | I had worked | before another past action | before, after, by the time |
| Future (will) | I will work | spontaneous decision, prediction | I think, probably |
| going to | I'm going to work | plan, evidence | look at those clouds… |

> **Since** + point in time (since 2020), **for** + period (for three years).
> **Stative verbs** (know, like, want, believe) are not used in continuous: *I know* ✓, *I am knowing* ✗.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and title = $mf$Balíček – Grammar: Tenses$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Tenses – overview

| Tense | Form | Use | Signal words |
| --- | --- | --- | --- |
| Present simple | I work / he works | habits, facts | always, usually, every day |
| Present continuous | I am working | now, temporary, future arrangements | now, at the moment, tonight |
| Past simple | I worked / went | finished action at a specific time | yesterday, ago, in 2020, last week |
| Past continuous | I was working | action in progress in the past | while, when (interrupted) |
| Present perfect | I have worked | past → present, experience, result | ever, never, already, yet, just, since, for |
| Present perfect continuous | I have been working | duration up to now | for two hours, since morning, how long |
| Past perfect | I had worked | before another past action | before, after, by the time |
| Future (will) | I will work | spontaneous decision, prediction | I think, probably |
| going to | I'm going to work | plan, evidence | look at those clouds… |

> **Since** + point in time (since 2020), **for** + period (for three years).
> **Stative verbs** (know, like, want, believe) are not used in continuous: *I know* ✓, *I am knowing* ✗.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$She ___ to school by bus every day.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["go","goes","is going","has gone"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$She ___ to school by bus every day.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Habit + 3rd person → present simple *goes*.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Look! It ___.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["snows","snowed","is snowing","has snowed"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Look! It ___.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Happening now → present continuous.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$I ___ him yesterday.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["have seen","saw","see","had seen"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I ___ him yesterday.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Yesterday* = finished time → past simple.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$I ___ in Ostrov since 2010.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["live","lived","am living","have lived"]$mf$::jsonb, 3, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I ___ in Ostrov since 2010.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Since* → present perfect.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Have you ___ been to London?$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["ever","yet","already","ago"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Have you ___ been to London?$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$I haven't finished my homework ___.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["already","yet","still","just"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I haven't finished my homework ___.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Yet* in negatives and questions, at the end.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$While I ___ TV, the phone rang.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["watched","was watching","have watched","am watching"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$While I ___ TV, the phone rang.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Longer action in progress → past continuous.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$When we arrived, the film ___ already ___.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["has / started","had / started","was / starting","did / start"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$When we arrived, the film ___ already ___.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Earlier past → past perfect.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$How long ___ you ___ for the bus? – For 20 minutes.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["did / wait","are / waiting","have / been waiting","were / waiting"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How long ___ you ___ for the bus? – For 20 minutes.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Duration up to now → present perfect continuous.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Look at those clouds. It ___ rain.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["will","is going to","rains","is raining"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Look at those clouds. It ___ rain.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Prediction based on evidence → *going to*.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$I'm tired. I think I ___ go to bed.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["will","am going","go","am going to going"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I'm tired. I think I ___ go to bed.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Spontaneous decision → *will*.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$We ___ our grandparents next Sunday – it's all arranged.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["visit","are visiting","will be visit","visited"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$We ___ our grandparents next Sunday – it's all arranged.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Fixed arrangement → present continuous.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$I ___ this song. It's great!$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["am loving","love","am love","loving"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I ___ this song. It's great!$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Love* is a stative verb.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$He left the company three years ___.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["ago","since","for","before ago"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$He left the company three years ___.$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$since vs for$mf$, $mf$since + bod v čase (since Monday), for + doba (for two days)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$since vs for$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Present perfect – kdy?$mf$, $mf$Děj z minulosti s dopadem na přítomnost, zkušenost (ever/never), already/yet/just$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Present perfect – kdy?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Past simple – kdy?$mf$, $mf$Ukončený děj v určitém čase (yesterday, ago, last year)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Past simple – kdy?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Past perfect – kdy?$mf$, $mf$Děj, který proběhl před jiným minulým dějem (had + 3. tvar)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Past perfect – kdy?$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$will vs going to$mf$, $mf$will = spontánní rozhodnutí/odhad; going to = plán nebo jasný důkaz$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$will vs going to$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1), $mf$Stavová slovesa$mf$, $mf$know, like, love, want, believe, need – nepoužívají se v průběhovém čase$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Tenses$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Stavová slovesa$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Grammar: Conditionals, Passive, Reported Speech$mf$, $mf$Gramatika k didaktickému testu – podmínky, trpný rod, nepřímá řeč$mf$, 4,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$Balíček – Grammar: Conditionals, Passive, Reported Speech$mf$, 'note', $mf$# Conditionals, Passive, Reported Speech

## Conditionals
| Type | If-clause | Main clause | Meaning |
| --- | --- | --- | --- |
| 0 | if + present | present | always true: *If you heat ice, it melts.* |
| 1 | if + present | will + inf | real future: *If it rains, I'll stay home.* |
| 2 | if + past | would + inf | unreal now: *If I had money, I would buy a car.* |
| 3 | if + past perfect | would have + 3rd form | unreal past: *If I had studied, I would have passed.* |

> Never *will* in the if-clause! *If I **will** see him* ✗. In type 2: *If I **were** you…*

## Passive voice
**be + past participle**: *The car **is made** in Germany. The house **was built** in 1900. The work **has been done**.*
Agent with **by**: *Hamlet was written by Shakespeare.*

## Reported speech
Tenses move one step back: *"I am tired."* → *She said (that) she **was** tired.*
- present → past, past/present perfect → past perfect, will → would, can → could
- here → there, today → that day, tomorrow → the next day, yesterday → the day before
- Questions: *"Where do you live?"* → *He asked me **where I lived**.* (no do/does, normal word order)$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and title = $mf$Balíček – Grammar: Conditionals, Passive, Reported Speech$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Conditionals, Passive, Reported Speech

## Conditionals
| Type | If-clause | Main clause | Meaning |
| --- | --- | --- | --- |
| 0 | if + present | present | always true: *If you heat ice, it melts.* |
| 1 | if + present | will + inf | real future: *If it rains, I'll stay home.* |
| 2 | if + past | would + inf | unreal now: *If I had money, I would buy a car.* |
| 3 | if + past perfect | would have + 3rd form | unreal past: *If I had studied, I would have passed.* |

> Never *will* in the if-clause! *If I **will** see him* ✗. In type 2: *If I **were** you…*

## Passive voice
**be + past participle**: *The car **is made** in Germany. The house **was built** in 1900. The work **has been done**.*
Agent with **by**: *Hamlet was written by Shakespeare.*

## Reported speech
Tenses move one step back: *"I am tired."* → *She said (that) she **was** tired.*
- present → past, past/present perfect → past perfect, will → would, can → could
- here → there, today → that day, tomorrow → the next day, yesterday → the day before
- Questions: *"Where do you live?"* → *He asked me **where I lived**.* (no do/does, normal word order)$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$If it ___ tomorrow, we will cancel the trip.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["will rain","rains","rained","would rain"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$If it ___ tomorrow, we will cancel the trip.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$1st conditional – no *will* after *if*.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$If I ___ you, I would apologise.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["am","was being","were","will be"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$If I ___ you, I would apologise.$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$If I had known about the party, I ___.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["would come","will come","would have come","had come"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$If I had known about the party, I ___.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$3rd conditional.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$If you heat water to 100 °C, it ___.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["boils","will boiled","would boil","boiled"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$If you heat water to 100 °C, it ___.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Zero conditional – general truth.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$The Mona Lisa ___ by Leonardo da Vinci.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["painted","was painted","has painting","is painting"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$The Mona Lisa ___ by Leonardo da Vinci.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$English ___ all over the world.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["speaks","is spoken","is speaking","spoke"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$English ___ all over the world.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$The new bridge ___ next year.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["will build","will be built","is building","builds"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$The new bridge ___ next year.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$My bike ___ last night.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["was stolen","stole","has stolen","is stolen"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$My bike ___ last night.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$"I'm hungry," she said. → She said she ___ hungry.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["is","was","has been","will be"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$"I'm hungry," she said. → She said she ___ hungry.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$"I will call you," he said. → He said he ___ call me.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["will","would","can","shall"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$"I will call you," he said. → He said he ___ call me.$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$"Where do you live?" → She asked me where ___.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["do I live","I lived","did I live","I live"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$"Where do you live?" → She asked me where ___.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Reported questions have statement word order.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$I wish I ___ more time.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["have","had","will have","am having"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I wish I ___ more time.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Wish* about present → past simple.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$1st conditional$mf$, $mf$If + present, will + infinitive (reálná budoucnost)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$1st conditional$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$2nd conditional$mf$, $mf$If + past, would + infinitive (nereálné teď)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$2nd conditional$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$3rd conditional$mf$, $mf$If + past perfect, would have + 3. tvar (nereálná minulost)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$3rd conditional$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$Trpný rod – tvar$mf$, $mf$be (ve správném čase) + 3. tvar slovesa$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Trpný rod – tvar$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$Nepřímá řeč – posun časů$mf$, $mf$present → past, will → would, can → could, past → past perfect$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Nepřímá řeč – posun časů$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1), $mf$tomorrow v nepřímé řeči$mf$, $mf$the next day / the following day$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Conditionals, Passive, Reported Speech$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$tomorrow v nepřímé řeči$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$, $mf$Gramatika k didaktickému testu – členy, předložky, modální slovesa, tvoření slov$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$Balíček – Grammar: Articles, Prepositions, Modals, Word Formation$mf$, 'note', $mf$# Articles, Prepositions, Modals, Word Formation

## Articles
- **a/an** – first mention, one of many, jobs: *She's **a** nurse. I saw **a** dog.*
- **the** – known/unique: ***the** sun, **the** dog I told you about, **the** USA, **the** Thames*
- **no article** – general plural/uncountable: *I like **cats**. **Water** is important.* Most countries, cities, meals: *Prague, lunch*.

## Prepositions of time
- **at** 7 o'clock, at night, at the weekend (BrE)
- **on** Monday, on 5 May, on my birthday
- **in** May, in 2026, in summer, in the morning

## Modal verbs
- **must** (inner obligation) vs **have to** (outside rule); **mustn't** = zákaz, **don't have to** = nemusím
- **can / could / be able to** – ability; **may / might** – possibility
- **should** – advice; **must have done** – deduction about the past

## Word formation
- noun: -tion (inform**ation**), -ment (develop**ment**), -ness (happi**ness**), -ity (possibil**ity**)
- adjective: -ful (use**ful**), -less (use**less**), -ous (danger**ous**), -able (comfort**able**)
- negative: **un**happy, **im**possible, **in**correct, **dis**agree, **ir**regular$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and title = $mf$Balíček – Grammar: Articles, Prepositions, Modals, Word Formation$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Articles, Prepositions, Modals, Word Formation

## Articles
- **a/an** – first mention, one of many, jobs: *She's **a** nurse. I saw **a** dog.*
- **the** – known/unique: ***the** sun, **the** dog I told you about, **the** USA, **the** Thames*
- **no article** – general plural/uncountable: *I like **cats**. **Water** is important.* Most countries, cities, meals: *Prague, lunch*.

## Prepositions of time
- **at** 7 o'clock, at night, at the weekend (BrE)
- **on** Monday, on 5 May, on my birthday
- **in** May, in 2026, in summer, in the morning

## Modal verbs
- **must** (inner obligation) vs **have to** (outside rule); **mustn't** = zákaz, **don't have to** = nemusím
- **can / could / be able to** – ability; **may / might** – possibility
- **should** – advice; **must have done** – deduction about the past

## Word formation
- noun: -tion (inform**ation**), -ment (develop**ment**), -ness (happi**ness**), -ity (possibil**ity**)
- adjective: -ful (use**ful**), -less (use**less**), -ous (danger**ous**), -able (comfort**able**)
- negative: **un**happy, **im**possible, **in**correct, **dis**agree, **ir**regular$mf$]::text[]) with ordinality as c(content, ord);
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$She is ___ engineer.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["a","an","the","—"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$She is ___ engineer.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$___ Thames flows through London.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["A","—","The","An"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$___ Thames flows through London.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$I usually have ___ breakfast at seven.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["a","the","—","an"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I usually have ___ breakfast at seven.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$See you ___ Monday!$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["in","at","on","by"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$See you ___ Monday!$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$I was born ___ 2008.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["on","in","at","since"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I was born ___ 2008.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$The shop closes ___ 6 p.m.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["at","in","on","for"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$The shop closes ___ 6 p.m.$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$You ___ smoke here – it's forbidden.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["don't have to","mustn't","needn't","shouldn't to"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$You ___ smoke here – it's forbidden.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Mustn't* = it is not allowed.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$Tomorrow is Saturday, so I ___ get up early.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["mustn't","don't have to","can't","haven't"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Tomorrow is Saturday, so I ___ get up early.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Don't have to* = it isn't necessary.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$You look ill. You ___ see a doctor.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["should","must to","might to","would"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$You look ill. You ___ see a doctor.$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$He isn't answering. He ___ be asleep.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["must","should","mustn't","has to"]$mf$::jsonb, 0, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$He isn't answering. He ___ be asleep.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Logical deduction.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$This app is really ___. (USE)$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["useness","useful","usement","usely"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$This app is really ___. (USE)$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$It's ___ to finish it today. (POSSIBLE)$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["unpossible","inpossible","impossible","dispossible"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$It's ___ to finish it today. (POSSIBLE)$mf$)))
  returning id;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$Thank you for the ___. (INFORM)$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["informing","informations","information","informative"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Thank you for the ___. (INFORM)$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$*Information* is uncountable – no -s.$mf$ from nq;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$I'm interested ___ computers.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["on","in","at","about"]$mf$::jsonb, 1, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$I'm interested ___ computers.$mf$)))
  returning id;
insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$It depends ___ the weather.$mf$, 'choice', 3, $mf$Maturify – balíček$mf$,
    $mf$["of","from","on","at"]$mf$::jsonb, 2, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$It depends ___ the weather.$mf$)))
  returning id;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$at / on / in (čas)$mf$, $mf$at + hodina, on + den/datum, in + měsíc/rok/roční období$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$at / on / in (čas)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$mustn't vs don't have to$mf$, $mf$mustn't = nesmím; don't have to = nemusím$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$mustn't vs don't have to$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$a vs an$mf$, $mf$an před samohláskou ve výslovnosti: an hour, a university$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$a vs an$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$interested … / good … / afraid …$mf$, $mf$interested in, good at, afraid of$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$interested … / good … / afraid …$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$depend …$mf$, $mf$depend on$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$depend …$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1), $mf$Záporné předpony$mf$, $mf$un-, in-, im- (před p/m/b), ir- (před r), il- (před l), dis-$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Grammar: Articles, Prepositions, Modals, Word Formation$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Záporné předpony$mf$)));
commit;
