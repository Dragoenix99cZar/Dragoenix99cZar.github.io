#set page(
  paper: "a4",
  margin: (x: 1.5cm, y: 1.75cm),
)

#set text(
  font: "Liberation Sans",
  size: 10.5pt,
  fill: rgb("#222222"),
  spacing: 120%,
)

#let primary-color = rgb("#1a365d") // Deep Navy
#let secondary-color = rgb("#4a5568") // Slate Gray
#let accent-color = rgb("#2b6cb0") // Muted Blue

// Header
#align(center)[
  #text(size: 20pt, weight: "bold", fill: primary-color)[Aman Karn] \
  #v(2pt)
  #text(size: 11pt, weight: "medium", fill: accent-color)[Software Developer] \
  #text(size: 9.5pt, fill: secondary-color)[C\# | C++ | Python | Rust/WASM | Software Architecture | Data & API Pipelines] \
  #v(6pt)
  #text(size: 9pt, fill: secondary-color)[
    Kathmandu, Nepal #text(fill: rgb("#cbd5e0"))[|] (+977) 984-009-8392 \
    #link("mailto:ak99.professional@gmail.com")[ak99.professional\@gmail.com] #text(fill: rgb("#cbd5e0"))[|] #link("https://linkedin.com/in/aman-karn-c99zar")[linkedin.com/in/aman-karn-c99zar] #text(fill: rgb("#cbd5e0"))[|] #link("https://dragoenix99czar.github.io/")[dragoenix99czar.github.io]
  ]
]

#v(8pt)
#line(length: 100%, stroke: 0.8pt + primary-color)
#v(12pt)

// Date & Recipient Block
#grid(
  columns: (1fr, 1fr),
  align(left)[
    #text(weight: "bold")[Hiring Team / Selection Committee] \
    #text(fill: secondary-color)[Software Developer]
  ],
  align(right)[
    #text(fill: secondary-color)[#datetime.today().display("[Month repr:long] [Day], [Year]")]
  ]
)

#v(16pt)

Dear Hiring Manager,

I am writing to express my interest in the *Software Developer* role at your organization. With over 6 years of software development experience across C\#, C++, Python, and Rust/WebAssembly; alongside hands-on application work in Unity3D and Unreal Engine 5. I bring modular architecture skills, practical problem-solving, and collaborative engineering experience to production software teams.

Throughout my career, I have built, maintained, and shipped more than 30 software applications across desktop, mobile, browser/WebAssembly, and specialized hardware environments. My work centers on maintainable software design, data and streaming pipelines, performance tuning, and reliable release workflows. Key highlights include:

- *Data & Streaming Pipelines:* Built real-world terrain and building mesh generation and streaming pipelines from elevation and satellite datasets, paired with web API integrations to track user progress, achievements, and engagement.
- *Automation & ML Dataset Verification:* Developed procedural simulation environments for synthetic image-dataset generation and wrote Python verification scripts to automate dataset quality and integrity checks.
- *Modular Systems & Optimization:* Consolidated shared state, configuration, and lifecycle logic into reusable architectures, tuned memory and frame-time budgets across constrained platforms, and explored algorithms and WebAssembly/Rust implementations.
- *Mentoring & Delivery Workflows:* Supported hiring, onboarding, and technical training—including instructing team members on Unreal Engine 5 rendering and Blender 3D asset workflows; while collaborating across engineering, product/Growth, design, and QA using Git, Jira, AWS CodeCommit, and CDN pipelines.

Following graduate coursework in Electrical and Computer Engineering at the University of Windsor (Canada), where I completed my initial term before stepping down for personal health reasons, I returned to Nepal to focus on my health and continue building software. Alongside core software engineering, I have expanded my toolkit across web development, UI/UX workflows, simulation, and media tooling.

What draws me to this role is the chance to build dependable, well-structured software and contribute to a collaborative engineering team. Whether designing modular systems, integrating APIs and data workflows, or improving runtime performance, I value clear code and practical delivery.

Thank you for your time and consideration. I would welcome the opportunity to discuss how my software engineering background aligns with your team's goals.

#v(12pt)

Sincerely,

#v(8pt)
*Aman Karn*
