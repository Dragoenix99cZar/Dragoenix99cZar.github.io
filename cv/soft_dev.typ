#set page(
  paper: "us-legal",
  margin: (x: 0.45in, y: 0.45in),
)

#set text(
  font: "New Computer Modern",
  size: 9pt,
)

#set par(
  justify: false,
  leading: 0.55em,
)

#let link-color = rgb("#2665ec")

#let section(title) = {
  v(8pt)
  text(size: 11pt, weight: "bold")[#title]
  line(length: 100%, stroke: 0.6pt)
  v(3pt)
}

#let job(title, company, dates, body) = {
  text(weight: "bold")[#title]
  h(1fr)
  text(weight: "bold")[#company]
  linebreak()
  text(size: 8.5pt, style: "italic")[#dates]
  v(2pt)
  body
  v(5pt)
}

#let bullet(body) = {
  block(
    above: 2pt,
    below: 4pt,
    breakable: false,
  )[
    #h(8pt)
    • #body
  ]
}

#align(center)[
  #text(size: 20pt, weight: "bold")[AMAN KARN]

  #v(2pt)

  #text(size: 11pt, weight: "bold")[
    Software Developer
  ]

  #v(2pt)

  #text(size: 8.5pt)[
    C\# · C++ · Python · Rust/WASM · Software Architecture · APIs & Data Pipelines · Performance Optimization
  ]

  #v(3pt)

  #text(fill: link-color, size: 8pt)[
    ak99.professional\@gmail.com
    ·
    (+977) 984-0098392
    ·
    #link("https://linkedin.com/in/aman-karn-c99zar")[linkedin.com/in/aman-karn-c99zar]
    ·
    #link("https://github.com/Dragoenix99cZar")[github.com/Dragoenix99cZar]
    ·
    #link("https://dragoenix99czar.github.io/")[dragoenix99czar.github.io]
  ]

  #v(2pt)

  #text(size: 8pt)[
    *Showreels:*
    #text(fill: link-color)[
      #link("https://drive.google.com/file/d/1CMe6diSIvcyHNH_Xnu1gr7QtZbVd-Kg3/view")[Brain Games]
      ·
      #link("https://drive.google.com/file/d/1QykkooHNzNZPC3kOEOfgPEPerkC1uni1/view")[Magic Leap One]
    ]
  ]
]

#section("PROFESSIONAL SUMMARY")

Computer Engineer with 6+ years of software development experience building modular applications, data and streaming pipelines, API integrations, and performance-tuned systems across desktop, web/WASM, mobile, and hardware-constrained runtimes. Skilled in C\#, C++, Python, and Rust, with hands-on experience designing scalable architectures, automating validation workflows, and collaborating across engineering, product, and domain teams. Experienced in mentoring developers, supporting hiring, and delivering reliable production software in Agile environments.

#section("CORE COMPETENCIES")

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 5pt,

  [*Software Architecture* \
   Modular, component-driven design \
   State machines · Reusable systems \
   Data-oriented & zero-copy patterns \
   Web API & client-server integration],

  [*Performance & Reliability* \
   Object pooling · Memory budgets \
   Data streaming & high-load testing \
   Profiling & runtime optimization \
   Automated dataset verification],

  [*Engineering Delivery* \
   Technical mentoring · Onboarding \
   Code quality & CI/release workflows \
   Git · Jira · Agile · Cross-team delivery \
   Hiring & technical training],
)

#section("PROFESSIONAL EXPERIENCE")

#job(
  "Software & Gameplay Engineer (Multimedia Developer)",
  "Earth9 Pvt. Ltd./Act3ai (Whitehatengineering Inc.)",
  "Dec 2022 – Nov 2025 · Kathmandu, Nepal",
)[
  #bullet[
    Designed and built modular software features and core application systems in *C\# and C++* (Unity3D and Unreal Engine 5), following production source-control, code-review, and release workflows.
  ]

  #bullet[
    Engineered data processing, mesh generation, and streaming pipelines for real-world satellite and elevation datasets to power large-scale interactive terrain applications.
  ]

  #bullet[
    Integrated client applications with back-end web services and APIs to track user progress, achievements, and social/competitive features.
  ]

  #bullet[
    Mentored engineers and trained new team members—including Growth staff on tooling, rendering workflows, and 3D asset creation in Blender—while contributing to recruitment and onboarding.
  ]

  #bullet[
    Collaborated across engineering, product/Growth, design, and QA teams using Git, Jira, AWS CodeCommit, and CDN deployments to maintain release readiness and code quality.
  ]
]

#job(
  "Software & Application Developer (Unity3D — Junior to Mid)",
  "Paracosma Nepal Pvt. Ltd.",
  "Apr 2019 – Dec 2022 · Kathmandu, Nepal",
)[
  #bullet[
    Developed, maintained, and tested *30+ software applications* in C\# across desktop, mobile, browser/WebAssembly, and specialized hardware platforms from prototype to production.
  ]

  #bullet[
    Built procedural simulation environments for synthetic image-dataset generation (varying lighting, weather, viewpoints, and annotations) for safety-focused ML systems, backed by *Python* scripts for automated dataset validation.
  ]

  #bullet[
    Tuned memory usage, resource loading, and frame-time budgets on resource-constrained devices (including standalone and optical XR hardware) to keep applications responsive.
  ]

  #bullet[
    Engineered multi-mode application logic, state handling, and UI/interaction layers across nine classic board-game applications adapted into 3D and spatial formats.
  ]

  #bullet[
    Co-developed a specialized clinical software application alongside psychiatrists, medical staff, designers, and engineers, focusing on usability, session workflows, and runtime stability for non-technical users.
  ]

  #bullet[
    Built real-time video/camera processing effects and interactive overlays for conferencing platforms including Zoom and Google Meet.
  ]
]

#job(
  "Software Developer Intern",
  "LeapFrog Technologies Pvt. Ltd.",
  "Sep 2018 – Oct 2018 · Kathmandu, Nepal",
)[
  #bullet[
    Built web interface prototypes using HTML, CSS, JavaScript, and Photoshop within an Agile team using Git, Jira, and Trello.
  ]
]

#section("SELECTED SYSTEMS & PROJECTS")

#text(weight: "bold")[Real-World Terrain & Data Streaming System]
\
C\# · C++ · GIS Data Pipelines · Web API Integration

#bullet[
  Built data ingestion, mesh generation, and streaming pipelines from elevation and satellite datasets alongside a web application for tracking user progression, achievements, and engagement metrics.
]

#v(3pt)

#text(weight: "bold")[Synthetic Dataset Generator & Python Validation Suite]
\
C\# · Python · Procedural Simulation · Automated QA

#bullet[
  Generated annotated synthetic datasets under varied environmental conditions for machine-learning workflows and wrote Python verification scripts to automate quality and integrity checks.
]

#v(3pt)

#text(weight: "bold")[Shared Core Architecture Across Multi-App Family]
\
C\# · Modular Design · Data-Driven Configuration · Optimization

#bullet[
  Consolidated shared logic—timers, seeded random generation, state/scoring flows, and lifecycle handling—across a six-app puzzle family into a reusable, data-driven architecture with iterative performance tuning.
]

#v(3pt)

#text(weight: "bold")[High-Load Spawner & Object Pooling Benchmark]
\
C\# · Memory Management · Object Pooling · Stress Testing

#bullet[
  Implemented a dynamic object-pooling and spawning system to profile memory allocation and execution cost under high entity loads.
]

#v(3pt)

#text(weight: "bold")[Algorithms & Simulation Prototypes (AI, Pathfinding & WASM)]
\
Rust / WebAssembly · C\# · Pathfinding · Simulation Logic

#bullet[
  Implemented grid pathfinding (including a Rust/WebAssembly module), spatial line-of-sight and state logic, and parametric simulation mechanics.
]

#section("TECHNICAL SKILLS")

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 5pt,

  [
    *Languages* \
    C\# (Async, LINQ) · C++ · C \
    Rust · Python \
    JavaScript · Go · Java \
    PowerShell · FFmpeg scripting
  ],

  [
    *Architecture & Data* \
    Modular & component design \
    State machines · Data-driven configs \
    Object pooling · Streaming pipelines \
    Zero-copy & memory-conscious design
  ],

  [
    *Frameworks & Engines* \
    Unity3D · Unreal Engine 5 \
    Web API Integration \
    Progressive Web Apps \
    WebAssembly (WASM) \
    Blender · Procedural Generation
  ],

  [
    *Developer Tools & Cloud* \
    Git · GitHub · GitLab \
    AWS CodeCommit · CDN \
    Jira · Confluence · Trello \
    Automated validation scripting \
    Performance profiling
  ],

  [
    *Platforms & Runtimes* \
    Desktop (PC) · Mobile · Web/WASM \
    VR / AR / MR (Quest, Rift, Go) \
    Magic Leap One · HoloLens One \
    Video conferencing integrations
  ],

  [
    *Leadership & Process* \
    Technical mentoring \
    Developer onboarding & training \
    Hiring & interview support \
    Cross-functional & QA collaboration \
    Agile software delivery
  ],
)

#section("EDUCATION")

#text(weight: "bold")[Bachelor's Degree in Computer Engineering]
\
Advanced College of Engineering and Management, Tribhuvan University
\
Graduated January 2019 · Score: First-division

#section("PUBLICATION")

#text(weight: "bold")[Statistic-Based Sentiment Analysis of Social Media Data]

Karn, A., Shrestha, A., Pudasaini, A., Mahara, B., & Jaiswal, A. \
#text(fill: link-color, size: 8.5pt)[
  #link("https://www.researchgate.net/publication/333943106_Statistic-Based_Sentiment_Analysis_of_Social_Media_Data")[_International Research Journal of Innovative Engineering and Technology Vol. 2, 2018, pp. 28–32_]
]
