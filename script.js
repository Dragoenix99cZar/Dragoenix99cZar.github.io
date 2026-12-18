// --- 2. Interactive Curl Command Copy Handler ---
const curlBtn = document.getElementById('curlBtn');
const copyToast = document.getElementById('copyToast');

if (curlBtn && copyToast) {
  curlBtn.addEventListener('click', () => {
    const textToCopy = "curl https://dragoenix99czar.github.io/ak";
    navigator.clipboard.writeText(textToCopy).then(() => {
      copyToast.style.display = 'block';
      setTimeout(() => {
        copyToast.style.display = 'none';
      }, 2000);
    }).catch(() => {
      prompt("Copy to clipboard:", textToCopy);
    });
  });
}

// --- 3. BibTeX Copy Handler ---
const copyBibBtn = document.getElementById('copyBibBtn');
const bibtexText = document.getElementById('bibtexText');

if (copyBibBtn && bibtexText) {
  copyBibBtn.addEventListener('click', () => {
    navigator.clipboard.writeText(bibtexText.textContent).then(() => {
      const original = copyBibBtn.textContent;
      copyBibBtn.textContent = "COPIED!";
      setTimeout(() => copyBibBtn.textContent = original, 1800);
    });
  });
}

// --- 4. Experiments Filtering & Search Logic ---
const expSearchInput = document.getElementById('expSearchInput');
const expPills = document.querySelectorAll('#expPills .pill-btn');
const expCards = document.querySelectorAll('.exp-card');
const expEmptyState = document.getElementById('expEmptyState');

let currentExpCategory = 'all';
let expSearchQuery = '';

function filterExperiments() {
  let matchCount = 0;

  expCards.forEach(card => {
    const category = card.dataset.category || '';
    const tags = (card.dataset.tags || '').toLowerCase();
    const title = (card.querySelector('.exp-card-title')?.textContent || '').toLowerCase();
    const desc = (card.querySelector('.exp-card-desc')?.textContent || '').toLowerCase();

    const categoryMatch = currentExpCategory === 'all' || category.includes(currentExpCategory);
    const searchMatch = !expSearchQuery ||
      title.includes(expSearchQuery) ||
      desc.includes(expSearchQuery) ||
      tags.includes(expSearchQuery);

    if (categoryMatch && searchMatch) {
      card.style.display = 'flex';
      matchCount++;
    } else {
      card.style.display = 'none';
    }
  });

  if (expEmptyState) {
    expEmptyState.style.display = matchCount === 0 ? 'block' : 'none';
  }
}

if (expPills) {
  expPills.forEach(pill => {
    pill.addEventListener('click', () => {
      expPills.forEach(p => p.classList.remove('active'));
      pill.classList.add('active');
      currentExpCategory = pill.dataset.filter;
      filterExperiments();
    });
  });
}

if (expSearchInput) {
  expSearchInput.addEventListener('input', (e) => {
    expSearchQuery = e.target.value.trim().toLowerCase();
    filterExperiments();
  });
}

// --- 5. Floating Bikram Sambat Calendar HUD ---
const toggleBtn = document.getElementById("bs-hud-toggle");
const panel = document.getElementById("bs-hud-panel");
const cal = document.getElementById("portfolio-bs-cal");
const statusEl = document.getElementById("bs-hud-status");

if (toggleBtn && panel) {
  toggleBtn.addEventListener("click", () => {
    const isOpen = panel.classList.toggle("open");
    toggleBtn.setAttribute("aria-expanded", String(isOpen));
  });
}

if (cal && statusEl) {
  cal.addEventListener("date-select", (e) => {
    const { bs, ad, weekday } = e.detail;
    statusEl.textContent = `${bs} B.S. → ${ad} (${weekday.slice(0, 3)})`;
  });
}
