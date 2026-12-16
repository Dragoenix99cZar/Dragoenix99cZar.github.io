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
  #text(size: 11pt, weight: "medium", fill: accent-color)[Game Developer] \
  #text(size: 9.5pt, fill: secondary-color)[Unity3D (C\#) | Unreal Engine 5 (C++ & Blueprints) | XR (AR/VR/MR) | Gameplay Architecture] \
  #v(6pt)
  #text(size: 9pt, fill: secondary-color)[
    Kathmandu, Nepal #text(fill: rgb("#cbd5e0"))[|] (+977) 984-009-8392 \
    #link("mailto:ak99.professional@gmail.com")[ak99.professional\@gmail.com] #text(fill: rgb("#cbd5e0"))[|] #link("https://linkedin.com/in/aman-karn-c99zar")[linkedin.com/in/aman-karn-c99zar] #text(fill: rgb("#cbd5e0"))[|] #link("https://dragoenix99czar.github.io/")[dragoenix99czar.github.io]
  ] \
  #v(2pt)
  #text(size: 8.5pt, fill: secondary-color)[
    *Showreels:*
    #text(fill: accent-color)[
      #link("https://drive.google.com/file/d/1CMe6diSIvcyHNH_Xnu1gr7QtZbVd-Kg3/view")[Brain Games]
      #text(fill: rgb("#cbd5e0"))[|]
      #link("https://drive.google.com/file/d/1QykkooHNzNZPC3kOEOfgPEPerkC1uni1/view")[Magic Leap One]
    ]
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
    #text(fill: secondary-color)[Game Developer]
  ],
  align(right)[
    #text(fill: secondary-color)[#datetime.today().display("[Month repr:long] [Day], [Year]")]
  ]
)

#v(16pt)

Dear Hiring Manager,

I am writing to express my enthusiastic interest in the *Game Developer* position at your team. With over 5 years of Unity3D (C\#) experience and hands-on production work in Unreal Engine 5 (C++ and Blueprints), I specialize in building 2D, 3D, AR, VR, and MR games and interactive applications across diverse hardware platforms.

Throughout my career, I have developed, maintained, and shipped over 30 applications across PC, smartphones, Oculus Go, Rift, Quest 1 and 2, Magic Leap One, and HoloLens One. I focus on modular, scalable gameplay architecture, performance optimization, and smooth cross-team collaboration. Notable highlights include:

- *Real-World Sandbox & Progression Systems:* Built a sandbox experience in Unity3D where players create worlds over real-world terrain using satellite-fetched building and elevation data, paired with a companion web application for tracking player progress, achievements, and social/competitive elements.
- *2D-to-3D/VR Board Game Conversions:* Adapted nine classic board games; Snakes and Ladders, Tic-Tac-Toe, Jenga, Bingo, Call Break, Gin Rummy, Ludo, Mancala, and Backgammon, into 3D and VR experiences with tailored mechanics, spatial UI, and performance tuning.
- *Unreal Engine 5, Mentorship & Team Pipelines:* Worked with UE5 Blueprints, Actors, and rendering workflows alongside Blender 3D prop creation, while assisting with hiring and mentoring/training recruits (including Growth team members). Collaborated closely with Growth, Art, Sound, UI, and QA teams using Git, Jira, AWS CodeCommit, and CDN workflows.
- *Specialized & Simulation Applications:* Co-developed a VR psycho-education and therapy application with medical and creative specialists, and generated synthetic image datasets in Unity3D with Python verification scripts for machine learning workflows.

Following graduate coursework in Electrical and Computer Engineering at the University of Windsor (Canada), where I completed my initial term before stepping down for personal health reasons, I returned to Nepal to focus on my health and continue full-time engineering work, expanding across game UX, real-time workflows, web integration, and creative tooling.

I would love the opportunity to contribute to your game development pipeline and help deliver engaging, high-performing experiences for players. Thank you for your time and consideration.

#v(12pt)

Sincerely,

#v(8pt)
*Aman Karn*
