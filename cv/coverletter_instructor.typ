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
  #text(size: 11pt, weight: "medium", fill: accent-color)[Teaching Assistant / Lab Instructor] \
  #text(size: 9.5pt, fill: secondary-color)[Computer Engineering | C\# · C++ · Python · Rust/WASM | Practical Lab Guidance & Mentoring] \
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
    #text(weight: "bold")[Hiring Team / Academic Selection Committee] \
    #text(fill: secondary-color)[Teaching Assistant / Lab Instructor]
  ],
  align(right)[
    #text(fill: secondary-color)[#datetime.today().display("[Month repr:long] [Day], [Year]")]
  ]
)

#v(16pt)

Dear Hiring Committee,

I am writing to express my strong interest in the *Teaching Assistant / Lab Instructor* position at your institution. Holding a First-Division Bachelor's Degree in Computer Engineering from Tribhuvan University, paired with over 6 years of hands-on software development experience and published research work, I am eager to support faculty members, lead practical laboratory sessions, and guide students in mastering core computing concepts.

Throughout my engineering career, I have worked extensively with C\#, C++, C, Python, and Rust/WebAssembly while mentoring developers and leading structured technical onboarding. My experience translates directly into effective classroom and laboratory instruction:

- *Hands-On Training & Technical Guidance:* Led onboarding and practical training sessions for new recruits and cross-functional team members; breaking down complex workflows in programming, rendering engines, and 3D modeling tools (Blender) into clear, step-by-step demonstrations.
- *Applied Computer Science & Lab Readiness:* Built over 30 software and interactive applications involving algorithms, grid-based pathfinding, state machines, memory management, and automated Python validation scripts; equipping me to help students troubleshoot code, understand core principles, and complete lab assignments effectively.
- *Academic & Research Foundation:* Co-authored and published peer-reviewed research on statistical sentiment analysis of social media data. Having completed graduate-level (1/4 term) coursework in Electrical and Computer Engineering at the University of Windsor (Canada) before returning to Nepal for personal health reasons.
- *Disciplined & Supportive Environment:* Experienced in maintaining clean development environments, structured documentation, version control (Git), and quality checks across multi-disciplinary teams; habits essential for managing lab resources, ensuring safety and discipline, and supporting students both inside and outside the lab.

What motivates me to step into an academic instruction role is the opportunity to bridge theoretical computer science with practical, real-world problem-solving. I take pride in patience, clarity, and creating an approachable learning environment where students feel encouraged to ask questions, experiment, and build strong engineering fundamentals.

Thank you for your time and consideration. I would welcome the opportunity to discuss how my technical background, mentoring experience, and commitment to student learning can contribute to your department.

#v(12pt)

Sincerely,

#v(8pt)
*Aman Karn*
