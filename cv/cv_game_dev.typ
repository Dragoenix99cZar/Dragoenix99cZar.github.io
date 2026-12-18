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
    Senior Unity3D Developer
  ]

  #v(2pt)

  #text(size: 8.5pt)[
    Unity3D · C\# · Gameplay Architecture · Performance Optimization · XR · Unreal Engine 5 · Rust/WASM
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

Senior Game and Software Engineer with 6+ years of professional experience and 5+ years of deep Unity3D and C\# work, having shipped and contributed to *30+ interactive applications* across PC, mobile, standalone VR/AR headsets, and browser runtimes. Strong in component-driven modular architecture, state machines, object-pooling memory management, performance-budgeted gameplay systems, and automated 3D/GenAI production pipelines. Experienced in making architectural decisions for production codebases, collaborating across multi-disciplinary teams (Growth, Art, Sound, UI, QA, and clinical stakeholders), and mentoring developers through onboarding, training, and recruitment support. Complemented by Unreal Engine 5 (C++/Blueprints) production work and low-level systems study in C++ and Rust/WebAssembly, which informs a performance-first approach to game code.

#section("CORE COMPETENCIES")

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 5pt,

  [*Architecture & Systems* \
   Modular, component-driven design \
   State machines · ScriptableObject workflows \
   Scalable gameplay loops · Reusable systems],

  [*Performance & Optimization* \
   Object pooling · Memory budgets \
   Frame-rate optimization on mobile VR \
   Entity-count stress testing · Profiling],

  [*Leadership & Delivery* \
   Technical mentoring · Onboarding \
   Code quality in production pipelines \
   Git · Jira · Agile · Cross-team & QA collaboration],
)

#section("PROFESSIONAL EXPERIENCE")

#job(
  "Multimedia Developer (Senior Gameplay Engineer)",
  "Earth9 Pvt. Ltd./Act3ai (Whitehatengineering Inc.)",
  "Dec 2022 – Nov 2025 · Kathmandu, Nepal",
)[
  #bullet[
    Engineered an end-to-end automated 3D and generative AI video production pipeline in *Python 3.11* (Pydantic v2 payload validation, `bpy` Cycles/EEVEE & Sequencer automation, FFmpeg/Kdenlive compositing, and Google GenAI / FAL.ai / ComfyUI / NVIDIA Audio2Face workflows).
  ]

  #bullet[
    Designed and built modular software features and core application systems in *C\# and C++* (Unity3D and Unreal Engine 5), following production source-control, code-review, and release workflows.
  ]

  #bullet[
    Built async orchestration, service, and delivery layers using `asyncio`, `aiohttp`, `aiosqlite`, `ThreadPoolExecutor`, `asyncio.Semaphore`, FastAPI/Uvicorn, gRPC/protobuf stubs, JWT/multipart clients, `tenacity` retries, Invoke/Poetry tooling, and S3 multipart uploads (`boto3` / `TransferConfig`) with CloudFront and API telemetry callbacks.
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
  "Unity3D Game Developer — Junior to Mid",
  "Paracosma Nepal Pvt. Ltd.",
  "Apr 2019 – Dec 2022 · Kathmandu, Nepal",
)[
  #bullet[
    Developed, maintained, and tested *30+ 2D, 3D, AR, and VR applications* in Unity3D and C\#, from prototype through release.
  ]

  #bullet[
    Re-engineered nine classic board games (Snakes and Ladders, Tic-Tac-Toe, Jenga, Bingo, Call Break, Gin Rummy, Ludo, Mancala, and Backgammon) into 3D and VR experiences with adapted mechanics, spatial UI, and custom interactions.
  ]

  #bullet[
    Optimized frame rates and memory budgets across Oculus Go, Rift, Quest 1 and 2, Magic Leap One, and HoloLens One, including hand-tracked interaction on standalone hardware.
  ]

  #bullet[
    Co-developed a VR psycho-education and therapy application with psychiatrists, medical personnel, artists, and programmers, building sessions and environments for social interaction challenges with iterative UX and stability testing.
  ]

  #bullet[
    Built procedural Unity environments for synthetic image-dataset generation (dynamic weather, camera variation, ground-truth annotation) for safety-related machine-learning clients, paired with Python scripts for automated dataset verification.
  ]

  #bullet[
    Developed real-time 3D camera filters and interactive stickers for video-conferencing platforms including Zoom and Google Meet.
  ]
]

#job(
  "Software Developer Intern",
  "LeapFrog Technologies Pvt. Ltd.",
  "Sep 2018 – Oct 2018 · Kathmandu, Nepal",
)[
  #bullet[
    Built web interface prototypes using HTML, CSS, JavaScript, and Photoshop in an Agile team using Git, Jira, and Trello.
  ]
]

#section("SELECTED SYSTEMS & PROJECTS")

#text(weight: "bold")[Real-World Terrain Sandbox]
\
Unity3D · Unreal Engine 5 · C\# · Satellite GIS · Web API Integration

#bullet[
  Built terrain and building mesh generation and streaming pipelines from real-world elevation and satellite datasets, paired with a web application for tracking player progress, achievements, and social/competitive elements.
]

#v(3pt)

#text(weight: "bold")[XR Board Game Suite]
\
Unity3D · C\# · VR · Spatial UX · Multi-Platform

#bullet[
  Converted nine classic 2D board games into 3D and VR experiences across standalone and optical XR platforms with shared interaction and UI systems, tuned for runtime performance on each target.
]

#v(3pt)

#text(weight: "bold")[Shared Architecture for a Family of Unity Puzzle Games]
\
Unity3D · C\# · ScriptableObjects · Modular Design

#bullet[
  Working on consolidating duplicated logic (game modes, timers, seeded PRNG, shuffling, scoring, game-end flow) across a six-game memory and puzzle family into a shared, ScriptableObject-driven architecture, with step-by-step optimization.
]

#v(3pt)

#text(weight: "bold")[Wave Spawner & Object Pooling Stress Test]
\
Gameplay Architecture · Object Pooling · Performance

#bullet[
  Built enemy-wave spawning architecture with dynamic object pooling to evaluate behavior and cost at high entity counts.
]

#v(3pt)

#text(weight: "bold")[Game AI & Mechanics Prototypes]
\
Perception · Pathfinding · FPS Mechanics

#bullet[
  Implemented line-of-sight cone detection, enemy perception states, cover obstruction, raycast shooting with parametric recoil, and grid-based pathfinding including a Rust/WASM implementation.
]

#section("TECHNICAL SKILLS")

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 5pt,

  [
    *Unity & Engines* \
    Unity3D (5+ years) \
    C\# (Async, LINQ, Unity API) \
    Unreal Engine 5 (C++/Blueprints) \
    Blender (`bpy` Cycles/EEVEE) \
    Procedural Generation
  ],

  [
    *Architecture & Async* \
    Component-driven design \
    State machines · ScriptableObjects \
    Object pooling · Zero-copy patterns \
    Python 3.11 (`asyncio`, `aiohttp`, `aiosqlite`) \
    Pydantic v2 · FastAPI · gRPC
  ],

  [
    *Languages & Media* \
    C\# · C++ · C · Rust · Python \
    JavaScript · Go · Java · PowerShell \
    FFmpeg / ffprobe · Kdenlive \
    Google GenAI · FAL.ai \
    ComfyUI · NVIDIA Audio2Face
  ],

  [
    *XR & Platforms* \
    VR / AR / MR \
    Quest 1/2 · Rift · Oculus Go \
    Magic Leap One · HoloLens One \
    PC · Mobile · Browser (WebAssembly)
  ],

  [
    *Tools & Cloud* \
    Git · GitHub · GitLab \
    AWS S3 (`boto3` multipart) · CloudFront \
    AWS CodeCommit · `tenacity` · Invoke/Poetry \
    Jira · Confluence · Trello
  ],

  [
    *Leadership* \
    Technical mentoring \
    Developer onboarding & training \
    Recruitment support \
    Cross-team (Growth, Art, Sound, UI, QA) \
    Agile delivery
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
