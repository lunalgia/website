import { defineCollection } from 'astro:content'
import { glob } from 'astro/loaders'
import { z } from 'astro/zod'

/** The kinds of writing, in order of how finished they are. */
export const WRITING_KINDS = {
  essay: { label: 'Essays', blurb: 'longer pieces' },
  note: { label: 'Notes', blurb: 'academic notes' },
  journal: { label: 'Journal', blurb: 'diary entries' },
  short: { label: 'Marginalia', blurb: 'short pieces' },
} as const

const writing = defineCollection({
  loader: glob({ pattern: '**/[^_]*.{md,mdx}', base: './src/content/writing' }),
  schema: ({ image }) =>
    z.object({
      /** Wrap words in *asterisks* to set them in italic display type. */
      title: z.string().optional(),
      description: z.string().optional(),
      /** Optional two-part subtitle, shown left and right of the title card. */
      subtitle: z.tuple([z.string(), z.string()]).optional(),
      date: z.coerce.date(),
      /** a guest piece: who wrote it, shown in the byline instead of the site author */
      author: z.string().optional(),
      /** the byline's name blacked out in Redacted Script, revealed on hover (src/scripts/redacted.ts):
          for a piece on the death of the author */
      redactAuthor: z.boolean().default(false),
      /** short pieces (marginalia) may go without a title and description; they are named by their date */
      kind: z.enum(['essay', 'note', 'journal', 'short']).default('essay'),
      image: image().optional(),
      imageCaption: z.string().optional(),
      tags: z.array(z.string()).default([]),
      draft: z.boolean().default(false),
      /** built and reachable by its URL, but kept out of the lists, the home page and RSS (guest pieces linked from elsewhere) */
      unlisted: z.boolean().default(false),
    })
    .refine((d) => d.kind === 'short' || (d.title && d.description), {
      message: 'title and description are required, except for short pieces (kind: short)',
    }),
})

const academics = defineCollection({
  loader: glob({ pattern: '**/[^_]*.{md,mdx}', base: './src/content/academics' }),
  schema: z.object({
    title: z.string(),
    course: z.string().optional(),
    year: z.coerce.number().optional(),
    semester: z.coerce.number().min(1).max(2).optional(),
    date: z.coerce.date().optional(),
    order: z.number().optional(),
    pdf: z.string().optional(),
    /** what the PDF is called on the page: "notes" (the default), "reader"… */
    pdfLabel: z.string().default('notes'),
    folder: z.string().optional(),
    /** the course's folder name in public/uni/Past Material, to list earlier years' papers */
    past: z.string().optional(),
    tags: z.array(z.string()).default([]),
  }),
})

/**
 * Media: books, records and films share one shape. One Markdown file per item;
 * the review is the body (leave it empty for "no review yet").
 */
const mediaSchema = ({ image }: { image: () => any }) =>
  z.object({
    title: z.string(),
    /** shorter title for spines and the big label */
    short: z.string().optional(),
    /** author / artist / director */
    by: z.string(),
    year: z.number().optional(),
    /** out of 100 */
    rating: z.number().min(0).max(100).optional(),
    /** an all-time favourite */
    favourite: z.boolean().default(false),
    /** films: the heart */
    liked: z.boolean().default(false),
    /** when you finished it / started playing it / watched it */
    date: z.coerce.date().optional(),
    cover: image().optional(),
    /** spine colour; picked from the cover when omitted */
    spine: z.string().optional(),
    /** filled by `npm run meta` from Wikidata; edit freely */
    genres: z.array(z.string()).default([]),
    tags: z.array(z.string()).default([]),
    /** facts shown beside the review, in order: { 'original title': '海辺のカフカ', runtime: '169 min' } */
    meta: z.record(z.string(), z.union([z.string(), z.number()])).default({}),
    /** outside links by name: { Wikipedia: 'https://…', Letterboxd: 'https://…' } */
    links: z.record(z.string(), z.string()).default({}),
    /** the Wikidata item `npm run meta` matched; change it to fix a wrong match */
    wikidata: z.string().optional(),
    link: z.string().optional(),
    /** lower comes first on the shelf; ties sort newest first */
    order: z.number().default(0),
    warning: z.string().optional(),
    /** one short line of your own about it, quoted under its disc */
    pull: z.string().optional(),
    draft: z.boolean().default(false),
  })

const books = defineCollection({
  loader: glob({ pattern: '**/[^_]*.{md,mdx}', base: './src/content/books' }),
  schema: mediaSchema,
})
const records = defineCollection({
  loader: glob({ pattern: '**/[^_]*.{md,mdx}', base: './src/content/records' }),
  schema: mediaSchema,
})
const films = defineCollection({
  loader: glob({ pattern: '**/[^_]*.{md,mdx}', base: './src/content/films' }),
  schema: mediaSchema,
})

/** Posters for the carousel on the work page: one Markdown file per poster, image beside it. */
const posters = defineCollection({
  loader: glob({ pattern: '**/[^_]*.md', base: './src/content/posters' }),
  schema: ({ image }) =>
    z.object({
      title: z.string(),
      image: image(),
      year: z.number().optional(),
      note: z.string().optional(),
      order: z.number().default(0),
      draft: z.boolean().default(false),
    }),
})

/** Design pieces and projects (BL4S and friends). One Markdown file each. */
const work = defineCollection({
  loader: glob({ pattern: '**/[^_]*.{md,mdx}', base: './src/content/work' }),
  schema: ({ image }) =>
    z.object({
      title: z.string(),
      kind: z.enum(['design', 'project']),
      summary: z.string(),
      date: z.coerce.date(),
      cover: image().optional(),
      gallery: z.array(image()).default([]),
      role: z.string().optional(),
      links: z.array(z.object({ label: z.string(), href: z.string() })).default([]),
      tags: z.array(z.string()).default([]),
      order: z.number().default(0),
      draft: z.boolean().default(false),
    }),
})

export const collections = { writing, academics, books, records, films, posters, work }
