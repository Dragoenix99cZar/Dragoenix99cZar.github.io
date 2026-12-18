import init, {
  wasm_today_bs,
  wasm_get_month_grid,
  wasm_bs_to_ad,
} from "./bs_cal_wasm.js";

let wasmReady = null;
function ensureWasm() {
  if (!wasmReady) wasmReady = init();
  return wasmReady;
}

class BsCalendar extends HTMLElement {
  static get observedAttributes() {
    return ["year", "month"];
  }

  constructor() {
    super();
    this.attachShadow({ mode: "open" });
    this.year = null;
    this.month = null;
    this.selectedBs = null;
    this.isReady = false;
  }

  async connectedCallback() {
    await ensureWasm();
    const today = wasm_today_bs();
    this.year = Number(this.getAttribute("year")) || today.bs_year;
    this.month = Number(this.getAttribute("month")) || today.bs_month;
    this.isReady = true;
    this.render();
  }

  attributeChangedCallback(name, oldVal, newVal) {
    if (!this.isReady || oldVal === newVal) return;
    if (name === "year") this.year = Number(newVal);
    if (name === "month") this.month = Number(newVal);
    this.render();
  }

  prevMonth() {
    if (this.month === 1) {
      this.year -= 1;
      this.month = 12;
    } else {
      this.month -= 1;
    }
    this.render();
  }

  nextMonth() {
    if (this.month === 12) {
      this.year += 1;
      this.month = 1;
    } else {
      this.month += 1;
    }
    this.render();
  }

  jumpToInput(raw) {
    const clean = raw.trim();
    const match = clean.match(/^(\d{1,4})\s*[-/\s]\s*(\d{1,4})$/);
    if (!match) {
      this.render();
      return;
    }

    let first = Number(match[1]);
    let second = Number(match[2]);
    let targetMonth, targetYear;

    // Support both "8-2083" (M-YYYY) and "2083-8" (YYYY-M)
    if (first >= 1970 && first <= 2100 && second >= 1 && second <= 12) {
      targetYear = first;
      targetMonth = second;
    } else if (second >= 1970 && second <= 2100 && first >= 1 && first <= 12) {
      targetMonth = first;
      targetYear = second;
    } else {
      const input = this.shadowRoot.getElementById("month-jump");
      if (input) input.classList.add("invalid");
      return;
    }

    this.year = targetYear;
    this.month = targetMonth;
    this.render();
  }


  selectDate(bsDay) {
    const info = wasm_bs_to_ad(this.year, this.month, bsDay);
    this.selectedBs = info.bs;
    this.render();

    this.dispatchEvent(
      new CustomEvent("date-select", {
        detail: info,
        bubbles: true,
        composed: true,
      })
    );
  }

  render() {
    const grid = wasm_get_month_grid(this.year, this.month);

    const emptyCells = Array(grid.start_weekday)
      .fill(`<div class="empty"></div>`)
      .join("");

    const dayCells = grid.days
      .map((d) => {
        const bsStr = `${grid.bs_year}-${String(grid.bs_month).padStart(2, "0")}-${String(d.bs_day).padStart(2, "0")}`;
        const classes = [
          "cell",
          d.is_today ? "today" : "",
          d.weekday === 6 ? "sat" : "",
          this.selectedBs === bsStr ? "selected" : "",
        ]
          .filter(Boolean)
          .join(" ");

        return `
          <button type="button" class="${classes}" data-day="${d.bs_day}" title="${d.ad_date}">
            <span class="bs">${d.bs_day}</span>
            <small class="ad">${d.ad_day}</small>
          </button>
        `;
      })
      .join("");

    this.shadowRoot.innerHTML = `
      <style>
        :host {
          display: block;
          width: var(--bs-width, 340px);
          max-width: 100%;
          container-type: inline-size;
          font-family: var(--bs-font, system-ui, -apple-system, sans-serif);
          box-sizing: border-box;
          user-select: none;
        }

        .card {
          background: var(--bs-bg, #ffffff);
          border: 1px solid var(--bs-border, #e2e8f0);
          border-radius: 3.5cqw;
          padding: 4.5cqw;
          box-shadow: var(--bs-shadow, 0 2px 10px rgba(0, 0, 0, 0.06));
          box-sizing: border-box;
        }

        .header {
          display: flex;
          justify-content: space-between;
          align-items: center;
          gap: 2cqw;
          margin-bottom: 4cqw;
        }

        .month-input {
          flex: 1;
          min-width: 0;
          width: 100%;
          text-align: center;
          background: transparent;
          color: var(--bs-text, #0f172a);
          border: 1px solid transparent;
          border-radius: 2cqw;
          padding: 1cqw 1.5cqw;
          font-family: inherit;
          font-weight: 600;
          font-size: clamp(0.85rem, 5.2cqw, 1.5rem);
          outline: none;
          transition: background 0.15s, border-color 0.15s;
        }

        .month-input:hover {
          background: var(--bs-btn-bg, #f8fafc);
          border-color: var(--bs-border, #cbd5e1);
        }

        .month-input:focus {
          background: var(--bs-btn-bg, #f8fafc);
          border-color: var(--bs-accent, #2563eb);
        }

        .month-input.invalid {
          border-color: #ef4444;
        }

        .nav-btn {
          background: var(--bs-btn-bg, #f8fafc);
          color: var(--bs-text, #0f172a);
          border: 1px solid var(--bs-border, #cbd5e1);
          border-radius: 2cqw;
          width: 9.5cqw;
          height: 9.5cqw;
          min-width: 24px;
          min-height: 24px;
          display: inline-flex;
          align-items: center;
          justify-content: center;
          cursor: pointer;
          font-size: clamp(0.75rem, 4.2cqw, 1.2rem);
          font-weight: 700;
          padding: 0;
        }

        .nav-btn:hover {
          background: var(--bs-btn-hover, #e2e8f0);
        }

        .grid {
          display: grid;
          grid-template-columns: repeat(7, 1fr);
          gap: 1.8cqw;
          text-align: center;
        }

        .dow {
          font-size: clamp(0.65rem, 3.6cqw, 1rem);
          color: var(--bs-muted, #64748b);
          font-weight: 600;
          padding-bottom: 1.5cqw;
        }

        .cell {
          aspect-ratio: 1 / 1.05;
          background: var(--bs-cell-bg, #ffffff);
          border: 1px solid var(--bs-cell-border, #f1f5f9);
          border-radius: 2.2cqw;
          padding: 0.5cqw;
          cursor: pointer;
          display: flex;
          flex-direction: column;
          align-items: center;
          justify-content: center;
          transition: background 0.12s, border-color 0.12s;
        }

        .cell:hover {
          background: var(--bs-cell-hover, #f8fafc);
          border-color: var(--bs-border, #cbd5e1);
        }

        .cell .bs {
          font-size: clamp(0.75rem, 4.6cqw, 1.35rem);
          font-weight: 500;
          line-height: 1.1;
          color: var(--bs-text, #0f172a);
        }

        .cell .ad {
          font-size: clamp(0.55rem, 3.1cqw, 0.9rem);
          line-height: 1.1;
          color: var(--bs-muted, #94a3b8);
          margin-top: 0.8cqw;
        }

        .cell.sat .bs {
          color: var(--bs-sat, #c62828);
        }

        .cell.today {
          background: var(--bs-today-bg, #111111);
          border-color: var(--bs-today-bg, #111111);
        }

        .cell.today .bs {
          color: var(--bs-today-text, #ffffff);
          font-weight: 700;
        }

        .cell.today.sat .bs {
          color: var(--bs-today-sat, #ef5350);
        }

        .cell.today .ad {
          color: var(--bs-today-sub, #cbd5e1);
        }

        .cell.selected:not(.today) {
          border-color: var(--bs-accent, #2563eb);
          background: var(--bs-selected-bg, #eff6ff);
        }

        .cell.selected:not(.today) .bs {
          color: var(--bs-selected-text, var(--bs-text, #0f172a));
          font-weight: 700;
        }

        .cell.selected:not(.today).sat .bs {
          color: var(--bs-sat, #c62828);
        }

        .cell.selected:not(.today) .ad {
          color: var(--bs-selected-sub, var(--bs-muted, #64748b));
        }
      </style>

      <div class="card">
        <div class="header">
          <button type="button" class="nav-btn" id="prev" aria-label="Previous Month">&#9664;</button>
          <input
            type="text"
            id="month-jump"
            class="month-input"
            value="${grid.month_name} ${grid.bs_year} ✏️"
            aria-label="Jump to month and year (M-YYYY)"
            title="Click to type M-YYYY (e.g. 8-2083) and press Enter"
          />
          <button type="button" class="nav-btn" id="next" aria-label="Next Month">&#9654;</button>
        </div>
        <div class="grid">
          <div class="dow">Su</div><div class="dow">Mo</div><div class="dow">Tu</div>
          <div class="dow">We</div><div class="dow">Th</div><div class="dow">Fr</div>
          <div class="dow">Sa</div>
          ${emptyCells}${dayCells}
        </div>
      </div>
    `;

    this.shadowRoot.getElementById("prev").onclick = () => this.prevMonth();
    this.shadowRoot.getElementById("next").onclick = () => this.nextMonth();
    this.shadowRoot.querySelectorAll(".cell").forEach((btn) => {
      btn.onclick = () => this.selectDate(Number(btn.dataset.day));
    });

    const monthInput = this.shadowRoot.getElementById("month-jump");

    monthInput.onfocus = () => {
      monthInput.classList.remove("invalid");
      monthInput.value = `${this.month}-${this.year}`;
      monthInput.select();
    };

    monthInput.onkeydown = (e) => {
      if (e.key === "Enter") {
        e.preventDefault();
        monthInput.blur();
      } else if (e.key === "Escape") {
        this.render();
      }
    };

    monthInput.onblur = () => {
      this.jumpToInput(monthInput.value);
    };

  }
}

customElements.define("bs-calendar", BsCalendar);
