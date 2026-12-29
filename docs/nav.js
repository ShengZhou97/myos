// 滚动时在目录里标出当前章节。
const links = [...document.querySelectorAll('#nav a[href^="#"]:not(.brand)')];
const sections = links.map(a => document.querySelector(a.getAttribute('href')));

function mark() {
  let current = -1;
  sections.forEach((s, i) => { if (s.getBoundingClientRect().top < 140) current = i; });
  // 最后一节可能太短，滚不到顶部。
  if (scrollY > 0 && innerHeight + scrollY >= document.documentElement.scrollHeight - 2) {
    current = links.length - 1;
  }
  links.forEach((a, i) => {
    if (i === current) a.setAttribute('aria-current', 'true');
    else a.removeAttribute('aria-current');
  });
}
addEventListener('scroll', mark, { passive: true });
addEventListener('resize', mark);
mark();
