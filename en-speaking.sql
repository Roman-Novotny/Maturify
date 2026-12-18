begin;
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Family and Relationships$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Family and Relationships$mf$, 'note', $mf$# Family and Relationships

Talk about your family members, what they do, how you get on, and family life in general.

## Key vocabulary

| English | Česky |

| --- | --- |

| relatives | příbuzní |

| siblings | sourozenci |

| only child | jedináček |

| to get on well with sb | dobře vycházet s někým |

| to look after | starat se o |

| to resemble / take after | podobat se (rodiči) |

| single-parent family | neúplná rodina |

| generation gap | mezigenerační propast |

| to grow up | vyrůstat |

| household chores | domácí práce |

## Useful phrases

- There are four of us in my family.

- I take after my dad – we are both quite stubborn.

- We usually get together at weekends / on Sunday lunch.

- Sometimes we argue about…, but we always make up.

## Typical examiner questions

- Describe your family.

- What do you do together as a family?

- What makes a good parent?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Family and Relationships$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Family and Relationships

Talk about your family members, what they do, how you get on, and family life in general.

## Key vocabulary

| English | Česky |

| --- | --- |

| relatives | příbuzní |

| siblings | sourozenci |

| only child | jedináček |

| to get on well with sb | dobře vycházet s někým |

| to look after | starat se o |

| to resemble / take after | podobat se (rodiči) |

| single-parent family | neúplná rodina |

| generation gap | mezigenerační propast |

| to grow up | vyrůstat |

| household chores | domácí práce |

## Useful phrases

- There are four of us in my family.

- I take after my dad – we are both quite stubborn.

- We usually get together at weekends / on Sunday lunch.

- Sometimes we argue about…, but we always make up.

## Typical examiner questions

- Describe your family.

- What do you do together as a family?

- What makes a good parent?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$Describe your family.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Describe your family.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Who belongs to it, ages, jobs, characters; who you are closest to and why; one typical family situation.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$What do you do together as a family?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What do you do together as a family?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Weekends, holidays, celebrations (Christmas, birthdays), sharing chores; example of a recent family event.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$What makes a good parent?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What makes a good parent?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Patience, trust, giving freedom but setting limits, spending time; compare generations; your own future plans.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$relatives$mf$, $mf$příbuzní$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$relatives$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$siblings$mf$, $mf$sourozenci$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$siblings$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$only child$mf$, $mf$jedináček$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$only child$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$to get on well with sb$mf$, $mf$dobře vycházet s někým$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to get on well with sb$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$to look after$mf$, $mf$starat se o$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to look after$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$to resemble / take after$mf$, $mf$podobat se (rodiči)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to resemble / take after$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$single-parent family$mf$, $mf$neúplná rodina$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$single-parent family$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$generation gap$mf$, $mf$mezigenerační propast$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$generation gap$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$to grow up$mf$, $mf$vyrůstat$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to grow up$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1), $mf$household chores$mf$, $mf$domácí práce$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Family and Relationships$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$household chores$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Housing and Home$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Housing and Home$mf$, 'note', $mf$# Housing and Home

Describe where you live, your room, and compare living in a flat/house, city/countryside.

## Key vocabulary

| English | Česky |

| --- | --- |

| detached house | samostatně stojící dům |

| semi-detached house | dvojdům |

| block of flats | panelák / činžovní dům |

| suburbs | předměstí |

| to rent / tenant | pronajmout si / nájemník |

| landlord | pronajímatel |

| mortgage | hypotéka |

| neighbourhood | čtvrť, okolí |

| cosy | útulný |

| to move out | odstěhovat se |

## Useful phrases

- I live in a three-bedroom flat on the fourth floor.

- The best thing about my room is… / What I'd change is…

- Living in the countryside is cheaper, but you depend on a car.

- My dream home would be…

## Typical examiner questions

- Describe your home and your room.

- Is it better to live in a house or in a flat?

- Why is it hard for young people to get their own housing today?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Housing and Home$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Housing and Home

Describe where you live, your room, and compare living in a flat/house, city/countryside.

## Key vocabulary

| English | Česky |

| --- | --- |

| detached house | samostatně stojící dům |

| semi-detached house | dvojdům |

| block of flats | panelák / činžovní dům |

| suburbs | předměstí |

| to rent / tenant | pronajmout si / nájemník |

| landlord | pronajímatel |

| mortgage | hypotéka |

| neighbourhood | čtvrť, okolí |

| cosy | útulný |

| to move out | odstěhovat se |

## Useful phrases

- I live in a three-bedroom flat on the fourth floor.

- The best thing about my room is… / What I'd change is…

- Living in the countryside is cheaper, but you depend on a car.

- My dream home would be…

## Typical examiner questions

- Describe your home and your room.

- Is it better to live in a house or in a flat?

- Why is it hard for young people to get their own housing today?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$Describe your home and your room.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Describe your home and your room.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Type of home, location, rooms, furniture, what you like/dislike, what you'd change.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$Is it better to live in a house or in a flat?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Is it better to live in a house or in a flat?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Pros/cons: garden, privacy, maintenance, price, neighbours; your preference with reasons.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$Why is it hard for young people to get their own housing today?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Why is it hard for young people to get their own housing today?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Prices, mortgages, rents in cities; living with parents longer; possible solutions.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$detached house$mf$, $mf$samostatně stojící dům$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$detached house$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$semi-detached house$mf$, $mf$dvojdům$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$semi-detached house$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$block of flats$mf$, $mf$panelák / činžovní dům$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$block of flats$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$suburbs$mf$, $mf$předměstí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$suburbs$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$to rent / tenant$mf$, $mf$pronajmout si / nájemník$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to rent / tenant$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$landlord$mf$, $mf$pronajímatel$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$landlord$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$mortgage$mf$, $mf$hypotéka$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$mortgage$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$neighbourhood$mf$, $mf$čtvrť, okolí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$neighbourhood$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$cosy$mf$, $mf$útulný$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$cosy$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1), $mf$to move out$mf$, $mf$odstěhovat se$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Housing and Home$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to move out$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$, 'note', $mf$# My Hometown – Ostrov and the Karlovy Vary Region

Introduce your town and region: history, sights, what young people can do there.

## Key vocabulary

| English | Česky |

| --- | --- |

| spa town | lázeňské město |

| chateau / castle | zámek / hrad |

| sights / landmarks | pamětihodnosti |

| surroundings | okolí |

| Ore Mountains | Krušné hory |

| uranium mining | těžba uranu |

| inhabitants | obyvatelé |

| public transport | MHD, veřejná doprava |

| to be located | nacházet se |

| commuter | dojíždějící |

## Useful phrases

- Ostrov is a small town near Karlovy Vary, at the foot of the Ore Mountains.

- It is known for its chateau, the Palace Garden and its uranium-mining history.

- There isn't much to do for young people, but nature around is beautiful.

- If I could change one thing about my town, I would…

## Typical examiner questions

- Introduce your hometown.

- What would you show a foreign friend in your region?

- Would you like to stay in your hometown in the future?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# My Hometown – Ostrov and the Karlovy Vary Region

Introduce your town and region: history, sights, what young people can do there.

## Key vocabulary

| English | Česky |

| --- | --- |

| spa town | lázeňské město |

| chateau / castle | zámek / hrad |

| sights / landmarks | pamětihodnosti |

| surroundings | okolí |

| Ore Mountains | Krušné hory |

| uranium mining | těžba uranu |

| inhabitants | obyvatelé |

| public transport | MHD, veřejná doprava |

| to be located | nacházet se |

| commuter | dojíždějící |

## Useful phrases

- Ostrov is a small town near Karlovy Vary, at the foot of the Ore Mountains.

- It is known for its chateau, the Palace Garden and its uranium-mining history.

- There isn't much to do for young people, but nature around is beautiful.

- If I could change one thing about my town, I would…

## Typical examiner questions

- Introduce your hometown.

- What would you show a foreign friend in your region?

- Would you like to stay in your hometown in the future?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$Introduce your hometown.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Introduce your hometown.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Location, size, history (uranium mining, chateau), what's there today, transport, industry (e.g. ZF), your favourite place.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$What would you show a foreign friend in your region?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What would you show a foreign friend in your region?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Karlovy Vary (colonnades, Becherovka, film festival), Ore Mountains (Klínovec), Loket; plan for one day.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$Would you like to stay in your hometown in the future?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Would you like to stay in your hometown in the future?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Pros/cons of small town vs big city, job and study opportunities, family ties.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$spa town$mf$, $mf$lázeňské město$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$spa town$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$chateau / castle$mf$, $mf$zámek / hrad$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$chateau / castle$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$sights / landmarks$mf$, $mf$pamětihodnosti$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$sights / landmarks$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$surroundings$mf$, $mf$okolí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$surroundings$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$Ore Mountains$mf$, $mf$Krušné hory$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Ore Mountains$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$uranium mining$mf$, $mf$těžba uranu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$uranium mining$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$inhabitants$mf$, $mf$obyvatelé$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$inhabitants$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$public transport$mf$, $mf$MHD, veřejná doprava$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$public transport$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$to be located$mf$, $mf$nacházet se$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be located$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1), $mf$commuter$mf$, $mf$dojíždějící$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: My Hometown – Ostrov and the Karlovy Vary Region$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$commuter$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: The Czech Republic$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: The Czech Republic$mf$, 'note', $mf$# The Czech Republic

Geography, history, famous people, traditions and what the country is known for.

## Key vocabulary

| English | Česky |

| --- | --- |

| landlocked country | vnitrozemský stát |

| to border on | sousedit s |

| capital city | hlavní město |

| parliamentary republic | parlamentní republika |

| Velvet Revolution | sametová revoluce |

| to declare independence | vyhlásit nezávislost |

| UNESCO heritage site | památka UNESCO |

| brewing | pivovarnictví |

| region | kraj |

| currency | měna |

## Useful phrases

- The Czech Republic is a landlocked country in the heart of Europe.

- It borders on Germany, Poland, Slovakia and Austria.

- It has been a member of the EU since 2004 and of NATO since 1999.

- Czechs are famous for beer, glass, ice hockey and… sarcasm.

## Typical examiner questions

- Tell me about the Czech Republic.

- What are the most important events in Czech history?

- What would you recommend to tourists?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: The Czech Republic$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# The Czech Republic

Geography, history, famous people, traditions and what the country is known for.

## Key vocabulary

| English | Česky |

| --- | --- |

| landlocked country | vnitrozemský stát |

| to border on | sousedit s |

| capital city | hlavní město |

| parliamentary republic | parlamentní republika |

| Velvet Revolution | sametová revoluce |

| to declare independence | vyhlásit nezávislost |

| UNESCO heritage site | památka UNESCO |

| brewing | pivovarnictví |

| region | kraj |

| currency | měna |

## Useful phrases

- The Czech Republic is a landlocked country in the heart of Europe.

- It borders on Germany, Poland, Slovakia and Austria.

- It has been a member of the EU since 2004 and of NATO since 1999.

- Czechs are famous for beer, glass, ice hockey and… sarcasm.

## Typical examiner questions

- Tell me about the Czech Republic.

- What are the most important events in Czech history?

- What would you recommend to tourists?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$Tell me about the Czech Republic.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Tell me about the Czech Republic.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Location, neighbours, regions, capital, mountains & rivers, population ~10.9 million, currency CZK, EU/NATO.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$What are the most important events in Czech history?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What are the most important events in Czech history?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$1918 Czechoslovakia, 1938–45 occupation, 1948 communism, 1968 invasion, 1989 Velvet Revolution, 1993 split, 2004 EU.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$What would you recommend to tourists?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What would you recommend to tourists?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Prague, Český Krumlov, Kutná Hora, spa towns, mountains, food & beer; tips on prices and transport.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$landlocked country$mf$, $mf$vnitrozemský stát$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$landlocked country$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$to border on$mf$, $mf$sousedit s$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to border on$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$capital city$mf$, $mf$hlavní město$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$capital city$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$parliamentary republic$mf$, $mf$parlamentní republika$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$parliamentary republic$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$Velvet Revolution$mf$, $mf$sametová revoluce$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Velvet Revolution$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$to declare independence$mf$, $mf$vyhlásit nezávislost$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to declare independence$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$UNESCO heritage site$mf$, $mf$památka UNESCO$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$UNESCO heritage site$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$brewing$mf$, $mf$pivovarnictví$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$brewing$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$region$mf$, $mf$kraj$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$region$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1), $mf$currency$mf$, $mf$měna$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The Czech Republic$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$currency$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: The United Kingdom$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: The United Kingdom$mf$, 'note', $mf$# The United Kingdom

Countries of the UK, political system, London, traditions and British culture.

## Key vocabulary

| English | Česky |

| --- | --- |

| constitutional monarchy | konstituční monarchie |

| House of Commons / Lords | Dolní / Horní sněmovna |

| Prime Minister | předseda vlády |

| the Crown | koruna, panovník |

| Commonwealth | Společenství národů |

| Channel Tunnel | tunel pod Lamanšským průlivem |

| double-decker | patrový autobus |

| Brexit | odchod UK z EU (2020) |

| island nation | ostrovní stát |

| landmark | orientační bod, dominanta |

## Useful phrases

- The UK consists of England, Scotland, Wales and Northern Ireland.

- Great Britain is only the island – Northern Ireland is not part of it.

- The head of state is the King, but the Prime Minister runs the government.

- British people are said to be polite and to love talking about the weather.

## Typical examiner questions

- Tell me about the United Kingdom.

- What would you like to see in London?

- What British traditions do you know?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: The United Kingdom$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# The United Kingdom

Countries of the UK, political system, London, traditions and British culture.

## Key vocabulary

| English | Česky |

| --- | --- |

| constitutional monarchy | konstituční monarchie |

| House of Commons / Lords | Dolní / Horní sněmovna |

| Prime Minister | předseda vlády |

| the Crown | koruna, panovník |

| Commonwealth | Společenství národů |

| Channel Tunnel | tunel pod Lamanšským průlivem |

| double-decker | patrový autobus |

| Brexit | odchod UK z EU (2020) |

| island nation | ostrovní stát |

| landmark | orientační bod, dominanta |

## Useful phrases

- The UK consists of England, Scotland, Wales and Northern Ireland.

- Great Britain is only the island – Northern Ireland is not part of it.

- The head of state is the King, but the Prime Minister runs the government.

- British people are said to be polite and to love talking about the weather.

## Typical examiner questions

- Tell me about the United Kingdom.

- What would you like to see in London?

- What British traditions do you know?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$Tell me about the United Kingdom.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Tell me about the United Kingdom.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Countries & capitals, geography, political system (monarch, parliament, PM), population ~68 million, Brexit.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$What would you like to see in London?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What would you like to see in London?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Big Ben & Houses of Parliament, Tower of London, Buckingham Palace, British Museum, London Eye, the Tube.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$What British traditions do you know?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What British traditions do you know?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Afternoon tea, Bonfire Night (5 Nov), Christmas crackers, pubs, football, royal events.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$constitutional monarchy$mf$, $mf$konstituční monarchie$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$constitutional monarchy$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$House of Commons / Lords$mf$, $mf$Dolní / Horní sněmovna$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$House of Commons / Lords$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$Prime Minister$mf$, $mf$předseda vlády$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Prime Minister$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$the Crown$mf$, $mf$koruna, panovník$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$the Crown$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$Commonwealth$mf$, $mf$Společenství národů$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Commonwealth$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$Channel Tunnel$mf$, $mf$tunel pod Lamanšským průlivem$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Channel Tunnel$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$double-decker$mf$, $mf$patrový autobus$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$double-decker$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$Brexit$mf$, $mf$odchod UK z EU (2020)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Brexit$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$island nation$mf$, $mf$ostrovní stát$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$island nation$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1), $mf$landmark$mf$, $mf$orientační bod, dominanta$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The United Kingdom$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$landmark$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: The USA$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: The USA$mf$, 'note', $mf$# The USA

Geography, history, political system, big cities and the American way of life.

## Key vocabulary

| English | Česky |

| --- | --- |

| federal republic | federativní republika |

| the 50 states | 50 států |

| Congress (Senate + House of Representatives) | Kongres (Senát + Sněmovna reprezentantů) |

| Declaration of Independence | Deklarace nezávislosti (1776) |

| melting pot | tavicí kotel (mísení kultur) |

| coast to coast | od pobřeží k pobřeží |

| national park | národní park |

| skyscraper | mrakodrap |

| immigrant | přistěhovalec |

| Thanksgiving | Den díkůvzdání |

## Useful phrases

- The USA is the third largest country by area and by population.

- The capital is Washington, D.C., but the biggest city is New York.

- The President is both head of state and head of government.

- America is often called a melting pot of nations.

## Typical examiner questions

- Tell me about the USA.

- What do you know about American history?

- Would you like to visit the USA? Why?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: The USA$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# The USA

Geography, history, political system, big cities and the American way of life.

## Key vocabulary

| English | Česky |

| --- | --- |

| federal republic | federativní republika |

| the 50 states | 50 států |

| Congress (Senate + House of Representatives) | Kongres (Senát + Sněmovna reprezentantů) |

| Declaration of Independence | Deklarace nezávislosti (1776) |

| melting pot | tavicí kotel (mísení kultur) |

| coast to coast | od pobřeží k pobřeží |

| national park | národní park |

| skyscraper | mrakodrap |

| immigrant | přistěhovalec |

| Thanksgiving | Den díkůvzdání |

## Useful phrases

- The USA is the third largest country by area and by population.

- The capital is Washington, D.C., but the biggest city is New York.

- The President is both head of state and head of government.

- America is often called a melting pot of nations.

## Typical examiner questions

- Tell me about the USA.

- What do you know about American history?

- Would you like to visit the USA? Why?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$Tell me about the USA.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Tell me about the USA.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Location, size, 50 states, capital, population ~335 million, political system, famous cities, national parks.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$What do you know about American history?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What do you know about American history?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Native Americans, 1492 Columbus, colonies, 1776 independence, Civil War (1861–65), immigration, 20th-century superpower.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$Would you like to visit the USA? Why?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Would you like to visit the USA? Why?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Places (NYC, Grand Canyon, California), road trip, culture vs. prices and distances, your own plans.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$federal republic$mf$, $mf$federativní republika$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$federal republic$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$the 50 states$mf$, $mf$50 států$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$the 50 states$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$Congress (Senate + House of Representatives)$mf$, $mf$Kongres (Senát + Sněmovna reprezentantů)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Congress (Senate + House of Representatives)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$Declaration of Independence$mf$, $mf$Deklarace nezávislosti (1776)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Declaration of Independence$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$melting pot$mf$, $mf$tavicí kotel (mísení kultur)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$melting pot$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$coast to coast$mf$, $mf$od pobřeží k pobřeží$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$coast to coast$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$national park$mf$, $mf$národní park$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$national park$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$skyscraper$mf$, $mf$mrakodrap$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$skyscraper$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$immigrant$mf$, $mf$přistěhovalec$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$immigrant$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1), $mf$Thanksgiving$mf$, $mf$Den díkůvzdání$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: The USA$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Thanksgiving$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Travelling and Holidays$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Travelling and Holidays$mf$, 'note', $mf$# Travelling and Holidays

Means of transport, types of holidays, your best trip, travelling abroad.

## Key vocabulary

| English | Česky |

| --- | --- |

| to go sightseeing | jít si prohlédnout pamětihodnosti |

| accommodation | ubytování |

| to book in advance | rezervovat předem |

| return ticket | zpáteční jízdenka |

| delay / to be delayed | zpoždění / mít zpoždění |

| luggage / baggage | zavazadla |

| boarding pass | palubní vstupenka |

| package holiday | zájezd s cestovkou |

| to go backpacking | cestovat s batohem |

| destination | cíl cesty |

## Useful phrases

- I prefer travelling by train because I can read and look out of the window.

- The best holiday I've ever had was…

- We stayed in a campsite / an Airbnb / a youth hostel.

- Travelling broadens your mind.

## Typical examiner questions

- How do you like to travel and why?

- Describe your best holiday.

- Is it better to travel with a travel agency or on your own?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Travelling and Holidays$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Travelling and Holidays

Means of transport, types of holidays, your best trip, travelling abroad.

## Key vocabulary

| English | Česky |

| --- | --- |

| to go sightseeing | jít si prohlédnout pamětihodnosti |

| accommodation | ubytování |

| to book in advance | rezervovat předem |

| return ticket | zpáteční jízdenka |

| delay / to be delayed | zpoždění / mít zpoždění |

| luggage / baggage | zavazadla |

| boarding pass | palubní vstupenka |

| package holiday | zájezd s cestovkou |

| to go backpacking | cestovat s batohem |

| destination | cíl cesty |

## Useful phrases

- I prefer travelling by train because I can read and look out of the window.

- The best holiday I've ever had was…

- We stayed in a campsite / an Airbnb / a youth hostel.

- Travelling broadens your mind.

## Typical examiner questions

- How do you like to travel and why?

- Describe your best holiday.

- Is it better to travel with a travel agency or on your own?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$How do you like to travel and why?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How do you like to travel and why?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Compare car, train, plane, bus, bike – speed, price, comfort, ecology; your preference.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$Describe your best holiday.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Describe your best holiday.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Where, when, who with, accommodation, what you did, what went wrong, why it was the best (past simple!).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$Is it better to travel with a travel agency or on your own?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Is it better to travel with a travel agency or on your own?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Package holiday (comfort, safety) vs independent (freedom, cheaper, adventure).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$to go sightseeing$mf$, $mf$jít si prohlédnout pamětihodnosti$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to go sightseeing$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$accommodation$mf$, $mf$ubytování$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$accommodation$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$to book in advance$mf$, $mf$rezervovat předem$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to book in advance$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$return ticket$mf$, $mf$zpáteční jízdenka$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$return ticket$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$delay / to be delayed$mf$, $mf$zpoždění / mít zpoždění$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$delay / to be delayed$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$luggage / baggage$mf$, $mf$zavazadla$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$luggage / baggage$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$boarding pass$mf$, $mf$palubní vstupenka$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$boarding pass$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$package holiday$mf$, $mf$zájezd s cestovkou$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$package holiday$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$to go backpacking$mf$, $mf$cestovat s batohem$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to go backpacking$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1), $mf$destination$mf$, $mf$cíl cesty$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Travelling and Holidays$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$destination$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Sports and Health$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Sports and Health$mf$, 'note', $mf$# Sports and Health

Sports you do or watch, healthy lifestyle, illnesses and visiting a doctor.

## Key vocabulary

| English | Česky |

| --- | --- |

| to keep fit | udržovat se v kondici |

| team / individual sport | týmový / individuální sport |

| to work out | cvičit (v posilovně) |

| injury / to get injured | zranění / zranit se |

| balanced diet | vyvážená strava |

| sedentary lifestyle | sedavý způsob života |

| to catch a cold | nastydnout |

| prescription | recept (od lékaře) |

| symptoms | příznaky |

| to be addicted to | být závislý na |

## Useful phrases

- I go to the gym twice a week and I play floorball for fun.

- Sport helps me relax after school.

- A healthy lifestyle means enough sleep, a balanced diet and regular exercise.

- Last time I was ill, I had a sore throat and a temperature.

## Typical examiner questions

- What sports do you do or like watching?

- What does a healthy lifestyle mean to you?

- Describe your last visit to the doctor.

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Sports and Health$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Sports and Health

Sports you do or watch, healthy lifestyle, illnesses and visiting a doctor.

## Key vocabulary

| English | Česky |

| --- | --- |

| to keep fit | udržovat se v kondici |

| team / individual sport | týmový / individuální sport |

| to work out | cvičit (v posilovně) |

| injury / to get injured | zranění / zranit se |

| balanced diet | vyvážená strava |

| sedentary lifestyle | sedavý způsob života |

| to catch a cold | nastydnout |

| prescription | recept (od lékaře) |

| symptoms | příznaky |

| to be addicted to | být závislý na |

## Useful phrases

- I go to the gym twice a week and I play floorball for fun.

- Sport helps me relax after school.

- A healthy lifestyle means enough sleep, a balanced diet and regular exercise.

- Last time I was ill, I had a sore throat and a temperature.

## Typical examiner questions

- What sports do you do or like watching?

- What does a healthy lifestyle mean to you?

- Describe your last visit to the doctor.

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$What sports do you do or like watching?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What sports do you do or like watching?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Your sport, how often, why; favourite team; big events (Olympics, ice hockey World Championship).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$What does a healthy lifestyle mean to you?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What does a healthy lifestyle mean to you?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Diet, sleep, exercise, stress, screen time, addictions; what you do well and what you could improve.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$Describe your last visit to the doctor.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Describe your last visit to the doctor.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Symptoms, waiting room, examination, diagnosis, prescription, how long it took to recover.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$to keep fit$mf$, $mf$udržovat se v kondici$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to keep fit$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$team / individual sport$mf$, $mf$týmový / individuální sport$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$team / individual sport$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$to work out$mf$, $mf$cvičit (v posilovně)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to work out$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$injury / to get injured$mf$, $mf$zranění / zranit se$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$injury / to get injured$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$balanced diet$mf$, $mf$vyvážená strava$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$balanced diet$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$sedentary lifestyle$mf$, $mf$sedavý způsob života$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$sedentary lifestyle$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$to catch a cold$mf$, $mf$nastydnout$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to catch a cold$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$prescription$mf$, $mf$recept (od lékaře)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$prescription$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$symptoms$mf$, $mf$příznaky$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$symptoms$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1), $mf$to be addicted to$mf$, $mf$být závislý na$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Sports and Health$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be addicted to$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Food and Eating Habits$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Food and Eating Habits$mf$, 'note', $mf$# Food and Eating Habits

Czech and British cuisine, eating habits, eating out and cooking.

## Key vocabulary

| English | Česky |

| --- | --- |

| dish / course | jídlo (pokrm) / chod |

| main course / dessert | hlavní chod / dezert |

| to be vegetarian / vegan | být vegetarián / vegan |

| takeaway | jídlo s sebou |

| processed food | průmyslově zpracované jídlo |

| dumplings | knedlíky |

| to overeat | přejíst se |

| ingredients | suroviny, přísady |

| to fry / boil / bake | smažit / vařit / péct |

| tasty / bland / spicy | chutný / mdlý / pálivý |

## Useful phrases

- A typical Czech dish is roast pork with dumplings and sauerkraut.

- A full English breakfast consists of eggs, bacon, sausages, beans and toast.

- I try to avoid fast food, but sometimes I can't resist.

- My signature dish is…

## Typical examiner questions

- What are your eating habits?

- Compare Czech and British cuisine.

- How would you describe a recipe for your favourite dish?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Food and Eating Habits$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Food and Eating Habits

Czech and British cuisine, eating habits, eating out and cooking.

## Key vocabulary

| English | Česky |

| --- | --- |

| dish / course | jídlo (pokrm) / chod |

| main course / dessert | hlavní chod / dezert |

| to be vegetarian / vegan | být vegetarián / vegan |

| takeaway | jídlo s sebou |

| processed food | průmyslově zpracované jídlo |

| dumplings | knedlíky |

| to overeat | přejíst se |

| ingredients | suroviny, přísady |

| to fry / boil / bake | smažit / vařit / péct |

| tasty / bland / spicy | chutný / mdlý / pálivý |

## Useful phrases

- A typical Czech dish is roast pork with dumplings and sauerkraut.

- A full English breakfast consists of eggs, bacon, sausages, beans and toast.

- I try to avoid fast food, but sometimes I can't resist.

- My signature dish is…

## Typical examiner questions

- What are your eating habits?

- Compare Czech and British cuisine.

- How would you describe a recipe for your favourite dish?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$What are your eating habits?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What are your eating habits?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Meals during the day, school canteen, snacks, favourite food, healthy vs unhealthy, cooking at home.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$Compare Czech and British cuisine.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Compare Czech and British cuisine.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Typical dishes (svíčková, goulash vs fish and chips, Sunday roast), breakfast, tea time, what you'd like to try.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$How would you describe a recipe for your favourite dish?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How would you describe a recipe for your favourite dish?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Ingredients, steps with sequencing words (first, then, after that, finally), serving.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$dish / course$mf$, $mf$jídlo (pokrm) / chod$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$dish / course$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$main course / dessert$mf$, $mf$hlavní chod / dezert$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$main course / dessert$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$to be vegetarian / vegan$mf$, $mf$být vegetarián / vegan$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be vegetarian / vegan$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$takeaway$mf$, $mf$jídlo s sebou$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$takeaway$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$processed food$mf$, $mf$průmyslově zpracované jídlo$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$processed food$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$dumplings$mf$, $mf$knedlíky$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$dumplings$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$to overeat$mf$, $mf$přejíst se$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to overeat$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$ingredients$mf$, $mf$suroviny, přísady$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$ingredients$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$to fry / boil / bake$mf$, $mf$smažit / vařit / péct$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to fry / boil / bake$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1), $mf$tasty / bland / spicy$mf$, $mf$chutný / mdlý / pálivý$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Food and Eating Habits$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$tasty / bland / spicy$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Shopping and Money$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Shopping and Money$mf$, 'note', $mf$# Shopping and Money

Types of shops, online shopping, consumerism, pocket money and saving.

## Key vocabulary

| English | Česky |

| --- | --- |

| shopping centre / mall | obchodní centrum |

| to be on sale | být ve slevě |

| receipt | účtenka |

| to refund / get a refund | vrátit peníze / dostat peníze zpět |

| to try on | vyzkoušet si (oblečení) |

| bargain | výhodná koupě |

| impulse buying | nákupy pod vlivem okamžiku |

| to save up for | šetřit na |

| to afford | dovolit si (finančně) |

| second-hand | z druhé ruky |

## Useful phrases

- I mostly shop online because it's convenient and I can compare prices.

- I'm saving up for university / a driving licence.

- I think people buy too many things they don't need.

- Can I pay by card? / Could I get a refund, please?

## Typical examiner questions

- Do you prefer shopping online or in shops?

- How do you manage your money?

- Is consumerism a problem today?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Shopping and Money$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Shopping and Money

Types of shops, online shopping, consumerism, pocket money and saving.

## Key vocabulary

| English | Česky |

| --- | --- |

| shopping centre / mall | obchodní centrum |

| to be on sale | být ve slevě |

| receipt | účtenka |

| to refund / get a refund | vrátit peníze / dostat peníze zpět |

| to try on | vyzkoušet si (oblečení) |

| bargain | výhodná koupě |

| impulse buying | nákupy pod vlivem okamžiku |

| to save up for | šetřit na |

| to afford | dovolit si (finančně) |

| second-hand | z druhé ruky |

## Useful phrases

- I mostly shop online because it's convenient and I can compare prices.

- I'm saving up for university / a driving licence.

- I think people buy too many things they don't need.

- Can I pay by card? / Could I get a refund, please?

## Typical examiner questions

- Do you prefer shopping online or in shops?

- How do you manage your money?

- Is consumerism a problem today?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$Do you prefer shopping online or in shops?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Do you prefer shopping online or in shops?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Convenience, prices, returns, trying on, delivery, supporting local shops; examples.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$How do you manage your money?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How do you manage your money?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Part-time job, pocket money, saving goals, budgeting, bank app; financial literacy.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$Is consumerism a problem today?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Is consumerism a problem today?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Fast fashion, advertising, waste; second-hand, repairing, sharing as alternatives.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$shopping centre / mall$mf$, $mf$obchodní centrum$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$shopping centre / mall$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$to be on sale$mf$, $mf$být ve slevě$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be on sale$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$receipt$mf$, $mf$účtenka$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$receipt$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$to refund / get a refund$mf$, $mf$vrátit peníze / dostat peníze zpět$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to refund / get a refund$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$to try on$mf$, $mf$vyzkoušet si (oblečení)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to try on$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$bargain$mf$, $mf$výhodná koupě$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$bargain$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$impulse buying$mf$, $mf$nákupy pod vlivem okamžiku$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$impulse buying$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$to save up for$mf$, $mf$šetřit na$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to save up for$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$to afford$mf$, $mf$dovolit si (finančně)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to afford$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1), $mf$second-hand$mf$, $mf$z druhé ruky$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Shopping and Money$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$second-hand$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Education and School$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Education and School$mf$, 'note', $mf$# Education and School

Your school, the Czech and British education systems, plans after the maturita.

## Key vocabulary

| English | Česky |

| --- | --- |

| secondary technical school | střední průmyslová škola |

| compulsory subject | povinný předmět |

| school-leaving exam | maturitní zkouška |

| to pass / fail an exam | složit / neudělat zkoušku |

| to take an exam | dělat (skládat) zkoušku |

| timetable | rozvrh |

| tuition fees | školné |

| degree | titul (vysokoškolský) |

| to apply to university | hlásit se na VŠ |

| work placement / internship | odborná praxe / stáž |

## Useful phrases

- I study Information Technology at the Secondary Technical School in Ostrov.

- My favourite subject is… because…

- After the maturita I'd like to study at university.

- In Britain, students take GCSEs at 16 and A-levels at 18.

## Typical examiner questions

- Tell me about your school.

- Compare the Czech and British school systems.

- What are your plans after the maturita?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Education and School$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Education and School

Your school, the Czech and British education systems, plans after the maturita.

## Key vocabulary

| English | Česky |

| --- | --- |

| secondary technical school | střední průmyslová škola |

| compulsory subject | povinný předmět |

| school-leaving exam | maturitní zkouška |

| to pass / fail an exam | složit / neudělat zkoušku |

| to take an exam | dělat (skládat) zkoušku |

| timetable | rozvrh |

| tuition fees | školné |

| degree | titul (vysokoškolský) |

| to apply to university | hlásit se na VŠ |

| work placement / internship | odborná praxe / stáž |

## Useful phrases

- I study Information Technology at the Secondary Technical School in Ostrov.

- My favourite subject is… because…

- After the maturita I'd like to study at university.

- In Britain, students take GCSEs at 16 and A-levels at 18.

## Typical examiner questions

- Tell me about your school.

- Compare the Czech and British school systems.

- What are your plans after the maturita?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$Tell me about your school.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Tell me about your school.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Field (IT), subjects (programming, networks, electronics), teachers, practical training, what you like/dislike.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$Compare the Czech and British school systems.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Compare the Czech and British school systems.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Ages, compulsory education, maturita vs GCSE/A-levels, school uniforms, private vs state schools.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$What are your plans after the maturita?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What are your plans after the maturita?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$University (which field, why), work, saving money, gap year; long-term goals.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$secondary technical school$mf$, $mf$střední průmyslová škola$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$secondary technical school$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$compulsory subject$mf$, $mf$povinný předmět$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$compulsory subject$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$school-leaving exam$mf$, $mf$maturitní zkouška$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$school-leaving exam$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$to pass / fail an exam$mf$, $mf$složit / neudělat zkoušku$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to pass / fail an exam$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$to take an exam$mf$, $mf$dělat (skládat) zkoušku$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to take an exam$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$timetable$mf$, $mf$rozvrh$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$timetable$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$tuition fees$mf$, $mf$školné$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$tuition fees$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$degree$mf$, $mf$titul (vysokoškolský)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$degree$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$to apply to university$mf$, $mf$hlásit se na VŠ$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to apply to university$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1), $mf$work placement / internship$mf$, $mf$odborná praxe / stáž$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Education and School$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$work placement / internship$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Jobs and Work$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Jobs and Work$mf$, 'note', $mf$# Jobs and Work

Jobs, applying for a job, your dream job, part-time work and the future of work.

## Key vocabulary

| English | Česky |

| --- | --- |

| full-time / part-time job | práce na plný / částečný úvazek |

| to apply for a job | ucházet se o práci |

| CV (résumé) | životopis |

| job interview | pracovní pohovor |

| salary / wage | plat (měsíční) / mzda (hodinová) |

| to be hired / fired | být přijat / vyhozen |

| employer / employee | zaměstnavatel / zaměstnanec |

| working hours | pracovní doba |

| remote work / work from home | práce na dálku / z domova |

| skills / soft skills | dovednosti / měkké dovednosti |

## Useful phrases

- I work part-time in a company that makes car parts – I build apps that automate HR processes.

- My dream job would be… because…

- Money is important, but job satisfaction matters more.

- AI will change many jobs, but it will also create new ones.

## Typical examiner questions

- What is your dream job?

- Do you have any work experience?

- How will technology change jobs in the future?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Jobs and Work$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Jobs and Work

Jobs, applying for a job, your dream job, part-time work and the future of work.

## Key vocabulary

| English | Česky |

| --- | --- |

| full-time / part-time job | práce na plný / částečný úvazek |

| to apply for a job | ucházet se o práci |

| CV (résumé) | životopis |

| job interview | pracovní pohovor |

| salary / wage | plat (měsíční) / mzda (hodinová) |

| to be hired / fired | být přijat / vyhozen |

| employer / employee | zaměstnavatel / zaměstnanec |

| working hours | pracovní doba |

| remote work / work from home | práce na dálku / z domova |

| skills / soft skills | dovednosti / měkké dovednosti |

## Useful phrases

- I work part-time in a company that makes car parts – I build apps that automate HR processes.

- My dream job would be… because…

- Money is important, but job satisfaction matters more.

- AI will change many jobs, but it will also create new ones.

## Typical examiner questions

- What is your dream job?

- Do you have any work experience?

- How will technology change jobs in the future?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$What is your dream job?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What is your dream job?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Job, duties, skills needed, education, pros/cons, why it suits you.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$Do you have any work experience?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Do you have any work experience?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Part-time job / brigáda, what you do, what you learned, how it helps you at school.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$How will technology change jobs in the future?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How will technology change jobs in the future?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Automation, AI, remote work, new IT jobs, lifelong learning; your opinion.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$full-time / part-time job$mf$, $mf$práce na plný / částečný úvazek$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$full-time / part-time job$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$to apply for a job$mf$, $mf$ucházet se o práci$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to apply for a job$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$CV (résumé)$mf$, $mf$životopis$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$CV (résumé)$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$job interview$mf$, $mf$pracovní pohovor$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$job interview$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$salary / wage$mf$, $mf$plat (měsíční) / mzda (hodinová)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$salary / wage$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$to be hired / fired$mf$, $mf$být přijat / vyhozen$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be hired / fired$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$employer / employee$mf$, $mf$zaměstnavatel / zaměstnanec$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$employer / employee$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$working hours$mf$, $mf$pracovní doba$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$working hours$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$remote work / work from home$mf$, $mf$práce na dálku / z domova$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$remote work / work from home$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1), $mf$skills / soft skills$mf$, $mf$dovednosti / měkké dovednosti$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Jobs and Work$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$skills / soft skills$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Environment$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Environment$mf$, 'note', $mf$# Environment

Environmental problems, climate change and what individuals and governments can do.

## Key vocabulary

| English | Česky |

| --- | --- |

| climate change / global warming | změna klimatu / globální oteplování |

| greenhouse gases | skleníkové plyny |

| fossil fuels | fosilní paliva |

| renewable energy | obnovitelná energie |

| to recycle / waste sorting | recyklovat / třídění odpadu |

| pollution | znečištění |

| drought / flood | sucho / povodeň |

| deforestation | odlesňování |

| carbon footprint | uhlíková stopa |

| endangered species | ohrožené druhy |

## Useful phrases

- One of the biggest problems today is climate change.

- I try to reduce my carbon footprint by…

- Governments should invest more in renewable energy.

- Every little helps – but big companies have the biggest impact.

## Typical examiner questions

- What are the main environmental problems today?

- What do you personally do to protect the environment?

- Should governments ban cars from city centres?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Environment$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Environment

Environmental problems, climate change and what individuals and governments can do.

## Key vocabulary

| English | Česky |

| --- | --- |

| climate change / global warming | změna klimatu / globální oteplování |

| greenhouse gases | skleníkové plyny |

| fossil fuels | fosilní paliva |

| renewable energy | obnovitelná energie |

| to recycle / waste sorting | recyklovat / třídění odpadu |

| pollution | znečištění |

| drought / flood | sucho / povodeň |

| deforestation | odlesňování |

| carbon footprint | uhlíková stopa |

| endangered species | ohrožené druhy |

## Useful phrases

- One of the biggest problems today is climate change.

- I try to reduce my carbon footprint by…

- Governments should invest more in renewable energy.

- Every little helps – but big companies have the biggest impact.

## Typical examiner questions

- What are the main environmental problems today?

- What do you personally do to protect the environment?

- Should governments ban cars from city centres?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$What are the main environmental problems today?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What are the main environmental problems today?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Climate change, air/water/plastic pollution, deforestation, drought in Czechia, bark beetle; causes and effects.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$What do you personally do to protect the environment?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What do you personally do to protect the environment?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Waste sorting, public transport, less meat, saving energy, buying less; honest about what you don't do.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$Should governments ban cars from city centres?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Should governments ban cars from city centres?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Pros (air, noise, safety) vs cons (business, disabled people, commuting); compromise solutions.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$climate change / global warming$mf$, $mf$změna klimatu / globální oteplování$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$climate change / global warming$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$greenhouse gases$mf$, $mf$skleníkové plyny$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$greenhouse gases$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$fossil fuels$mf$, $mf$fosilní paliva$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$fossil fuels$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$renewable energy$mf$, $mf$obnovitelná energie$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$renewable energy$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$to recycle / waste sorting$mf$, $mf$recyklovat / třídění odpadu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to recycle / waste sorting$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$pollution$mf$, $mf$znečištění$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$pollution$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$drought / flood$mf$, $mf$sucho / povodeň$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$drought / flood$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$deforestation$mf$, $mf$odlesňování$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$deforestation$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$carbon footprint$mf$, $mf$uhlíková stopa$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$carbon footprint$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1), $mf$endangered species$mf$, $mf$ohrožené druhy$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Environment$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$endangered species$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Science and Technology$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Science and Technology$mf$, 'note', $mf$# Science and Technology

Technology in everyday life, the internet, social media, artificial intelligence.

## Key vocabulary

| English | Česky |

| --- | --- |

| device / gadget | zařízení / technická vychytávka |

| to download / upload | stáhnout / nahrát |

| artificial intelligence | umělá inteligence |

| social media | sociální sítě |

| privacy / data protection | soukromí / ochrana dat |

| cyberbullying | kyberšikana |

| to be addicted to one's phone | být závislý na mobilu |

| invention / to invent | vynález / vynalézt |

| automation | automatizace |

| fake news | dezinformace |

## Useful phrases

- I couldn't imagine my life without my phone and laptop.

- Technology makes our lives easier, but it can also isolate us.

- I use AI tools for school, but I always check the results.

- In my opinion, the most important invention is… because…

## Typical examiner questions

- How does technology influence your everyday life?

- What are the pros and cons of social media?

- Will artificial intelligence help or harm people?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Science and Technology$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Science and Technology

Technology in everyday life, the internet, social media, artificial intelligence.

## Key vocabulary

| English | Česky |

| --- | --- |

| device / gadget | zařízení / technická vychytávka |

| to download / upload | stáhnout / nahrát |

| artificial intelligence | umělá inteligence |

| social media | sociální sítě |

| privacy / data protection | soukromí / ochrana dat |

| cyberbullying | kyberšikana |

| to be addicted to one's phone | být závislý na mobilu |

| invention / to invent | vynález / vynalézt |

| automation | automatizace |

| fake news | dezinformace |

## Useful phrases

- I couldn't imagine my life without my phone and laptop.

- Technology makes our lives easier, but it can also isolate us.

- I use AI tools for school, but I always check the results.

- In my opinion, the most important invention is… because…

## Typical examiner questions

- How does technology influence your everyday life?

- What are the pros and cons of social media?

- Will artificial intelligence help or harm people?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$How does technology influence your everyday life?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How does technology influence your everyday life?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Phone, laptop, apps you use, school, work (Power Platform, automation), communication.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$What are the pros and cons of social media?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What are the pros and cons of social media?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Staying in touch, information, creativity vs addiction, fake news, cyberbullying, privacy.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$Will artificial intelligence help or harm people?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Will artificial intelligence help or harm people?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Examples (chatbots, medicine, self-driving cars), risks (jobs, misinformation), your balanced view.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$device / gadget$mf$, $mf$zařízení / technická vychytávka$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$device / gadget$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$to download / upload$mf$, $mf$stáhnout / nahrát$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to download / upload$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$artificial intelligence$mf$, $mf$umělá inteligence$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$artificial intelligence$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$social media$mf$, $mf$sociální sítě$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$social media$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$privacy / data protection$mf$, $mf$soukromí / ochrana dat$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$privacy / data protection$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$cyberbullying$mf$, $mf$kyberšikana$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$cyberbullying$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$to be addicted to one's phone$mf$, $mf$být závislý na mobilu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be addicted to one's phone$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$invention / to invent$mf$, $mf$vynález / vynalézt$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$invention / to invent$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$automation$mf$, $mf$automatizace$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$automation$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1), $mf$fake news$mf$, $mf$dezinformace$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Science and Technology$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$fake news$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Free Time and Hobbies$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Free Time and Hobbies$mf$, 'note', $mf$# Free Time and Hobbies

How you spend your free time, hobbies, culture (films, music, books).

## Key vocabulary

| English | Česky |

| --- | --- |

| leisure time | volný čas |

| to be keen on / fond of | mít rád, být nadšený do |

| to hang out with friends | trávit čas s kamarády |

| to take up a hobby | začít s koníčkem |

| to binge-watch | sledovat seriál „na jeden zátah“ |

| genre | žánr |

| thriller / sci-fi / documentary | thriller / sci-fi / dokument |

| gig / concert | koncert |

| exhibition | výstava |

| to unwind | odreagovat se |

## Useful phrases

- In my free time I enjoy…

- I've been interested in cars since I was a kid.

- The last film I saw was… and I'd recommend it because…

- I don't have much free time because of school and work.

## Typical examiner questions

- What do you do in your free time?

- Describe a film or book you liked.

- Do young people spend their free time differently than their parents did?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Free Time and Hobbies$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Free Time and Hobbies

How you spend your free time, hobbies, culture (films, music, books).

## Key vocabulary

| English | Česky |

| --- | --- |

| leisure time | volný čas |

| to be keen on / fond of | mít rád, být nadšený do |

| to hang out with friends | trávit čas s kamarády |

| to take up a hobby | začít s koníčkem |

| to binge-watch | sledovat seriál „na jeden zátah“ |

| genre | žánr |

| thriller / sci-fi / documentary | thriller / sci-fi / dokument |

| gig / concert | koncert |

| exhibition | výstava |

| to unwind | odreagovat se |

## Useful phrases

- In my free time I enjoy…

- I've been interested in cars since I was a kid.

- The last film I saw was… and I'd recommend it because…

- I don't have much free time because of school and work.

## Typical examiner questions

- What do you do in your free time?

- Describe a film or book you liked.

- Do young people spend their free time differently than their parents did?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$What do you do in your free time?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What do you do in your free time?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Hobbies (e.g. cars, programming, sport), how long, why you like it, with whom (present perfect continuous).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$Describe a film or book you liked.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Describe a film or book you liked.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Title, genre, plot briefly, characters, why you liked it, recommendation.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$Do young people spend their free time differently than their parents did?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Do young people spend their free time differently than their parents did?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Technology, online vs outdoor, more options, less free time; your opinion.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$leisure time$mf$, $mf$volný čas$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$leisure time$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$to be keen on / fond of$mf$, $mf$mít rád, být nadšený do$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be keen on / fond of$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$to hang out with friends$mf$, $mf$trávit čas s kamarády$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to hang out with friends$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$to take up a hobby$mf$, $mf$začít s koníčkem$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to take up a hobby$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$to binge-watch$mf$, $mf$sledovat seriál „na jeden zátah“$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to binge-watch$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$genre$mf$, $mf$žánr$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$genre$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$thriller / sci-fi / documentary$mf$, $mf$thriller / sci-fi / dokument$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$thriller / sci-fi / documentary$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$gig / concert$mf$, $mf$koncert$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$gig / concert$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$exhibition$mf$, $mf$výstava$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$exhibition$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1), $mf$to unwind$mf$, $mf$odreagovat se$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Free Time and Hobbies$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to unwind$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Friendship and People$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Friendship and People$mf$, 'note', $mf$# Friendship and People

Describing people (appearance, character), friendship, what makes a good friend.

## Key vocabulary

| English | Česky |

| --- | --- |

| reliable / trustworthy | spolehlivý / důvěryhodný |

| easy-going | pohodový |

| sense of humour | smysl pro humor |

| selfish / generous | sobecký / štědrý |

| shy / outgoing | stydlivý / společenský |

| to rely on sb | spolehnout se na někoho |

| to fall out with sb | pohádat se s někým |

| acquaintance | známý |

| peer pressure | tlak vrstevníků |

| to have a lot in common | mít hodně společného |

## Useful phrases

- My best friend is tall with short dark hair and he's always smiling.

- A true friend is someone you can rely on.

- We've known each other since primary school.

- Online friendships can be real, but meeting in person is different.

## Typical examiner questions

- Describe your best friend.

- What makes a good friend?

- Can social media replace real friendships?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Friendship and People$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Friendship and People

Describing people (appearance, character), friendship, what makes a good friend.

## Key vocabulary

| English | Česky |

| --- | --- |

| reliable / trustworthy | spolehlivý / důvěryhodný |

| easy-going | pohodový |

| sense of humour | smysl pro humor |

| selfish / generous | sobecký / štědrý |

| shy / outgoing | stydlivý / společenský |

| to rely on sb | spolehnout se na někoho |

| to fall out with sb | pohádat se s někým |

| acquaintance | známý |

| peer pressure | tlak vrstevníků |

| to have a lot in common | mít hodně společného |

## Useful phrases

- My best friend is tall with short dark hair and he's always smiling.

- A true friend is someone you can rely on.

- We've known each other since primary school.

- Online friendships can be real, but meeting in person is different.

## Typical examiner questions

- Describe your best friend.

- What makes a good friend?

- Can social media replace real friendships?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$Describe your best friend.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Describe your best friend.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Appearance, character, how you met, what you do together, why you get on.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$What makes a good friend?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What makes a good friend?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Qualities (loyalty, honesty, humour), example situation, what you can't stand.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$Can social media replace real friendships?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Can social media replace real friendships?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Pros (distance, shared interests) vs cons (superficial, comparison); your experience.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$reliable / trustworthy$mf$, $mf$spolehlivý / důvěryhodný$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$reliable / trustworthy$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$easy-going$mf$, $mf$pohodový$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$easy-going$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$sense of humour$mf$, $mf$smysl pro humor$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$sense of humour$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$selfish / generous$mf$, $mf$sobecký / štědrý$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$selfish / generous$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$shy / outgoing$mf$, $mf$stydlivý / společenský$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$shy / outgoing$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$to rely on sb$mf$, $mf$spolehnout se na někoho$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to rely on sb$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$to fall out with sb$mf$, $mf$pohádat se s někým$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to fall out with sb$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$acquaintance$mf$, $mf$známý$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$acquaintance$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$peer pressure$mf$, $mf$tlak vrstevníků$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$peer pressure$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1), $mf$to have a lot in common$mf$, $mf$mít hodně společného$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Friendship and People$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to have a lot in common$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Holidays, Traditions and Customs$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Holidays, Traditions and Customs$mf$, 'note', $mf$# Holidays, Traditions and Customs

Czech and British/American holidays and traditions.

## Key vocabulary

| English | Česky |

| --- | --- |

| public holiday / bank holiday | státní svátek |

| Christmas Eve | Štědrý den |

| Easter | Velikonoce |

| to decorate | zdobit |

| carp | kapr |

| to exchange gifts | vyměnit si dárky |

| custom / tradition | zvyk / tradice |

| New Year's resolution | novoroční předsevzetí |

| fireworks | ohňostroj |

| name day | svátek (jmeniny) |

## Useful phrases

- In the Czech Republic, we celebrate Christmas on 24 December, in the evening.

- Children believe that Baby Jesus brings the presents.

- In Britain, presents are opened on Christmas morning.

- My favourite holiday is… because…

## Typical examiner questions

- How do you celebrate Christmas in your family?

- Compare Czech and British/American holidays.

- Are traditions still important today?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Holidays, Traditions and Customs$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Holidays, Traditions and Customs

Czech and British/American holidays and traditions.

## Key vocabulary

| English | Česky |

| --- | --- |

| public holiday / bank holiday | státní svátek |

| Christmas Eve | Štědrý den |

| Easter | Velikonoce |

| to decorate | zdobit |

| carp | kapr |

| to exchange gifts | vyměnit si dárky |

| custom / tradition | zvyk / tradice |

| New Year's resolution | novoroční předsevzetí |

| fireworks | ohňostroj |

| name day | svátek (jmeniny) |

## Useful phrases

- In the Czech Republic, we celebrate Christmas on 24 December, in the evening.

- Children believe that Baby Jesus brings the presents.

- In Britain, presents are opened on Christmas morning.

- My favourite holiday is… because…

## Typical examiner questions

- How do you celebrate Christmas in your family?

- Compare Czech and British/American holidays.

- Are traditions still important today?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$How do you celebrate Christmas in your family?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How do you celebrate Christmas in your family?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Preparations, Christmas Eve dinner (carp, potato salad), traditions (cutting an apple, floating candles), presents.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$Compare Czech and British/American holidays.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Compare Czech and British/American holidays.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Christmas (24 vs 25 Dec), Easter (pomlázka vs egg hunt), Halloween, Thanksgiving, Bonfire Night.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$Are traditions still important today?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Are traditions still important today?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Commercialisation, family time, keeping identity; which traditions you'll keep.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$public holiday / bank holiday$mf$, $mf$státní svátek$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$public holiday / bank holiday$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$Christmas Eve$mf$, $mf$Štědrý den$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Christmas Eve$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$Easter$mf$, $mf$Velikonoce$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Easter$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$to decorate$mf$, $mf$zdobit$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to decorate$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$carp$mf$, $mf$kapr$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$carp$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$to exchange gifts$mf$, $mf$vyměnit si dárky$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to exchange gifts$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$custom / tradition$mf$, $mf$zvyk / tradice$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$custom / tradition$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$New Year's resolution$mf$, $mf$novoroční předsevzetí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$New Year's resolution$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$fireworks$mf$, $mf$ohňostroj$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$fireworks$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1), $mf$name day$mf$, $mf$svátek (jmeniny)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Holidays, Traditions and Customs$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$name day$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Media and Culture$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Media and Culture$mf$, 'note', $mf$# Media and Culture

Newspapers, TV, the internet as a source of news; culture and art.

## Key vocabulary

| English | Česky |

| --- | --- |

| mass media | masmédia |

| broadsheet / tabloid | seriózní deník / bulvár |

| headline | titulek |

| reliable source | spolehlivý zdroj |

| to subscribe | předplatit si |

| streaming service | streamovací služba |

| advertisement / ad | reklama |

| censorship | cenzura |

| influencer | influencer |

| to fact-check | ověřit fakta |

## Useful phrases

- I mostly get my news from the internet, but I try to check more sources.

- Tabloids focus on scandals and celebrities.

- Streaming services have replaced traditional TV for many young people.

- Free media are essential for democracy.

## Typical examiner questions

- Where do you get information from?

- What is the role of media in society?

- How important is culture in your life?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Media and Culture$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Media and Culture

Newspapers, TV, the internet as a source of news; culture and art.

## Key vocabulary

| English | Česky |

| --- | --- |

| mass media | masmédia |

| broadsheet / tabloid | seriózní deník / bulvár |

| headline | titulek |

| reliable source | spolehlivý zdroj |

| to subscribe | předplatit si |

| streaming service | streamovací služba |

| advertisement / ad | reklama |

| censorship | cenzura |

| influencer | influencer |

| to fact-check | ověřit fakta |

## Useful phrases

- I mostly get my news from the internet, but I try to check more sources.

- Tabloids focus on scandals and celebrities.

- Streaming services have replaced traditional TV for many young people.

- Free media are essential for democracy.

## Typical examiner questions

- Where do you get information from?

- What is the role of media in society?

- How important is culture in your life?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$Where do you get information from?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Where do you get information from?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$News websites, social media, TV, podcasts; how you check reliability.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$What is the role of media in society?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What is the role of media in society?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Inform, educate, entertain, watchdog of power; risks (manipulation, fake news).$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$How important is culture in your life?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How important is culture in your life?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Cinema, concerts, theatre, museums, books; what you visited recently.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$mass media$mf$, $mf$masmédia$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$mass media$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$broadsheet / tabloid$mf$, $mf$seriózní deník / bulvár$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$broadsheet / tabloid$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$headline$mf$, $mf$titulek$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$headline$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$reliable source$mf$, $mf$spolehlivý zdroj$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$reliable source$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$to subscribe$mf$, $mf$předplatit si$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to subscribe$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$streaming service$mf$, $mf$streamovací služba$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$streaming service$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$advertisement / ad$mf$, $mf$reklama$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$advertisement / ad$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$censorship$mf$, $mf$cenzura$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$censorship$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$influencer$mf$, $mf$influencer$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$influencer$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1), $mf$to fact-check$mf$, $mf$ověřit fakta$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Media and Culture$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to fact-check$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Seasons and Weather$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Seasons and Weather$mf$, 'note', $mf$# Seasons and Weather

Seasons, weather, climate in Czechia and Britain, how weather affects us.

## Key vocabulary

| English | Česky |

| --- | --- |

| mild / harsh climate | mírné / drsné podnebí |

| it's pouring | leje jako z konve |

| heatwave | vlna veder |

| frost / freezing | mráz / mrznoucí |

| foggy / misty | mlhavo |

| thunderstorm | bouřka |

| weather forecast | předpověď počasí |

| temperature drops / rises | teplota klesá / stoupá |

| changeable | proměnlivý |

| to be soaked | být promočený |

## Useful phrases

- My favourite season is autumn because of the colours.

- The weather in Britain is changeable – you need an umbrella all year.

- Summers in Czechia are getting hotter and drier.

- When it's raining, I prefer staying in and watching films.

## Typical examiner questions

- What is your favourite season and why?

- How does weather influence people?

- Has the weather changed since you were a child?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Seasons and Weather$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Seasons and Weather

Seasons, weather, climate in Czechia and Britain, how weather affects us.

## Key vocabulary

| English | Česky |

| --- | --- |

| mild / harsh climate | mírné / drsné podnebí |

| it's pouring | leje jako z konve |

| heatwave | vlna veder |

| frost / freezing | mráz / mrznoucí |

| foggy / misty | mlhavo |

| thunderstorm | bouřka |

| weather forecast | předpověď počasí |

| temperature drops / rises | teplota klesá / stoupá |

| changeable | proměnlivý |

| to be soaked | být promočený |

## Useful phrases

- My favourite season is autumn because of the colours.

- The weather in Britain is changeable – you need an umbrella all year.

- Summers in Czechia are getting hotter and drier.

- When it's raining, I prefer staying in and watching films.

## Typical examiner questions

- What is your favourite season and why?

- How does weather influence people?

- Has the weather changed since you were a child?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$What is your favourite season and why?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$What is your favourite season and why?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Season, weather, activities, holidays/traditions connected with it.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$How does weather influence people?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$How does weather influence people?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Mood, health, sport, travel, farming, extreme weather events.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$Has the weather changed since you were a child?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Has the weather changed since you were a child?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Less snow in winter, hot summers, droughts, storms – connect to climate change.$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$mild / harsh climate$mf$, $mf$mírné / drsné podnebí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$mild / harsh climate$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$it's pouring$mf$, $mf$leje jako z konve$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$it's pouring$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$heatwave$mf$, $mf$vlna veder$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$heatwave$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$frost / freezing$mf$, $mf$mráz / mrznoucí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$frost / freezing$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$foggy / misty$mf$, $mf$mlhavo$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$foggy / misty$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$thunderstorm$mf$, $mf$bouřka$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$thunderstorm$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$weather forecast$mf$, $mf$předpověď počasí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$weather forecast$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$temperature drops / rises$mf$, $mf$teplota klesá / stoupá$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$temperature drops / rises$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$changeable$mf$, $mf$proměnlivý$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$changeable$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1), $mf$to be soaked$mf$, $mf$být promočený$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Seasons and Weather$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be soaked$mf$)));
insert into public.topics (user_id, subject_id, title, description, difficulty, sort)
select __UID__, 'en', $mf$Speaking: Cities: Prague and London$mf$, $mf$Konverzační téma – ústní maturita$mf$, 3,
  (select coalesce(max(sort), -1) + 1 from public.topics where user_id = __UID__ and subject_id = 'en')
where not exists (select 1 from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)));
with m as (
  insert into public.materials (user_id, subject_id, topic_id, title, kind, content, status, processed_at)
  select __UID__, 'en', (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Balíček – Speaking: Cities: Prague and London$mf$, 'note', $mf$# Cities: Prague and London

Compare two capitals – history, sights, transport, life there.

## Key vocabulary

| English | Česky |

| --- | --- |

| Prague Castle | Pražský hrad |

| Charles Bridge | Karlův most |

| Old Town Square | Staroměstské náměstí |

| astronomical clock | orloj |

| the Tube / the Underground | londýnské metro |

| the Thames | Temže |

| Tower Bridge | Tower Bridge (zvedací most) |

| crowded | přeplněný |

| cost of living | životní náklady |

| to be worth visiting | stát za návštěvu |

## Useful phrases

- Prague is called the city of a hundred spires.

- London is one of the biggest and most multicultural cities in Europe.

- Both cities lie on a river – the Vltava and the Thames.

- If I had one day in London, I would…

## Typical examiner questions

- Tell me about Prague.

- Tell me about London.

- Would you like to live in a big city?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$, 'ready', now()
  where not exists (select 1 from public.materials where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and title = $mf$Balíček – Speaking: Cities: Prague and London$mf$)
  returning id, topic_id)
insert into public.material_chunks (user_id, material_id, topic_id, subject_id, idx, content)
select __UID__, m.id, m.topic_id, 'en', c.ord - 1, c.content
from m, unnest(array[$mf$# Cities: Prague and London

Compare two capitals – history, sights, transport, life there.

## Key vocabulary

| English | Česky |

| --- | --- |

| Prague Castle | Pražský hrad |

| Charles Bridge | Karlův most |

| Old Town Square | Staroměstské náměstí |

| astronomical clock | orloj |

| the Tube / the Underground | londýnské metro |

| the Thames | Temže |

| Tower Bridge | Tower Bridge (zvedací most) |

| crowded | přeplněný |

| cost of living | životní náklady |

| to be worth visiting | stát za návštěvu |

## Useful phrases

- Prague is called the city of a hundred spires.

- London is one of the biggest and most multicultural cities in Europe.

- Both cities lie on a river – the Vltava and the Thames.

- If I had one day in London, I would…

## Typical examiner questions

- Tell me about Prague.

- Tell me about London.

- Would you like to live in a big city?

> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.$mf$]::text[]) with ordinality as c(content, ord);
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Tell me about Prague.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Tell me about Prague.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Location on the Vltava, history (Charles IV), sights, transport, tourism, your experience.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Tell me about London.$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Tell me about London.$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Location on the Thames, history, sights, the Tube, culture, multicultural city.$mf$ from nq;
with nq as (insert into public.questions (user_id, topic_id, prompt, kind, difficulty, source, options, correct_option, numeric_answer, tolerance)
  select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Would you like to live in a big city?$mf$, 'oral', 3, $mf$Maturify – balíček$mf$,
    null, null, null, 0
  where not exists (select 1 from public.questions where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(prompt)) = lower(btrim($mf$Would you like to live in a big city?$mf$)))
  returning id)
insert into public.answers (user_id, question_id, body) select __UID__, id, $mf$Pros (jobs, culture, transport) vs cons (prices, noise, crowds, stress).$mf$ from nq;
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Prague Castle$mf$, $mf$Pražský hrad$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Prague Castle$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Charles Bridge$mf$, $mf$Karlův most$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Charles Bridge$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Old Town Square$mf$, $mf$Staroměstské náměstí$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Old Town Square$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$astronomical clock$mf$, $mf$orloj$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$astronomical clock$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$the Tube / the Underground$mf$, $mf$londýnské metro$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$the Tube / the Underground$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$the Thames$mf$, $mf$Temže$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$the Thames$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$Tower Bridge$mf$, $mf$Tower Bridge (zvedací most)$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$Tower Bridge$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$crowded$mf$, $mf$přeplněný$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$crowded$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$cost of living$mf$, $mf$životní náklady$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$cost of living$mf$)));
insert into public.flashcards (user_id, topic_id, front, back)
select __UID__, (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1), $mf$to be worth visiting$mf$, $mf$stát za návštěvu$mf$
where not exists (select 1 from public.flashcards where user_id = __UID__ and topic_id = (select id from public.topics where user_id = __UID__ and subject_id = 'en' and lower(btrim(title)) = lower(btrim($mf$Speaking: Cities: Prague and London$mf$)) order by created_at limit 1) and lower(btrim(front)) = lower(btrim($mf$to be worth visiting$mf$)));
commit;
