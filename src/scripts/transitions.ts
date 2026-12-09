/**
 * Page transitions, on every client-side navigation (Astro's router).
 *
 * A curtain (in Base.astro, persisted across pages) rises over the page with
 * the name of where you are going; the new page is swapped in behind it; then
 * the curtain carries on upward and the new page rises into place. Going Back
 * runs the other way: the curtain drops from the top.
 *
 * What makes it feel smooth, beyond the frame rate:
 * - it answers at once: the curtain starts on the click, and the page is
 *   fetched while it moves, so the wait is spent in motion instead of on a
 *   frozen page;
 * - only transform and opacity move, through the Web Animations API, so the
 *   browser runs them on the compositor thread: they keep going even when the
 *   new page's own setup (WebGL, ScrollTrigger, fonts) blocks the main thread;
 * - that setup happens while the curtain is closed: it lifts only once the new
 *   page has run its scripts, painted twice and has its fonts, so the first
 *   frame you see is a finished one and nothing jumps under the reveal;
 * - one curve and one rhythm for everything: the cover and the reveal are the
 *   two halves of one movement, in the same direction, with no stop between;
 * - nothing the reader can do waits on it: Back, a second click, or reduced
 *   motion cancel or skip it cleanly.
 */
import type { TransitionBeforePreparationEvent } from 'astro:transitions/client'

const EASE = 'cubic-bezier(0.76, 0, 0.24, 1)' // in-out: a curtain is moved by hand, not thrown
const EASE_OUT = 'cubic-bezier(0.22, 1, 0.36, 1)'
const COVER = 620
const REVEAL = 760

const reduced = matchMedia('(prefers-reduced-motion: reduce)')

/** what to call each section on the curtain */
const NAMES: Record<string, string> = {
  '': 'lunalgia',
  writing: 'writings',
  work: 'work',
  academics: 'academics',
  media: 'media',
  bookmarks: 'bookmarks',
  about: 'about',
}

const curtain = () => document.querySelector<HTMLElement>('.curtain')

let direction: 'down' | 'up' = 'up'
let covered = false
let running: Animation[] = []
/** bumped by every new cover, so a reveal that has been overtaken leaves the curtain alone */
let gen = 0

const stop = () => {
  running.forEach((a) => a.cancel())
  running = []
}

/** run animations and keep their end state as inline style, so nothing depends on a fill */
const play = (el: Element, frames: Keyframe[], opts: KeyframeAnimationOptions) => {
  const a = el.animate(frames, { fill: 'both', ...opts })
  running.push(a)
  return a.finished.then(
    () => {
      try {
        a.commitStyles()
      } catch {}
      a.cancel()
    },
    () => {},
  )
}

const label = (to: URL, back: boolean) => {
  const [section = '', rest] = to.pathname.split('/').filter(Boolean)
  const word = NAMES[section] ?? section.replace(/-/g, ' ')
  const kicker = back ? 'back to' : rest ? 'opening, in' : section ? 'the road to' : 'home, to'
  return { word, kicker }
}

const cover = (to: URL, back: boolean) => {
  const el = curtain()
  if (!el) return Promise.resolve()
  stop()
  gen++
  direction = back ? 'down' : 'up'
  const { word, kicker } = label(to, back)
  el.querySelector('.curtain__word')!.textContent = word
  el.querySelector('.curtain__kicker')!.textContent = kicker
  el.removeAttribute('style')
  el.classList.add('is-on')
  const from = back ? '-100%' : '100%'
  const card = el.querySelector('.curtain__card')!
  const main = document.querySelector('main')
  covered = true
  return Promise.all([
    play(el, [{ transform: `translate3d(0, ${from}, 0)` }, { transform: 'translate3d(0, 0, 0)' }], {
      duration: COVER,
      easing: EASE,
    }),
    // the card inside slides a little less than the curtain, as if seen through a window
    play(card, [{ transform: `translate3d(0, ${back ? -40 : 40}vh, 0)` }, { transform: 'translate3d(0, 0, 0)' }], {
      duration: COVER,
      easing: EASE,
    }),
    main &&
      play(main, [{ transform: 'none', opacity: 1 }, { transform: `translate3d(0, ${back ? 6 : -6}vh, 0)`, opacity: 0.4 }], {
        duration: COVER,
        easing: EASE,
      }),
  ])
}

const nextFrame = () => new Promise<void>((r) => requestAnimationFrame(() => r()))
const within = <T>(p: Promise<T>, ms: number) => Promise.race([p, new Promise<void>((r) => setTimeout(r, ms))])

const reveal = async () => {
  const el = curtain()
  if (!el || !covered) return
  covered = false
  const mine = gen
  // let the new page's own page-load handlers run and paint before anything moves
  await nextFrame()
  await nextFrame()
  await within(document.fonts.ready, 500)
  if (mine !== gen) return
  const main = document.querySelector('main')
  const card = el.querySelector('.curtain__card')!
  const to = direction === 'up' ? '-100%' : '100%'
  stop()
  await Promise.all([
    play(el, [{ transform: 'translate3d(0, 0, 0)' }, { transform: `translate3d(0, ${to}, 0)` }], {
      duration: REVEAL,
      easing: EASE,
    }),
    play(card, [{ transform: 'translate3d(0, 0, 0)' }, { transform: `translate3d(0, ${direction === 'up' ? -30 : 30}vh, 0)` }], {
      duration: REVEAL,
      easing: EASE,
    }),
    main &&
      play(
        main,
        [
          { transform: `translate3d(0, ${direction === 'up' ? 10 : -10}vh, 0)`, opacity: 0 },
          { transform: 'none', opacity: 1 },
        ],
        { duration: REVEAL + 200, delay: 90, easing: EASE_OUT },
      ),
  ])
  if (mine !== gen) return
  // leave nothing behind: a transform on <main> would trap position: fixed children
  main?.removeAttribute('style')
  el.classList.remove('is-on')
  el.removeAttribute('style')
}

document.addEventListener('astro:before-preparation', (ev) => {
  const e = ev as TransitionBeforePreparationEvent
  if (reduced.matches || !curtain()) return
  const moving = cover(e.to, e.direction === 'back')
  const load = e.loader
  // swap only once the page is here and the curtain is closed
  e.loader = async () => {
    await Promise.all([load(), moving])
  }
})

document.addEventListener('astro:page-load', () => {
  reveal()
})
