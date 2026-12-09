// Bookmarks. Edit freely: everything on /bookmarks is generated from this file.
//
// Articles carry subject tags; on the page the tags become filters (pick one or
// several, or search). Add a tag by using it; it shows up as a filter by itself.
// `division` is the broad division it's listed under (see `articleHeadings` below).
// `highlight: true` puts an article in the Highlights block at the top instead,
// shown large, with its note (if it has one) as the point.
// Videos are grouped by topic. The title here is shown when YouTube can't be
// reached at build time; the thumbnail comes from YouTube.
// Pictures appear in the draggable field on the page: drop the file in src/assets/pinboard and add
// its name here. A caption and a link are optional; newest at the top is fine.
export interface Quote { text: string; by?: string }
// The headings of the article blocks on the page.
//   highlights: the block of articles marked `highlight: true`, shown first
//   divisions:  the broad divisions, in the order they appear. Each article's
//               `division` is one of the keys on the left; the text on the
//               right is the heading. Rename a heading here and every article
//               under it follows; add a line to add a division.
export const articleHeadings = {
  highlights: 'Highlights',
  divisions: {
    maths: 'Maths & physics',
    learning: 'Learning & living',
    history: 'History & the net',
    essays: 'Essays & elsewhere',
  },
}
export type Division = keyof typeof articleHeadings.divisions
export interface Article { title: string; href: string; tags: string[]; division: Division; note?: string; highlight?: boolean }
export interface VideoGroup { topic: string; videos: { url: string; title: string }[] }
export interface Picture { file: string; alt: string; caption?: string; href?: string }

export const quotes: Quote[] = [
  {
    "text": "The price of metaphor is eternal vigilance.",
    "by": "Norbert Wiener"
  },
  {
    "text": "Whenever I am around people I feel crazy. I feel like some madman the moment I open my mouth, I don't adhere to what most people like. [...] I don't even know alot about what I like, despite being well liked, I feel so out of place."
  },
  {
    "text": "You all have a little bit of “I want to save the world” in you. I want you to know that it’s okay if you only save one person, and it’s okay if that person is you.",
    "by": "Evan Chen"
  },
  {
    "text": "I think it’s really important to not have an opinion on things you don’t know much about.",
    "by": "Yi Sun"
  },
  {
    "text": "Never underestimate results that count something.",
    "by": "Fraleigh"
  },
  {
    "text": "Stop fooling yourself, scrambling to barely qualify an exam isn’t ambition, it’s avoidance of real effort. You’re not just competing to pass; you’re competing with people who own their knowledge. Rushing makes you fragile, and when the real challenges come, you’ll break. Mediocrity doesn’t impress anyone."
  },
  {
    "text": "He who sees how far he can lean out of a window without falling is a moron."
  }
]

export const articles: Article[] = [
  { title: "Mathematical Formalisation of Dimensional Analysis", href: "https://terrytao.wordpress.com/2012/12/29/a-mathematical-formalisation-of-dimensional-analysis/", tags: ["math", "physics"], division: "maths" },
  { title: "Didaktikogenic Physics Misconceptions", href: "https://dsimanek.vialattea.net/scenario/miscon.htm", tags: ["physics", "learning"], division: "maths" },
  { title: "Great Mathematicians on Math Competitions and “Genius”", href: "https://www.lesswrong.com/posts/EdFDwjsLNpgtTMJAp/great-mathematicians-on-math-competitions-and-genius", tags: ["math", "learning", "rationality"], division: "maths" },
  { title: "Danger of Analogies", href: "https://dsimanek.vialattea.net/scenario/analogy.htm", tags: ["physics", "learning"], division: "maths" },
  { title: "So You Want to Be a Physicist: A 22 Part Guide", href: "https://www.physicsforums.com/threads/so-you-want-to-be-a-physicist-a-22-part-guide.240792/", tags: ["physics", "learning"], division: "maths" },
  { title: "Infinitely Many Stages of Grief", href: "https://blog.evanchen.cc/2024/04/05/grief/", tags: ["learning", "life"], division: "learning", highlight: true },
  { title: "A Story of A Town", href: "https://blog.evanchen.cc/2023/10/23/a-story-of-a-town/", tags: ["learning", "life"], division: "learning" },
  { title: "On Choosing Exercises", href: "https://blog.evanchen.cc/2020/06/14/on-choosing-exercises/", tags: ["math", "learning"], division: "learning" },
  { title: "Terence Tao's Career Advice", href: "https://terrytao.wordpress.com/career-advice/", tags: ["math", "learning"], division: "learning" },
  { title: "Bartosz Ciechanowski's articles", href: "https://ciechanow.ski/archives/", tags: ["science", "visual"], division: "essays", note: "Really wonderful, definitely worth having a look at.", highlight: true },
  { title: "Coffin Problems", href: "https://www.tanyakhovanova.com/Coffins/coffinsmain.html", tags: ["math", "history"], division: "maths", note: "Especially interesting for the history behind them.", highlight: true },
  { title: "What Football Will Look Like in the Future", href: "https://www.sbnation.com/a/17776-football/chapter-1", tags: ["fiction"], division: "essays" },
  { title: "The Pudding", href: "https://pudding.cool/", tags: ["visual", "culture"], division: "essays" },
  { title: "The Age of the Essay", href: "https://paulgraham.com/essay.html", tags: ["writing"], division: "essays" },
  { title: "What You Can't Say", href: "https://paulgraham.com/say.html", tags: ["rationality", "writing"], division: "essays" },
  { title: "The GNU Manifesto", href: "https://www.gnu.org/gnu/manifesto.en.html", tags: ["computing"], division: "history" },
  { title: "The Hitler - Mannerheim Conversation", href: "https://www.youtube.com/watch?v=ClR9tcpKZec", tags: ["history"], division: "history", note: "Very interesting historically." },
  { title: "Project MK-ULTRA", href: "https://www.cia.gov/readingroom/docs/project%20mk-ultra%5B15545700%5D.pdf", tags: ["history"], division: "history" },
  { title: "History of the Net", href: "/files/god.txt", tags: ["computing", "history"], division: "history" },
  { title: "HOUNDING TEENAGE HACKERS DON'T PLUG THOSE LEAKY COMPUTERS", href: "/files/hunt.txt", tags: ["computing", "history"], division: "history", note: "A funny txt file written in 1984.", highlight: true },
  { title: "CIA Memo on Communist Brainwashing.", href: "/files/ciabranwashing.txt", tags: ["history"], division: "history" },
  { title: "Etymology of “Foo”", href: "https://datatracker.ietf.org/doc/html/rfc3092", tags: ["computing"], division: "history" },
  { title: "Are there any important biographies of nobodies?", href: "https://history.stackexchange.com/questions/52991/are-there-any-important-biographies-of-nobodies", tags: ["history"], division: "history" },
]

// Grouped by topic (my guesses from the titles; move freely).
export const videos: VideoGroup[] = [
  {
    topic: "Living, and how to",
    videos: [
      { url: "https://www.youtube.com/watch?v=cGzBaSBdikA", title: "The Infinite Weight of Mediocrity" },
      { url: "https://youtu.be/ZHvstGX1d4U?si=cpmQrn3naV2XNct2", title: "I only wanted to be normal..." },
      { url: "https://www.youtube.com/watch?v=NESBtODxNVA", title: "Existential Crisis in Class" },
      { url: "https://youtu.be/6QltxZ-vPMc?si=-Z5pZZzJDmSar6o1E", title: "Why we can't focus." },
      { url: "https://www.youtube.com/watch?v=lhb62S3-eAY", title: "Nihilism.mp4" },
      { url: "https://www.youtube.com/watch?v=kcjK9HSFqMs", title: "people strive to be fantasies of themselves" },
      { url: "https://www.youtube.com/watch?v=hi97EGoLmGE", title: "forming real human connections? sounds fake but ok" },
      { url: "https://www.youtube.com/watch?v=jKV-cym4QfQ", title: "i could write my magnum opus or i could simply go to bed" },
      { url: "https://www.youtube.com/watch?v=pg_5L4OgyLM", title: "what is love. baby you're hurting me ow ow ow" },
      { url: "https://www.youtube.com/watch?v=mPXLP9mYRi4", title: "if i'm you and you're me then...who's that" },
      { url: "https://youtu.be/PV7_JIylFH0?si=JYugBR4ddjSmcBN-", title: "\"I'll never amount to anything\"" },
      { url: "https://www.youtube.com/watch?v=JCQs4JEg6kY", title: "You Can't Hate Yourself Into Loving Yourself" },
      { url: "https://www.youtube.com/watch?v=pe2acVlqrJw", title: "Genetic grief" },
      { url: "https://youtu.be/iNKqWaimAc0?si=REUT8KVuvdTvrZur", title: "Empathy for the Inanimate" },
    ],
  },
  {
    topic: "Art, writing and culture",
    videos: [
      { url: "https://www.youtube.com/watch?v=AlF3fWHIu_I", title: "Why Writing Fiction is Worth It" },
      { url: "https://www.youtube.com/watch?v=rZwlAcQVzDE", title: "Who Can Write Whose Story?" },
      { url: "https://www.youtube.com/watch?v=iqW9sexNdZg", title: "The Charlie Rose Paradox" },
      { url: "https://youtu.be/6Ft_sVB0rOM?si=LLx3uG6Brp_4OniX", title: "Sitcom Simulacrum" },
      { url: "https://youtu.be/FseXEJ7myk4?si=x-kalbnXrada-8v7", title: "The Alt-Right in Tabletop Games" },
      { url: "https://youtu.be/F3fdXYQCDZ8?si=3xlpX8Twk5_o7vah", title: "What Does \"the\" Even Mean?" },
      { url: "https://www.youtube.com/watch?v=I65oL91O_aM", title: "Atypography - Art Movement Introduction" },
      { url: "https://www.youtube.com/watch?v=huYpeHW7eGM", title: "I Typed a Dog" },
    ],
  },
  {
    topic: "Stories and short films",
    videos: [
      { url: "https://www.youtube.com/watch?v=RrUqhfGgL3o", title: "There Are Mountains in the Clouds" },
      { url: "https://www.youtube.com/watch?v=zgXgkpu7pkg", title: "Birds Do Not Sing in Caves" },
      { url: "https://www.youtube.com/watch?v=mDjrTkssZmE", title: "O, Death!" },
      { url: "https://www.youtube.com/watch?v=ZOkRF3Xp_4E", title: "Yes, You Are Living in a Simulation" },
      { url: "https://www.youtube.com/watch?v=dzdMceG49Wc", title: "Elysium" },
      { url: "https://www.youtube.com/watch?v=ZZOqk8W-a24", title: "The Diary of a Teenager" },
      { url: "https://www.youtube.com/watch?v=FqkEQ6jRJUk", title: "half time." },
      { url: "https://www.youtube.com/watch?v=FfNZFspSmD4", title: "BRIEFCHASE" },
      { url: "https://www.youtube.com/watch?v=8kUDvn_N_Ow", title: "no, the moon." },
      { url: "https://youtu.be/DcINv6NePZc?si=-sCz7JQJqn0Ei4rq", title: "Socialization Simulator" },
      { url: "https://www.youtube.com/watch?v=_aAN1bPzpTU", title: "Switzerland" },
      { url: "https://www.youtube.com/watch?v=BCpFTsuuQv0", title: "everything (and more)" },
    ],
  },
  {
    topic: "Music",
    videos: [
      { url: "https://youtu.be/N8xpAZJp0fU?si=yY5jjBvjpltqoSyZ", title: "an astronomer meets a violinist" },
      { url: "https://www.youtube.com/watch?v=Xe2Pr4omHMs", title: "glimpse of us if chopin composed it" },
      { url: "https://www.youtube.com/watch?v=qGHXXBOyomE", title: "\uc548\ucf54\ud558/\u674f\u3053\u306f  - I Do Adore" },
      { url: "https://www.youtube.com/watch?v=plEw2WNkd9Y", title: "i feel this is the best harmony ive ever written" },
    ],
  },
  {
    topic: "Science and curiosities",
    videos: [
      { url: "https://youtu.be/zHL9GP_B30E?si=6R_NsUMG_rtj-F8J", title: "Illusions of Time" },
      { url: "https://www.youtube.com/watch?v=xHd4zsIbXJ0", title: "All The Ghosts You Will Be" },
      { url: "https://youtu.be/vjqt8T3tJIE?si=JSUAxxBxtBsKWvJw", title: "Did People Used To Look Older?" },
      { url: "https://www.youtube.com/watch?v=u6EuAUjq92k", title: "A First Look At Raytraced Audio" },
      { url: "https://youtu.be/mOJlg8g8_yw?si=41Cy5Bxnyjlb_ESU", title: "The History of Tetris World Records" },
    ],
  },
  {
    topic: "Making things",
    videos: [
      { url: "https://www.youtube.com/watch?v=b6rUk3YLsN0", title: "I Put a Mechanical Keyboard INSIDE My Laptop" },
      { url: "https://www.youtube.com/watch?v=PJccc3qpPh0", title: "I built an Ultrawide DS ... a DIY Steam Deck thingy." },
    ],
  },
]

export const pictures: Picture[] = [
  { file: "goodsell-ecoli.jpg", alt: "David Goodsell's watercolour of the inside of an E. coli cell, crowded with proteins and RNA", caption: "E. coli, David Goodsell" },
  { file: "larry.webp", alt: "Larry the cat sitting outside 10 Downing Street, marking 15 years as Chief Mouser", caption: "Larry, 15 years in office" },
  { file: "stained-glass.webp", alt: "Disco Elysium: a cracked stained glass window of the young mother of humanism, with the description beside it" },
  { file: "queen.png", alt: "A comment reading, in mocking alternating case, “Queen is the most overrated band of all time”" },
  { file: "clickens.webp", alt: "A Bluesky thread about Clickens, which asks which of two painted chickens is more lustful, and a reply about reading 'hotornot' as 'hoh-tor-not'", caption: "hoh-tor-not" },
]
