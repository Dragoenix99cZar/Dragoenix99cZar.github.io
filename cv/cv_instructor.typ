#set page(
  paper: "a4",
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
    Teaching Assistant / Lab Instructor
  ]

  #v(2pt)

  #text(size: 8.5pt)[
    Computer Engineering · C\# · C++ · Python · Rust/WASM · Practical Lab Guidance · Mentoring & Technical Training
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
]

#section("PROFESSIONAL SUMMARY")

Computer Engineer (First-Division B.E.) with 6+ years of hands-on software engineering experience and a published research background, seeking a Teaching Assistant or Lab Instructor role. Experienced in breaking down complex technical concepts, leading practical onboarding and training sessions, guiding team members through real-world projects, and maintaining structured, reliable development workflows across C\#, C++, Python, Rust/WebAssembly, automated 3D/AI pipelines, and interactive systems. Eager to support faculty, lead lab and practical sessions, assist students with assignments and projects, and foster an engaging, disciplined learning environment.

#section("CORE COMPETENCIES")

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 5pt,

  [*Instruction & Lab Support* \
   Hands-on lab demonstrations \
   Practical project & assignment guidance \
   Step-by-step technical walkthroughs \
   Student support & evaluation readiness],

  [*Core CS & Programming* \
   C\# · C++ · C · Python · Rust/WASM \
   Algorithms, data structures & pathfinding \
   Async workflows, APIs & state machines \
   Simulation & data-processing pipelines],

  [*Mentoring & Lab Operations* \
   Developer onboarding & training \
   Code quality, debugging & testing habits \
   Environment, tool & workflow setup \
   Cross-disciplinary & team collaboration],
)

#section("PROFESSIONAL EXPERIENCE")

#job(
  "Software & Gameplay Engineer (Multimedia Developer)",
  "Earth9 Pvt. Ltd./Act3ai (Whitehatengineering Inc.)",
  "Dec 2022 – Nov 2025 · Kathmandu, Nepal",
)[
  #bullet[
    Engineered an end-to-end automated 3D and generative AI video production pipeline in *Python 3.11* (Pydantic v2 payload validation, `bpy` Cycles/EEVEE & Sequencer automation, FFmpeg/Kdenlive compositing, and Google GenAI / FAL.ai / ComfyUI / NVIDIA Audio2Face workflows).
  ]

  #bullet[
    Built async orchestration, service, and delivery layers using `asyncio`, `aiohttp`, `aiosqlite`, `ThreadPoolExecutor`, `asyncio.Semaphore`, FastAPI/Uvicorn, gRPC/protobuf stubs, JWT/multipart clients, `tenacity` retries, Invoke/Poetry tooling, and S3 multipart uploads (`boto3` / `TransferConfig`) with CloudFront and API telemetry callbacks.
  ]

  #bullet[
    Mentored developers and led hands-on onboarding and training sessions—including instructing Growth team members on Unreal Engine 5 rendering workflows and 3D environment prop creation in Blender—while supporting technical hiring.
  ]

  #bullet[
    Designed and implemented modular software systems and interactive features in C\# and C++ (Unity3D and Unreal Engine 5), establishing clear patterns and workflows that new and existing team members could follow.
  ]

  #bullet[
    Engineered terrain mesh generation and data-streaming pipelines from satellite and elevation datasets, alongside web API integrations for tracking user progress and achievements.
  ]

  #bullet[
    Worked closely with multi-disciplinary teams (Growth, Art, Sound, UI, and QA) using Git, Jira, AWS CodeCommit, and CDN workflows to maintain clean codebases, structured reviews, and dependable builds.
  ]
]

#job(
  "Software Developer (Unity3D — Junior to Mid)",
  "Paracosma Nepal Pvt. Ltd.",
  "Apr 2019 – Dec 2022 · Kathmandu, Nepal",
)[
  #bullet[
    Built, tested, and maintained 30+ applications across desktop, mobile, browser/WebAssembly, and XR hardware in C\#, translating core computing principles into practical, working systems.
  ]

  #bullet[
    Developed procedural environments for synthetic image-dataset generation for safety-focused machine-learning applications, writing Python verification scripts to automate quality checks and catch errors early.
  ]

  #bullet[
    Guided systems adaptation and performance optimization across nine classic board games (Snakes and Ladders, Tic-Tac-Toe, Jenga, Bingo, Call Break, Gin Rummy, Ludo, Mancala, Backgammon) and standalone/optical XR devices (Oculus Go, Rift, Quest 1 and 2, Magic Leap One, HoloLens One).
  ]

  #bullet[
    Collaborated with psychiatrists, medical personnel, artists, and engineers on a VR psycho-education and therapy application, iterating on usability, structured sessions, and testing feedback.
  ]

  #bullet[
    Implemented real-time camera/video effects and interactive features for conferencing platforms including Zoom and Google Meet.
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

#section("RESEARCH, PROJECTS & PRACTICAL SYSTEMS")

#text(weight: "bold")[Published Research — Statistic-Based Sentiment Analysis of Social Media Data]
\
Co-Author · International Research Journal of Innovative Engineering and Technology (Vol. 2, 2018, pp. 28–32)

#bullet[
  Co-authored and published a statistical analysis study on social media sentiment data, demonstrating academic research methodology, data evaluation, and technical documentation.
]

#v(3pt)

#text(weight: "bold")[Algorithms & Simulation Modules (Pathfinding, AI & WebAssembly)]
\
Rust / WebAssembly · C\# · Grid Pathfinding · State & Perception Logic

#bullet[
  Implemented grid-based pathfinding (including a Rust/WebAssembly implementation), line-of-sight and state logic, and dynamic object-pooling stress tests—ideal material for practical labs on algorithms, memory management, and runtime trade-offs.
]

#v(3pt)

#text(weight: "bold")[Synthetic Dataset Generator & Automated Python Verification]
\
C\# · Python · Procedural Simulation · Automated Validation

#bullet[
  Built procedural scene generation for ML datasets paired with Python validation scripts to verify output integrity, illustrating practical software testing and automation workflows.
]

#v(3pt)

#text(weight: "bold")[Modular Multi-App Architecture & Real-World Terrain Pipeline]
\
C\# · C++ · Modular Design · Data Streaming · Web APIs

#bullet[
  Consolidated shared logic across a six-game puzzle family into reusable, data-driven modules and built elevation/satellite data streaming pipelines integrated with progress-tracking web APIs.
]

#section("TECHNICAL SKILLS")

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 5pt,

  [
    *Programming Languages* \
    Python 3.11 (`asyncio`, `aiohttp`, `aiosqlite`) \
    C\# (Async, LINQ) · C++ · C \
    Rust · JavaScript · Go · Java \
    PowerShell · FFmpeg / ffprobe
  ],

  [
    *CS, APIs & Systems* \
    FastAPI · gRPC · Pydantic v2 \
    Algorithms, pathfinding & state machines \
    Bounded concurrency & object pooling \
    Data pipelines, `tenacity` & validation
  ],

  [
    *Tools, Engines & Cloud* \
    Unity3D · Unreal Engine 5 \
    Blender (`bpy`) · Kdenlive · WASM \
    GenAI SDK · FAL.ai · ComfyUI · Audio2Face \
    AWS S3/CloudFront · Git · Jira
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
