/**
 * Knuth–Plass line breaking for the running text of posts (tex-linebreak, with
 * TeX's US English hyphenation patterns): each paragraph is broken as a whole,
 * minimising uneven spacing, instead of line by line as browsers do.
 *
 * Applied to the post's own paragraphs only, and not to:
 * - the opening paragraph, whose floated initial the algorithm cannot see, and the
 *   first paragraph of each part: their first lines are in small capitals, which it
 *   cannot measure either;
 * - paragraphs holding maths, images or code, which are not runs of text.
 * Re-run when the column's width changes (the result is fixed line breaks);
 * undone for printing, where the page width is different. Without JS, the
 * browser's own justification and hyphenation stay in place.
 */
import enUs from 'hyphenation.en-us'
import { createHyphenator, justifyContent, unjustifyContent } from 'tex-linebreak'

const hyphenate = createHyphenator(enUs)

const setup = (text: HTMLElement) => {
  let timer = 0
  const paras = [...text.querySelectorAll<HTMLElement>(':scope > p')].filter(
    (p, i) =>
      i > 0 && !p.previousElementSibling?.matches('h2') && !p.querySelector('math, img, code, svg, br'), // a paragraph with set line breaks (verse) keeps them
  )
  // the algorithm gives every line the full width, so an indented paragraph's indent
  // goes in as a box of its own: an inline-block it measures like a word
  const indent = (p: HTMLElement) => {
    const w = parseFloat(getComputedStyle(p).textIndent)
    if (!w) return
    const s = document.createElement('span')
    s.className = 'kp-indent'
    s.style.cssText = `display:inline-block;width:${w}px`
    p.prepend(s)
    p.style.textIndent = '0'
  }
  const unindent = (p: HTMLElement) => {
    p.querySelector(':scope > .kp-indent')?.remove()
    p.style.removeProperty('text-indent')
  }
  if (!paras.length) return () => {}

  let width = 0
  // while printing, the layout is left alone: undoing changes the column's height,
  // which the resize watcher would otherwise take as a reason to justify again
  let paused = false
  const run = () => {
    paused = false
    width = text.clientWidth
    paras.forEach((p) => {
      unjustifyContent(p)
      unindent(p)
      indent(p)
    })
    justifyContent(paras, hyphenate)
    paras.forEach((p) => p.classList.add('is-tex'))
  }
  const undo = () => {
    paused = true
    clearTimeout(timer)
    paras.forEach((p) => {
      unjustifyContent(p)
      unindent(p)
      p.classList.remove('is-tex')
      p.style.removeProperty('white-space') // the library leaves its nowrap behind
    })
  }

  const ro = new ResizeObserver(() => {
    if (paused || text.clientWidth === width) return
    clearTimeout(timer)
    timer = window.setTimeout(run, 120)
  })
  document.fonts?.ready.then(() => {
    run()
    ro.observe(text)
  })
  // printing: undo before the browser lays out the paper, whichever way printing
  // starts (the PRINT buttons, Ctrl+P, or a print media change), redo after
  const printing = matchMedia('print')
  const onMedia = (e: MediaQueryListEvent) => (e.matches ? undo() : setTimeout(run, 300))
  const later = () => setTimeout(run, 300)
  printing.addEventListener('change', onMedia)
  addEventListener('beforeprint', undo)
  addEventListener('afterprint', later)
  document.addEventListener('lunalgia:print', undo)
  return () => {
    ro.disconnect()
    clearTimeout(timer)
    printing.removeEventListener('change', onMedia)
    removeEventListener('beforeprint', undo)
    removeEventListener('afterprint', later)
    document.removeEventListener('lunalgia:print', undo)
  }
}

let teardown: (() => void) | null = null
document.addEventListener('astro:page-load', () => {
  teardown?.()
  const text = document.querySelector<HTMLElement>('.ax__text')
  teardown = text ? setup(text) : null
})
