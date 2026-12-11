// Redacted words, on the about page and in writing (a redacted byline); styles in
// src/styles/redacted.css.
// A .redacted span with data-reveal animates to its reveal text on hover, focus or tap,
// and back on leave. Both texts must have the same letters: each redacted glyph swaps for
// its letter left to right, then added spaces widen and case changes flip. Runs on every
// astro:page-load because of client-side navigation.
// The ink is text in Redacted Script, so nothing is built until that font has loaded:
// in a fallback face it would print the words themselves, squeezed to the ink's widths.
// If it never loads, the words stay behind a plain bar that hovering or tapping lifts.
const esc = (c: string) => (c === ' ' ? '\u00a0' : c.replace(/[&<>"]/g, (x) => `&#${x.charCodeAt(0)};`))
const build = (from: string, to: string) => {
  let html = ''
  let i = 0
  let k = 0
  for (const c of to) {
    const f = from[i]
    if (f !== undefined && f.toLowerCase() === c.toLowerCase()) {
      const swap = f !== c
      html += `<span class="rd__l${swap ? ' rd__l--swap' : ''}" style="--i:${k}"><span class="rd__ink" aria-hidden="true">${esc(f)}</span><span class="rd__a">${esc(f)}</span>${swap ? `<span class="rd__b">${esc(c)}</span>` : ''}</span>`
      i++
      k++
    } else if (c === ' ') html += '<span class="rd__gap"></span>'
    else return null
  }
  return i === from.length ? { html, n: k } : null
}
const REDACTED = '1em "Redacted Script"'
document.addEventListener('astro:page-load', () => {
  const els = [...document.querySelectorAll<HTMLElement>('.redacted[data-reveal]')]
  if (!els.length) return
  if (document.fonts.check(REDACTED)) return animate(els)
  for (const el of els) el.classList.add('is-loading')
  document.fonts
    .load(REDACTED)
    .then((faces) => (faces.length ? null : Promise.reject()))
    .then(
      () => animate(els),
      () => {
        for (const el of els) {
          el.textContent = el.dataset.reveal!
          el.classList.replace('is-loading', 'is-bar')
          el.tabIndex = 0
          el.addEventListener('click', () => el.classList.toggle('is-open'))
        }
      },
    )
})
const animate = (els: HTMLElement[]) => {
  for (const el of els) {
    const from = el.textContent ?? ''
    const to = el.dataset.reveal!
    const built = build(from, to)
    // only a reveal made of the same letters (new spaces, other cases) can be animated
    if (!built) continue
    const rd = document.createElement('span')
    rd.className = 'rd'
    rd.tabIndex = 0
    rd.setAttribute('role', 'button')
    rd.setAttribute('aria-label', 'redacted; reveal it')
    rd.style.setProperty('--n', String(built.n))
    rd.innerHTML = built.html
    el.replaceWith(rd)
    // scale each redacted glyph to its letter's width so the layout doesn't shift;
    // letters that change case animate between the two widths
    document.fonts.ready.then(() => {
      for (const l of rd.querySelectorAll<HTMLElement>('.rd__l')) {
        const ink = l.querySelector<HTMLElement>('.rd__ink')!
        const a = l.querySelector<HTMLElement>('.rd__a')!
        const b = l.querySelector<HTMLElement>('.rd__b')
        l.style.setProperty('--fit', String(a.offsetWidth / Math.max(1, ink.offsetWidth)))
        if (b) {
          l.style.setProperty('--wa', `${a.offsetWidth}px`)
          l.style.setProperty('--wb', `${b.offsetWidth}px`)
        }
      }
    })
    const sweep = (built.n - 1) * 32 + 380
    let t = 0
    const open = (on: boolean) => {
      clearTimeout(t)
      if (on) {
        rd.classList.add('is-open')
        rd.setAttribute('aria-label', to)
        t = window.setTimeout(() => rd.classList.add('is-turned'), rd.classList.contains('is-turned') ? 0 : sweep)
      } else {
        const turned = rd.classList.contains('is-turned')
        rd.classList.remove('is-turned')
        rd.setAttribute('aria-label', 'redacted; reveal it')
        t = window.setTimeout(() => rd.classList.remove('is-open'), turned ? 420 : 0)
      }
    }
    // mouse: reveal on hover; touch: toggle on tap
    rd.addEventListener('pointerenter', (e) => e.pointerType === 'mouse' && open(true))
    rd.addEventListener('pointerleave', (e) => e.pointerType === 'mouse' && open(false))
    rd.addEventListener('focus', () => open(true))
    rd.addEventListener('blur', () => open(false))
    rd.addEventListener('click', (e) => {
      if ((e as PointerEvent).pointerType === 'mouse') return
      open(!rd.classList.contains('is-open'))
    })
  }
}
