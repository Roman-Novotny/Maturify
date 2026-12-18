// Angličtina – konverzační témata ústní maturity (slovní zásoba, užitečné fráze, otázky zkoušejícího)
// a gramatika k didaktickému testu (výběr z možností, hodnotí se automaticky).

import type { Pack, PackQuestion, PackTopic } from "../types";

type Convo = {
  title: string;
  intro: string;
  vocab: [string, string][];
  phrases: string[];
  questions: [string, string][];
};

/** Konverzační téma → výklad (slovíčka + fráze), ústní otázky se vzorovou osnovou, kartičky EN → CZ. */
function convo(c: Convo): PackTopic {
  const note = [
    `# ${c.title}`,
    c.intro,
    "## Key vocabulary",
    "| English | Česky |",
    "| --- | --- |",
    ...c.vocab.map(([en, cz]) => `| ${en} | ${cz} |`),
    "## Useful phrases",
    ...c.phrases.map((p) => `- ${p}`),
    "## Typical examiner questions",
    ...c.questions.map(([q]) => `- ${q}`),
    "> **Tip:** Answer in full sentences, add a reason (*because…*) and a personal example. Aim for 2 minutes without stopping.",
  ].join("\n\n");
  return {
    title: `Speaking: ${c.title}`,
    description: "Konverzační téma – ústní maturita",
    difficulty: 3,
    note,
    questions: c.questions.map(([prompt, answer]): PackQuestion => ({ kind: "oral", prompt, answer })),
    cards: c.vocab,
  };
}

const ch = (prompt: string, options: string[], correct: number, explain?: string): PackQuestion => ({
  kind: "choice",
  prompt,
  options,
  correct,
  explain,
});

const conversation: PackTopic[] = [
  convo({
    title: "Family and Relationships",
    intro: "Talk about your family members, what they do, how you get on, and family life in general.",
    vocab: [
      ["relatives", "příbuzní"],
      ["siblings", "sourozenci"],
      ["only child", "jedináček"],
      ["to get on well with sb", "dobře vycházet s někým"],
      ["to look after", "starat se o"],
      ["to resemble / take after", "podobat se (rodiči)"],
      ["single-parent family", "neúplná rodina"],
      ["generation gap", "mezigenerační propast"],
      ["to grow up", "vyrůstat"],
      ["household chores", "domácí práce"],
    ],
    phrases: [
      "There are four of us in my family.",
      "I take after my dad – we are both quite stubborn.",
      "We usually get together at weekends / on Sunday lunch.",
      "Sometimes we argue about…, but we always make up.",
    ],
    questions: [
      ["Describe your family.", "Who belongs to it, ages, jobs, characters; who you are closest to and why; one typical family situation."],
      ["What do you do together as a family?", "Weekends, holidays, celebrations (Christmas, birthdays), sharing chores; example of a recent family event."],
      ["What makes a good parent?", "Patience, trust, giving freedom but setting limits, spending time; compare generations; your own future plans."],
    ],
  }),
  convo({
    title: "Housing and Home",
    intro: "Describe where you live, your room, and compare living in a flat/house, city/countryside.",
    vocab: [
      ["detached house", "samostatně stojící dům"],
      ["semi-detached house", "dvojdům"],
      ["block of flats", "panelák / činžovní dům"],
      ["suburbs", "předměstí"],
      ["to rent / tenant", "pronajmout si / nájemník"],
      ["landlord", "pronajímatel"],
      ["mortgage", "hypotéka"],
      ["neighbourhood", "čtvrť, okolí"],
      ["cosy", "útulný"],
      ["to move out", "odstěhovat se"],
    ],
    phrases: [
      "I live in a three-bedroom flat on the fourth floor.",
      "The best thing about my room is… / What I'd change is…",
      "Living in the countryside is cheaper, but you depend on a car.",
      "My dream home would be…",
    ],
    questions: [
      ["Describe your home and your room.", "Type of home, location, rooms, furniture, what you like/dislike, what you'd change."],
      ["Is it better to live in a house or in a flat?", "Pros/cons: garden, privacy, maintenance, price, neighbours; your preference with reasons."],
      ["Why is it hard for young people to get their own housing today?", "Prices, mortgages, rents in cities; living with parents longer; possible solutions."],
    ],
  }),
  convo({
    title: "My Hometown – Ostrov and the Karlovy Vary Region",
    intro: "Introduce your town and region: history, sights, what young people can do there.",
    vocab: [
      ["spa town", "lázeňské město"],
      ["chateau / castle", "zámek / hrad"],
      ["sights / landmarks", "pamětihodnosti"],
      ["surroundings", "okolí"],
      ["Ore Mountains", "Krušné hory"],
      ["uranium mining", "těžba uranu"],
      ["inhabitants", "obyvatelé"],
      ["public transport", "MHD, veřejná doprava"],
      ["to be located", "nacházet se"],
      ["commuter", "dojíždějící"],
    ],
    phrases: [
      "Ostrov is a small town near Karlovy Vary, at the foot of the Ore Mountains.",
      "It is known for its chateau, the Palace Garden and its uranium-mining history.",
      "There isn't much to do for young people, but nature around is beautiful.",
      "If I could change one thing about my town, I would…",
    ],
    questions: [
      ["Introduce your hometown.", "Location, size, history (uranium mining, chateau), what's there today, transport, industry (e.g. ZF), your favourite place."],
      ["What would you show a foreign friend in your region?", "Karlovy Vary (colonnades, Becherovka, film festival), Ore Mountains (Klínovec), Loket; plan for one day."],
      ["Would you like to stay in your hometown in the future?", "Pros/cons of small town vs big city, job and study opportunities, family ties."],
    ],
  }),
  convo({
    title: "The Czech Republic",
    intro: "Geography, history, famous people, traditions and what the country is known for.",
    vocab: [
      ["landlocked country", "vnitrozemský stát"],
      ["to border on", "sousedit s"],
      ["capital city", "hlavní město"],
      ["parliamentary republic", "parlamentní republika"],
      ["Velvet Revolution", "sametová revoluce"],
      ["to declare independence", "vyhlásit nezávislost"],
      ["UNESCO heritage site", "památka UNESCO"],
      ["brewing", "pivovarnictví"],
      ["region", "kraj"],
      ["currency", "měna"],
    ],
    phrases: [
      "The Czech Republic is a landlocked country in the heart of Europe.",
      "It borders on Germany, Poland, Slovakia and Austria.",
      "It has been a member of the EU since 2004 and of NATO since 1999.",
      "Czechs are famous for beer, glass, ice hockey and… sarcasm.",
    ],
    questions: [
      ["Tell me about the Czech Republic.", "Location, neighbours, regions, capital, mountains & rivers, population ~10.9 million, currency CZK, EU/NATO."],
      ["What are the most important events in Czech history?", "1918 Czechoslovakia, 1938–45 occupation, 1948 communism, 1968 invasion, 1989 Velvet Revolution, 1993 split, 2004 EU."],
      ["What would you recommend to tourists?", "Prague, Český Krumlov, Kutná Hora, spa towns, mountains, food & beer; tips on prices and transport."],
    ],
  }),
  convo({
    title: "The United Kingdom",
    intro: "Countries of the UK, political system, London, traditions and British culture.",
    vocab: [
      ["constitutional monarchy", "konstituční monarchie"],
      ["House of Commons / Lords", "Dolní / Horní sněmovna"],
      ["Prime Minister", "předseda vlády"],
      ["the Crown", "koruna, panovník"],
      ["Commonwealth", "Společenství národů"],
      ["Channel Tunnel", "tunel pod Lamanšským průlivem"],
      ["double-decker", "patrový autobus"],
      ["Brexit", "odchod UK z EU (2020)"],
      ["island nation", "ostrovní stát"],
      ["landmark", "orientační bod, dominanta"],
    ],
    phrases: [
      "The UK consists of England, Scotland, Wales and Northern Ireland.",
      "Great Britain is only the island – Northern Ireland is not part of it.",
      "The head of state is the King, but the Prime Minister runs the government.",
      "British people are said to be polite and to love talking about the weather.",
    ],
    questions: [
      ["Tell me about the United Kingdom.", "Countries & capitals, geography, political system (monarch, parliament, PM), population ~68 million, Brexit."],
      ["What would you like to see in London?", "Big Ben & Houses of Parliament, Tower of London, Buckingham Palace, British Museum, London Eye, the Tube."],
      ["What British traditions do you know?", "Afternoon tea, Bonfire Night (5 Nov), Christmas crackers, pubs, football, royal events."],
    ],
  }),
  convo({
    title: "The USA",
    intro: "Geography, history, political system, big cities and the American way of life.",
    vocab: [
      ["federal republic", "federativní republika"],
      ["the 50 states", "50 států"],
      ["Congress (Senate + House of Representatives)", "Kongres (Senát + Sněmovna reprezentantů)"],
      ["Declaration of Independence", "Deklarace nezávislosti (1776)"],
      ["melting pot", "tavicí kotel (mísení kultur)"],
      ["coast to coast", "od pobřeží k pobřeží"],
      ["national park", "národní park"],
      ["skyscraper", "mrakodrap"],
      ["immigrant", "přistěhovalec"],
      ["Thanksgiving", "Den díkůvzdání"],
    ],
    phrases: [
      "The USA is the third largest country by area and by population.",
      "The capital is Washington, D.C., but the biggest city is New York.",
      "The President is both head of state and head of government.",
      "America is often called a melting pot of nations.",
    ],
    questions: [
      ["Tell me about the USA.", "Location, size, 50 states, capital, population ~335 million, political system, famous cities, national parks."],
      ["What do you know about American history?", "Native Americans, 1492 Columbus, colonies, 1776 independence, Civil War (1861–65), immigration, 20th-century superpower."],
      ["Would you like to visit the USA? Why?", "Places (NYC, Grand Canyon, California), road trip, culture vs. prices and distances, your own plans."],
    ],
  }),
  convo({
    title: "Travelling and Holidays",
    intro: "Means of transport, types of holidays, your best trip, travelling abroad.",
    vocab: [
      ["to go sightseeing", "jít si prohlédnout pamětihodnosti"],
      ["accommodation", "ubytování"],
      ["to book in advance", "rezervovat předem"],
      ["return ticket", "zpáteční jízdenka"],
      ["delay / to be delayed", "zpoždění / mít zpoždění"],
      ["luggage / baggage", "zavazadla"],
      ["boarding pass", "palubní vstupenka"],
      ["package holiday", "zájezd s cestovkou"],
      ["to go backpacking", "cestovat s batohem"],
      ["destination", "cíl cesty"],
    ],
    phrases: [
      "I prefer travelling by train because I can read and look out of the window.",
      "The best holiday I've ever had was…",
      "We stayed in a campsite / an Airbnb / a youth hostel.",
      "Travelling broadens your mind.",
    ],
    questions: [
      ["How do you like to travel and why?", "Compare car, train, plane, bus, bike – speed, price, comfort, ecology; your preference."],
      ["Describe your best holiday.", "Where, when, who with, accommodation, what you did, what went wrong, why it was the best (past simple!)."],
      ["Is it better to travel with a travel agency or on your own?", "Package holiday (comfort, safety) vs independent (freedom, cheaper, adventure)."],
    ],
  }),
  convo({
    title: "Sports and Health",
    intro: "Sports you do or watch, healthy lifestyle, illnesses and visiting a doctor.",
    vocab: [
      ["to keep fit", "udržovat se v kondici"],
      ["team / individual sport", "týmový / individuální sport"],
      ["to work out", "cvičit (v posilovně)"],
      ["injury / to get injured", "zranění / zranit se"],
      ["balanced diet", "vyvážená strava"],
      ["sedentary lifestyle", "sedavý způsob života"],
      ["to catch a cold", "nastydnout"],
      ["prescription", "recept (od lékaře)"],
      ["symptoms", "příznaky"],
      ["to be addicted to", "být závislý na"],
    ],
    phrases: [
      "I go to the gym twice a week and I play floorball for fun.",
      "Sport helps me relax after school.",
      "A healthy lifestyle means enough sleep, a balanced diet and regular exercise.",
      "Last time I was ill, I had a sore throat and a temperature.",
    ],
    questions: [
      ["What sports do you do or like watching?", "Your sport, how often, why; favourite team; big events (Olympics, ice hockey World Championship)."],
      ["What does a healthy lifestyle mean to you?", "Diet, sleep, exercise, stress, screen time, addictions; what you do well and what you could improve."],
      ["Describe your last visit to the doctor.", "Symptoms, waiting room, examination, diagnosis, prescription, how long it took to recover."],
    ],
  }),
  convo({
    title: "Food and Eating Habits",
    intro: "Czech and British cuisine, eating habits, eating out and cooking.",
    vocab: [
      ["dish / course", "jídlo (pokrm) / chod"],
      ["main course / dessert", "hlavní chod / dezert"],
      ["to be vegetarian / vegan", "být vegetarián / vegan"],
      ["takeaway", "jídlo s sebou"],
      ["processed food", "průmyslově zpracované jídlo"],
      ["dumplings", "knedlíky"],
      ["to overeat", "přejíst se"],
      ["ingredients", "suroviny, přísady"],
      ["to fry / boil / bake", "smažit / vařit / péct"],
      ["tasty / bland / spicy", "chutný / mdlý / pálivý"],
    ],
    phrases: [
      "A typical Czech dish is roast pork with dumplings and sauerkraut.",
      "A full English breakfast consists of eggs, bacon, sausages, beans and toast.",
      "I try to avoid fast food, but sometimes I can't resist.",
      "My signature dish is…",
    ],
    questions: [
      ["What are your eating habits?", "Meals during the day, school canteen, snacks, favourite food, healthy vs unhealthy, cooking at home."],
      ["Compare Czech and British cuisine.", "Typical dishes (svíčková, goulash vs fish and chips, Sunday roast), breakfast, tea time, what you'd like to try."],
      ["How would you describe a recipe for your favourite dish?", "Ingredients, steps with sequencing words (first, then, after that, finally), serving."],
    ],
  }),
  convo({
    title: "Shopping and Money",
    intro: "Types of shops, online shopping, consumerism, pocket money and saving.",
    vocab: [
      ["shopping centre / mall", "obchodní centrum"],
      ["to be on sale", "být ve slevě"],
      ["receipt", "účtenka"],
      ["to refund / get a refund", "vrátit peníze / dostat peníze zpět"],
      ["to try on", "vyzkoušet si (oblečení)"],
      ["bargain", "výhodná koupě"],
      ["impulse buying", "nákupy pod vlivem okamžiku"],
      ["to save up for", "šetřit na"],
      ["to afford", "dovolit si (finančně)"],
      ["second-hand", "z druhé ruky"],
    ],
    phrases: [
      "I mostly shop online because it's convenient and I can compare prices.",
      "I'm saving up for university / a driving licence.",
      "I think people buy too many things they don't need.",
      "Can I pay by card? / Could I get a refund, please?",
    ],
    questions: [
      ["Do you prefer shopping online or in shops?", "Convenience, prices, returns, trying on, delivery, supporting local shops; examples."],
      ["How do you manage your money?", "Part-time job, pocket money, saving goals, budgeting, bank app; financial literacy."],
      ["Is consumerism a problem today?", "Fast fashion, advertising, waste; second-hand, repairing, sharing as alternatives."],
    ],
  }),
  convo({
    title: "Education and School",
    intro: "Your school, the Czech and British education systems, plans after the maturita.",
    vocab: [
      ["secondary technical school", "střední průmyslová škola"],
      ["compulsory subject", "povinný předmět"],
      ["school-leaving exam", "maturitní zkouška"],
      ["to pass / fail an exam", "složit / neudělat zkoušku"],
      ["to take an exam", "dělat (skládat) zkoušku"],
      ["timetable", "rozvrh"],
      ["tuition fees", "školné"],
      ["degree", "titul (vysokoškolský)"],
      ["to apply to university", "hlásit se na VŠ"],
      ["work placement / internship", "odborná praxe / stáž"],
    ],
    phrases: [
      "I study Information Technology at the Secondary Technical School in Ostrov.",
      "My favourite subject is… because…",
      "After the maturita I'd like to study at university.",
      "In Britain, students take GCSEs at 16 and A-levels at 18.",
    ],
    questions: [
      ["Tell me about your school.", "Field (IT), subjects (programming, networks, electronics), teachers, practical training, what you like/dislike."],
      ["Compare the Czech and British school systems.", "Ages, compulsory education, maturita vs GCSE/A-levels, school uniforms, private vs state schools."],
      ["What are your plans after the maturita?", "University (which field, why), work, saving money, gap year; long-term goals."],
    ],
  }),
  convo({
    title: "Jobs and Work",
    intro: "Jobs, applying for a job, your dream job, part-time work and the future of work.",
    vocab: [
      ["full-time / part-time job", "práce na plný / částečný úvazek"],
      ["to apply for a job", "ucházet se o práci"],
      ["CV (résumé)", "životopis"],
      ["job interview", "pracovní pohovor"],
      ["salary / wage", "plat (měsíční) / mzda (hodinová)"],
      ["to be hired / fired", "být přijat / vyhozen"],
      ["employer / employee", "zaměstnavatel / zaměstnanec"],
      ["working hours", "pracovní doba"],
      ["remote work / work from home", "práce na dálku / z domova"],
      ["skills / soft skills", "dovednosti / měkké dovednosti"],
    ],
    phrases: [
      "I work part-time in a company that makes car parts – I build apps that automate HR processes.",
      "My dream job would be… because…",
      "Money is important, but job satisfaction matters more.",
      "AI will change many jobs, but it will also create new ones.",
    ],
    questions: [
      ["What is your dream job?", "Job, duties, skills needed, education, pros/cons, why it suits you."],
      ["Do you have any work experience?", "Part-time job / brigáda, what you do, what you learned, how it helps you at school."],
      ["How will technology change jobs in the future?", "Automation, AI, remote work, new IT jobs, lifelong learning; your opinion."],
    ],
  }),
  convo({
    title: "Environment",
    intro: "Environmental problems, climate change and what individuals and governments can do.",
    vocab: [
      ["climate change / global warming", "změna klimatu / globální oteplování"],
      ["greenhouse gases", "skleníkové plyny"],
      ["fossil fuels", "fosilní paliva"],
      ["renewable energy", "obnovitelná energie"],
      ["to recycle / waste sorting", "recyklovat / třídění odpadu"],
      ["pollution", "znečištění"],
      ["drought / flood", "sucho / povodeň"],
      ["deforestation", "odlesňování"],
      ["carbon footprint", "uhlíková stopa"],
      ["endangered species", "ohrožené druhy"],
    ],
    phrases: [
      "One of the biggest problems today is climate change.",
      "I try to reduce my carbon footprint by…",
      "Governments should invest more in renewable energy.",
      "Every little helps – but big companies have the biggest impact.",
    ],
    questions: [
      ["What are the main environmental problems today?", "Climate change, air/water/plastic pollution, deforestation, drought in Czechia, bark beetle; causes and effects."],
      ["What do you personally do to protect the environment?", "Waste sorting, public transport, less meat, saving energy, buying less; honest about what you don't do."],
      ["Should governments ban cars from city centres?", "Pros (air, noise, safety) vs cons (business, disabled people, commuting); compromise solutions."],
    ],
  }),
  convo({
    title: "Science and Technology",
    intro: "Technology in everyday life, the internet, social media, artificial intelligence.",
    vocab: [
      ["device / gadget", "zařízení / technická vychytávka"],
      ["to download / upload", "stáhnout / nahrát"],
      ["artificial intelligence", "umělá inteligence"],
      ["social media", "sociální sítě"],
      ["privacy / data protection", "soukromí / ochrana dat"],
      ["cyberbullying", "kyberšikana"],
      ["to be addicted to one's phone", "být závislý na mobilu"],
      ["invention / to invent", "vynález / vynalézt"],
      ["automation", "automatizace"],
      ["fake news", "dezinformace"],
    ],
    phrases: [
      "I couldn't imagine my life without my phone and laptop.",
      "Technology makes our lives easier, but it can also isolate us.",
      "I use AI tools for school, but I always check the results.",
      "In my opinion, the most important invention is… because…",
    ],
    questions: [
      ["How does technology influence your everyday life?", "Phone, laptop, apps you use, school, work (Power Platform, automation), communication."],
      ["What are the pros and cons of social media?", "Staying in touch, information, creativity vs addiction, fake news, cyberbullying, privacy."],
      ["Will artificial intelligence help or harm people?", "Examples (chatbots, medicine, self-driving cars), risks (jobs, misinformation), your balanced view."],
    ],
  }),
  convo({
    title: "Free Time and Hobbies",
    intro: "How you spend your free time, hobbies, culture (films, music, books).",
    vocab: [
      ["leisure time", "volný čas"],
      ["to be keen on / fond of", "mít rád, být nadšený do"],
      ["to hang out with friends", "trávit čas s kamarády"],
      ["to take up a hobby", "začít s koníčkem"],
      ["to binge-watch", "sledovat seriál „na jeden zátah“"],
      ["genre", "žánr"],
      ["thriller / sci-fi / documentary", "thriller / sci-fi / dokument"],
      ["gig / concert", "koncert"],
      ["exhibition", "výstava"],
      ["to unwind", "odreagovat se"],
    ],
    phrases: [
      "In my free time I enjoy…",
      "I've been interested in cars since I was a kid.",
      "The last film I saw was… and I'd recommend it because…",
      "I don't have much free time because of school and work.",
    ],
    questions: [
      ["What do you do in your free time?", "Hobbies (e.g. cars, programming, sport), how long, why you like it, with whom (present perfect continuous)."],
      ["Describe a film or book you liked.", "Title, genre, plot briefly, characters, why you liked it, recommendation."],
      ["Do young people spend their free time differently than their parents did?", "Technology, online vs outdoor, more options, less free time; your opinion."],
    ],
  }),
  convo({
    title: "Friendship and People",
    intro: "Describing people (appearance, character), friendship, what makes a good friend.",
    vocab: [
      ["reliable / trustworthy", "spolehlivý / důvěryhodný"],
      ["easy-going", "pohodový"],
      ["sense of humour", "smysl pro humor"],
      ["selfish / generous", "sobecký / štědrý"],
      ["shy / outgoing", "stydlivý / společenský"],
      ["to rely on sb", "spolehnout se na někoho"],
      ["to fall out with sb", "pohádat se s někým"],
      ["acquaintance", "známý"],
      ["peer pressure", "tlak vrstevníků"],
      ["to have a lot in common", "mít hodně společného"],
    ],
    phrases: [
      "My best friend is tall with short dark hair and he's always smiling.",
      "A true friend is someone you can rely on.",
      "We've known each other since primary school.",
      "Online friendships can be real, but meeting in person is different.",
    ],
    questions: [
      ["Describe your best friend.", "Appearance, character, how you met, what you do together, why you get on."],
      ["What makes a good friend?", "Qualities (loyalty, honesty, humour), example situation, what you can't stand."],
      ["Can social media replace real friendships?", "Pros (distance, shared interests) vs cons (superficial, comparison); your experience."],
    ],
  }),
  convo({
    title: "Holidays, Traditions and Customs",
    intro: "Czech and British/American holidays and traditions.",
    vocab: [
      ["public holiday / bank holiday", "státní svátek"],
      ["Christmas Eve", "Štědrý den"],
      ["Easter", "Velikonoce"],
      ["to decorate", "zdobit"],
      ["carp", "kapr"],
      ["to exchange gifts", "vyměnit si dárky"],
      ["custom / tradition", "zvyk / tradice"],
      ["New Year's resolution", "novoroční předsevzetí"],
      ["fireworks", "ohňostroj"],
      ["name day", "svátek (jmeniny)"],
    ],
    phrases: [
      "In the Czech Republic, we celebrate Christmas on 24 December, in the evening.",
      "Children believe that Baby Jesus brings the presents.",
      "In Britain, presents are opened on Christmas morning.",
      "My favourite holiday is… because…",
    ],
    questions: [
      ["How do you celebrate Christmas in your family?", "Preparations, Christmas Eve dinner (carp, potato salad), traditions (cutting an apple, floating candles), presents."],
      ["Compare Czech and British/American holidays.", "Christmas (24 vs 25 Dec), Easter (pomlázka vs egg hunt), Halloween, Thanksgiving, Bonfire Night."],
      ["Are traditions still important today?", "Commercialisation, family time, keeping identity; which traditions you'll keep."],
    ],
  }),
  convo({
    title: "Media and Culture",
    intro: "Newspapers, TV, the internet as a source of news; culture and art.",
    vocab: [
      ["mass media", "masmédia"],
      ["broadsheet / tabloid", "seriózní deník / bulvár"],
      ["headline", "titulek"],
      ["reliable source", "spolehlivý zdroj"],
      ["to subscribe", "předplatit si"],
      ["streaming service", "streamovací služba"],
      ["advertisement / ad", "reklama"],
      ["censorship", "cenzura"],
      ["influencer", "influencer"],
      ["to fact-check", "ověřit fakta"],
    ],
    phrases: [
      "I mostly get my news from the internet, but I try to check more sources.",
      "Tabloids focus on scandals and celebrities.",
      "Streaming services have replaced traditional TV for many young people.",
      "Free media are essential for democracy.",
    ],
    questions: [
      ["Where do you get information from?", "News websites, social media, TV, podcasts; how you check reliability."],
      ["What is the role of media in society?", "Inform, educate, entertain, watchdog of power; risks (manipulation, fake news)."],
      ["How important is culture in your life?", "Cinema, concerts, theatre, museums, books; what you visited recently."],
    ],
  }),
  convo({
    title: "Seasons and Weather",
    intro: "Seasons, weather, climate in Czechia and Britain, how weather affects us.",
    vocab: [
      ["mild / harsh climate", "mírné / drsné podnebí"],
      ["it's pouring", "leje jako z konve"],
      ["heatwave", "vlna veder"],
      ["frost / freezing", "mráz / mrznoucí"],
      ["foggy / misty", "mlhavo"],
      ["thunderstorm", "bouřka"],
      ["weather forecast", "předpověď počasí"],
      ["temperature drops / rises", "teplota klesá / stoupá"],
      ["changeable", "proměnlivý"],
      ["to be soaked", "být promočený"],
    ],
    phrases: [
      "My favourite season is autumn because of the colours.",
      "The weather in Britain is changeable – you need an umbrella all year.",
      "Summers in Czechia are getting hotter and drier.",
      "When it's raining, I prefer staying in and watching films.",
    ],
    questions: [
      ["What is your favourite season and why?", "Season, weather, activities, holidays/traditions connected with it."],
      ["How does weather influence people?", "Mood, health, sport, travel, farming, extreme weather events."],
      ["Has the weather changed since you were a child?", "Less snow in winter, hot summers, droughts, storms – connect to climate change."],
    ],
  }),
  convo({
    title: "Cities: Prague and London",
    intro: "Compare two capitals – history, sights, transport, life there.",
    vocab: [
      ["Prague Castle", "Pražský hrad"],
      ["Charles Bridge", "Karlův most"],
      ["Old Town Square", "Staroměstské náměstí"],
      ["astronomical clock", "orloj"],
      ["the Tube / the Underground", "londýnské metro"],
      ["the Thames", "Temže"],
      ["Tower Bridge", "Tower Bridge (zvedací most)"],
      ["crowded", "přeplněný"],
      ["cost of living", "životní náklady"],
      ["to be worth visiting", "stát za návštěvu"],
    ],
    phrases: [
      "Prague is called the city of a hundred spires.",
      "London is one of the biggest and most multicultural cities in Europe.",
      "Both cities lie on a river – the Vltava and the Thames.",
      "If I had one day in London, I would…",
    ],
    questions: [
      ["Tell me about Prague.", "Location on the Vltava, history (Charles IV), sights, transport, tourism, your experience."],
      ["Tell me about London.", "Location on the Thames, history, sights, the Tube, culture, multicultural city."],
      ["Would you like to live in a big city?", "Pros (jobs, culture, transport) vs cons (prices, noise, crowds, stress)."],
    ],
  }),
];

const grammar: PackTopic[] = [
  {
    title: "Grammar: Tenses",
    description: "Gramatika k didaktickému testu – časy",
    difficulty: 3,
    note: `# Tenses – overview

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
> **Stative verbs** (know, like, want, believe) are not used in continuous: *I know* ✓, *I am knowing* ✗.`,
    questions: [
      ch("She ___ to school by bus every day.", ["go", "goes", "is going", "has gone"], 1, "Habit + 3rd person → present simple *goes*."),
      ch("Look! It ___.", ["snows", "snowed", "is snowing", "has snowed"], 2, "Happening now → present continuous."),
      ch("I ___ him yesterday.", ["have seen", "saw", "see", "had seen"], 1, "*Yesterday* = finished time → past simple."),
      ch("I ___ in Ostrov since 2010.", ["live", "lived", "am living", "have lived"], 3, "*Since* → present perfect."),
      ch("Have you ___ been to London?", ["ever", "yet", "already", "ago"], 0),
      ch("I haven't finished my homework ___.", ["already", "yet", "still", "just"], 1, "*Yet* in negatives and questions, at the end."),
      ch("While I ___ TV, the phone rang.", ["watched", "was watching", "have watched", "am watching"], 1, "Longer action in progress → past continuous."),
      ch("When we arrived, the film ___ already ___.", ["has / started", "had / started", "was / starting", "did / start"], 1, "Earlier past → past perfect."),
      ch("How long ___ you ___ for the bus? – For 20 minutes.", ["did / wait", "are / waiting", "have / been waiting", "were / waiting"], 2, "Duration up to now → present perfect continuous."),
      ch("Look at those clouds. It ___ rain.", ["will", "is going to", "rains", "is raining"], 1, "Prediction based on evidence → *going to*."),
      ch("I'm tired. I think I ___ go to bed.", ["will", "am going", "go", "am going to going"], 0, "Spontaneous decision → *will*."),
      ch("We ___ our grandparents next Sunday – it's all arranged.", ["visit", "are visiting", "will be visit", "visited"], 1, "Fixed arrangement → present continuous."),
      ch("I ___ this song. It's great!", ["am loving", "love", "am love", "loving"], 1, "*Love* is a stative verb."),
      ch("He left the company three years ___.", ["ago", "since", "for", "before ago"], 0),
    ],
    cards: [
      ["since vs for", "since + bod v čase (since Monday), for + doba (for two days)"],
      ["Present perfect – kdy?", "Děj z minulosti s dopadem na přítomnost, zkušenost (ever/never), already/yet/just"],
      ["Past simple – kdy?", "Ukončený děj v určitém čase (yesterday, ago, last year)"],
      ["Past perfect – kdy?", "Děj, který proběhl před jiným minulým dějem (had + 3. tvar)"],
      ["will vs going to", "will = spontánní rozhodnutí/odhad; going to = plán nebo jasný důkaz"],
      ["Stavová slovesa", "know, like, love, want, believe, need – nepoužívají se v průběhovém čase"],
    ],
  },
  {
    title: "Grammar: Conditionals, Passive, Reported Speech",
    description: "Gramatika k didaktickému testu – podmínky, trpný rod, nepřímá řeč",
    difficulty: 4,
    note: `# Conditionals, Passive, Reported Speech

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
- Questions: *"Where do you live?"* → *He asked me **where I lived**.* (no do/does, normal word order)`,
    questions: [
      ch("If it ___ tomorrow, we will cancel the trip.", ["will rain", "rains", "rained", "would rain"], 1, "1st conditional – no *will* after *if*."),
      ch("If I ___ you, I would apologise.", ["am", "was being", "were", "will be"], 2),
      ch("If I had known about the party, I ___.", ["would come", "will come", "would have come", "had come"], 2, "3rd conditional."),
      ch("If you heat water to 100 °C, it ___.", ["boils", "will boiled", "would boil", "boiled"], 0, "Zero conditional – general truth."),
      ch("The Mona Lisa ___ by Leonardo da Vinci.", ["painted", "was painted", "has painting", "is painting"], 1),
      ch("English ___ all over the world.", ["speaks", "is spoken", "is speaking", "spoke"], 1),
      ch("The new bridge ___ next year.", ["will build", "will be built", "is building", "builds"], 1),
      ch("My bike ___ last night.", ["was stolen", "stole", "has stolen", "is stolen"], 0),
      ch("\"I'm hungry,\" she said. → She said she ___ hungry.", ["is", "was", "has been", "will be"], 1),
      ch("\"I will call you,\" he said. → He said he ___ call me.", ["will", "would", "can", "shall"], 1),
      ch("\"Where do you live?\" → She asked me where ___.", ["do I live", "I lived", "did I live", "I live"], 1, "Reported questions have statement word order."),
      ch("I wish I ___ more time.", ["have", "had", "will have", "am having"], 1, "*Wish* about present → past simple."),
    ],
    cards: [
      ["1st conditional", "If + present, will + infinitive (reálná budoucnost)"],
      ["2nd conditional", "If + past, would + infinitive (nereálné teď)"],
      ["3rd conditional", "If + past perfect, would have + 3. tvar (nereálná minulost)"],
      ["Trpný rod – tvar", "be (ve správném čase) + 3. tvar slovesa"],
      ["Nepřímá řeč – posun časů", "present → past, will → would, can → could, past → past perfect"],
      ["tomorrow v nepřímé řeči", "the next day / the following day"],
    ],
  },
  {
    title: "Grammar: Articles, Prepositions, Modals, Word Formation",
    description: "Gramatika k didaktickému testu – členy, předložky, modální slovesa, tvoření slov",
    difficulty: 3,
    note: `# Articles, Prepositions, Modals, Word Formation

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
- negative: **un**happy, **im**possible, **in**correct, **dis**agree, **ir**regular`,
    questions: [
      ch("She is ___ engineer.", ["a", "an", "the", "—"], 1),
      ch("___ Thames flows through London.", ["A", "—", "The", "An"], 2),
      ch("I usually have ___ breakfast at seven.", ["a", "the", "—", "an"], 2),
      ch("See you ___ Monday!", ["in", "at", "on", "by"], 2),
      ch("I was born ___ 2008.", ["on", "in", "at", "since"], 1),
      ch("The shop closes ___ 6 p.m.", ["at", "in", "on", "for"], 0),
      ch("You ___ smoke here – it's forbidden.", ["don't have to", "mustn't", "needn't", "shouldn't to"], 1, "*Mustn't* = it is not allowed."),
      ch("Tomorrow is Saturday, so I ___ get up early.", ["mustn't", "don't have to", "can't", "haven't"], 1, "*Don't have to* = it isn't necessary."),
      ch("You look ill. You ___ see a doctor.", ["should", "must to", "might to", "would"], 0),
      ch("He isn't answering. He ___ be asleep.", ["must", "should", "mustn't", "has to"], 0, "Logical deduction."),
      ch("This app is really ___. (USE)", ["useness", "useful", "usement", "usely"], 1),
      ch("It's ___ to finish it today. (POSSIBLE)", ["unpossible", "inpossible", "impossible", "dispossible"], 2),
      ch("Thank you for the ___. (INFORM)", ["informing", "informations", "information", "informative"], 2, "*Information* is uncountable – no -s."),
      ch("I'm interested ___ computers.", ["on", "in", "at", "about"], 1),
      ch("It depends ___ the weather.", ["of", "from", "on", "at"], 2),
    ],
    cards: [
      ["at / on / in (čas)", "at + hodina, on + den/datum, in + měsíc/rok/roční období"],
      ["mustn't vs don't have to", "mustn't = nesmím; don't have to = nemusím"],
      ["a vs an", "an před samohláskou ve výslovnosti: an hour, a university"],
      ["interested … / good … / afraid …", "interested in, good at, afraid of"],
      ["depend …", "depend on"],
      ["Záporné předpony", "un-, in-, im- (před p/m/b), ir- (před r), il- (před l), dis-"],
    ],
  },
];

export const enPacks: Pack[] = [
  {
    id: "en-speaking",
    subject: "en",
    title: "Angličtina – konverzační témata",
    description:
      "20 maturitních témat: slovní zásoba, užitečné fráze, typické otázky zkoušejícího s osnovou odpovědi a kartičky slovíček.",
    topics: conversation,
  },
  {
    id: "en-grammar",
    subject: "en",
    title: "Angličtina – gramatika k didaktickému testu",
    description: "Časy, podmínky, trpný rod, nepřímá řeč, členy, předložky, modální slovesa a tvoření slov – s automatickým hodnocením.",
    topics: grammar,
  },
];
