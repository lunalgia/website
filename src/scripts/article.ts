/**
 * Writing pages: the contents follow you (current part, progress, minutes left),
 * and long code blocks start folded.
 */
const setup = () => {
  const ax = document.querySelector<HTMLElement>('.ax')
  if (!ax || ax.dataset.ready) return
  ax.dataset.ready = '1'
  const text = ax.querySelector<HTMLElement>('.ax__text')!

  // ---- the end mark closes the text, so it goes above the footnotes ----
  const end = text.querySelector(':scope > .ax__end')
  const notes = text.querySelector(':scope > section.footnotes, :scope > section[data-footnotes]')
  if (end && notes) notes.before(end)

  // ---- the initial: the first letter of the opening paragraph, as Duffner's ornamented
  // capital (two layers drawn from data-l in CSS); the letter itself stays in the text ----
  const first = text.querySelector<HTMLParagraphElement>(':scope > p')
  if (first && !first.classList.contains('has-initial')) {
    const walker = document.createTreeWalker(first, NodeFilter.SHOW_TEXT)
    let node: Text | null
    while ((node = walker.nextNode() as Text | null) && !node.data.trim());
    // an opening quote mark stays with the text; the initial takes the letter after it.
    // The font has A–Z only, so other letters keep the plain first-letter style
    const m = node?.data.match(/^(\s*[“‘"'(]?)(\p{L})/u)
    const L = m?.[2].normalize('NFD')[0].toUpperCase()
    if (node && m && L && /[A-Z]/.test(L)) {
      const rest = node.splitText(m[1].length)
      rest.data = rest.data.slice(1)
      const cap = document.createElement('span')
      cap.className = 'ini'
      cap.dataset.l = L
      cap.setAttribute('aria-hidden', 'true')
      const letter = document.createElement('span')
      letter.className = 'visually-hidden'
      letter.textContent = m[2]
      rest.before(cap, letter)
      if (!node.data) node.remove()
      first.classList.add('has-initial')
    }
  }

  // ---- where you are: the contents mark the part you are in, how far you have read
  // and the time left; on narrow screens the bar names the part and opens the list ----
  const toc = ax.querySelector<HTMLElement>('.toc')
  const items = [...(toc?.querySelectorAll<HTMLElement>('.toc__list li') ?? [])]
  const targets = items.map((li) => document.getElementById(li.dataset.target!))
  const bar = toc?.querySelector<HTMLButtonElement>('.toc__bar')
  const barN = toc?.querySelector<HTMLElement>('.toc__n')
  const barT = toc?.querySelector<HTMLElement>('.toc__t')
  const title = barT?.innerHTML ?? ''
  const left = toc?.querySelector<HTMLElement>('.toc__left')
  const minutes = Number(ax.dataset.minutes) || 1
  let raf = 0
  let shown = -2
  const update = () => {
    raf = 0
    if (!toc) return
    const line = innerHeight * 0.3
    let on = -1
    targets.forEach((t, i) => {
      if (t && t.getBoundingClientRect().top <= line) on = i
    })
    const r = text.getBoundingClientRect()
    const p = Math.min(1, Math.max(0, -r.top / Math.max(1, r.height - innerHeight * 0.6)))
    toc.style.setProperty('--p', p.toFixed(4))
    if (on !== shown) {
      shown = on
      items.forEach((li, i) => li.classList.toggle('is-on', i === on))
      const a = items[on]?.querySelector('a')
      barN!.textContent = a?.querySelector('b')?.textContent ?? ''
      if (a) barT!.textContent = a.querySelector('span')?.textContent ?? ''
      else barT!.innerHTML = title
    }
    if (left) left.textContent = p > 0.98 ? 'the end' : `${Math.max(1, Math.ceil(minutes * (1 - p)))} min left`
  }
  const queue = () => (raf ||= requestAnimationFrame(update))
  update()
  addEventListener('scroll', queue, { passive: true })
  addEventListener('resize', queue)

  // the bar's list: opens under it, closes on a choice, outside or on Escape
  const open = (yes: boolean) => {
    if (!toc || !bar) return
    toc.classList.toggle('is-open', yes)
    bar.setAttribute('aria-expanded', String(yes))
  }
  bar?.addEventListener('click', () => open(bar.getAttribute('aria-expanded') !== 'true'))
  const onDoc = (e: MouseEvent) => toc && !toc.contains(e.target as Node) && open(false)
  const onKey = (e: KeyboardEvent) => {
    if (e.key !== 'Escape' || bar?.getAttribute('aria-expanded') !== 'true') return
    open(false)
    bar.focus({ preventScroll: true })
  }
  document.addEventListener('click', onDoc)
  document.addEventListener('keydown', onKey)
  document.addEventListener(
    'astro:before-swap',
    () => {
      removeEventListener('scroll', queue)
      removeEventListener('resize', queue)
      document.removeEventListener('click', onDoc)
      document.removeEventListener('keydown', onKey)
    },
    { once: true },
  )

  // smooth scrolling to a part, through Lenis when it is running
  toc?.querySelectorAll<HTMLAnchorElement>('.toc__list a').forEach((a) =>
    a.addEventListener(
      'click',
      (e) => {
        open(false)
        const el = document.getElementById(a.hash.slice(1))
        const lenis = (window as any).__lenis
        if (!el || !lenis) return
        e.preventDefault()
        e.stopImmediatePropagation()
        // Lenis keeps the heading's scroll-margin, which clears the bar when there is one
        lenis.scrollTo(el, { offset: -40, duration: 1.1 })
        history.replaceState(history.state, '', a.hash)
      },
      { capture: true },
    ),
  )

  // ---- code: Expressive Code draws the frame and copy button; long blocks start folded ----
  text.querySelectorAll<HTMLElement>('.expressive-code').forEach((ec) => {
    const pre = ec.querySelector('pre')
    // the head (blocks.css): an untitled block is named by its language
    const head = ec.querySelector<HTMLElement>('.frame .header')
    const lang = pre?.dataset.language
    if (head && !ec.querySelector('.frame.is-terminal') && lang && lang !== 'plaintext') {
      let title = head.querySelector<HTMLElement>('.title')
      if (!title?.textContent?.trim()) {
        title ??= head.appendChild(document.createElement('span'))
        title.className = 'title'
        title.textContent = lang
      }
    }

    if (!pre || pre.scrollHeight <= 230 || ec.querySelector('.code-fold')) return
    ec.classList.add('is-folded')
    const t = document.createElement('button')
    t.type = 'button'
    t.className = 'code-fold'
    t.textContent = 'expand'
    t.setAttribute('aria-expanded', 'false')
    t.addEventListener('click', () => {
      const folded = ec.classList.toggle('is-folded')
      t.textContent = folded ? 'expand' : 'fold'
      t.setAttribute('aria-expanded', String(!folded))
    })
    ec.append(t)
  })
}
document.addEventListener('astro:page-load', setup)

/** start loading every lazy image in the text */
const eager = () => {
  const imgs = [...document.querySelectorAll<HTMLImageElement>('.ax__text img')]
  imgs.forEach((img) => (img.loading = 'eager'))
  return imgs
}

// The PDF links serve files made by scripts/pdfs.mjs; this is for Ctrl+P.
// Fold-out answers can't be opened on paper, so print them open and close them again after
addEventListener('beforeprint', () => {
  eager()
  document.querySelectorAll<HTMLDetailsElement>('.ax__text details:not([open])').forEach((d) => {
    d.open = true
    d.dataset.printOpened = ''
  })
})
addEventListener('afterprint', () => {
  document.querySelectorAll<HTMLDetailsElement>('.ax__text details[data-print-opened]').forEach((d) => {
    d.open = false
    delete d.dataset.printOpened
  })
})
