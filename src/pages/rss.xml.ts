import rss from '@astrojs/rss'
import { experimental_AstroContainer as AstroContainer } from 'astro/container'
import { loadRenderers } from 'astro:container'
import { getContainerRenderer as getMDXRenderer } from '@astrojs/mdx/container-renderer'
import { render } from 'astro:content'
import type { APIContext } from 'astro'
import { SITE } from '@/consts'
import { getPosts, plain, titleOf } from '@/lib/utils'

export async function GET(context: APIContext) {
  const posts = await getPosts()
  // short pieces go out whole: their own description is the text
  const container = await AstroContainer.create({ renderers: await loadRenderers([getMDXRenderer()]) })
  const full = async (p: (typeof posts)[number]) =>
    p.data.kind === 'short' ? container.renderToString((await render(p)).Content) : undefined
  return rss({
    title: SITE.title,
    description: SITE.description,
    site: context.site ?? SITE.url,
    xmlns: { dc: 'http://purl.org/dc/elements/1.1/' },
    items: await Promise.all(posts.map(async (p) => ({
      title: plain(titleOf(p)),
      description: p.data.description,
      content: await full(p),
      pubDate: p.data.date,
      link: `/writing/${p.id}/`,
      categories: p.data.tags,
      ...(p.data.author && { customData: `<dc:creator>${p.data.author}</dc:creator>` }),
    }))),
  })
}
