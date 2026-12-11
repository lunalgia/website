/**
 * The initial: the first letter of an opening paragraph, as Duffner's ornamented capital
 * (two layers drawn from data-l in CSS, src/styles/initials.css); the letter itself stays
 * in the text for screen readers and copying. The rest of the first line goes into small
 * capitals through .has-initial, as a lettrine.
 *
 * The font has A–Z only, so a paragraph opening on another letter keeps its plain
 * first-letter style. An opening quote mark stays with the text; the initial takes the
 * letter after it.
 */
export const setInitial = (first: HTMLElement | null | undefined) => {
  if (!first || first.classList.contains('has-initial')) return
  const walker = document.createTreeWalker(first, NodeFilter.SHOW_TEXT)
  let node: Text | null
  while ((node = walker.nextNode() as Text | null) && !node.data.trim());
  const m = node?.data.match(/^(\s*[“‘"'(]?)(\p{L})/u)
  const L = m?.[2].normalize('NFD')[0].toUpperCase()
  if (!node || !m || !L || !/[A-Z]/.test(L)) return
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
