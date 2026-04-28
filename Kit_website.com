<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>KIT Coimbatore – Excellence Beyond Expectation</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <style>
    :root {
      --blue: #0a2472;
      --blue-mid: #1a3a8f;
      --blue-light: #2255cc;
      --pink: #e8006f;
      --pink-light: #ff3d9a;
      --pink-pale: #fce4f1;
      --white: #ffffff;
      --off-white: #f8f9ff;
      --gray: #6b7280;
      --dark: #0d1330;
    }

    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    html { scroll-behavior: smooth; }

    body {
      font-family: 'DM Sans', sans-serif;
      background: var(--white);
      color: var(--dark);
      overflow-x: hidden;
    }

    /* ── NAVBAR ── */
    nav {
      position: fixed; top: 0; left: 0; right: 0; z-index: 1000;
      background: rgba(10,36,114,0.97);
      backdrop-filter: blur(12px);
      display: flex; align-items: center; justify-content: space-between;
      padding: 0 5%;
      height: 72px;
      box-shadow: 0 2px 24px rgba(10,36,114,0.3);
    }

    .nav-brand {
      display: flex; align-items: center; gap: 14px;
      text-decoration: none;
    }

    .nav-logo {
      width: 52px; height: 52px; border-radius: 50%;
      background: white;
      display: flex; align-items: center; justify-content: center;
      font-family: 'Playfair Display', serif;
      font-weight: 900; font-size: 18px;
      color: var(--blue);
      overflow: hidden;
      border: 2px solid var(--pink);
    }

    .nav-logo img { width: 100%; height: 100%; object-fit: cover; }

    .nav-name {
      display: flex; flex-direction: column;
    }

    .nav-name span:first-child {
      font-family: 'Playfair Display', serif;
      font-weight: 700; font-size: 15px;
      color: var(--white);
      letter-spacing: 0.5px;
      line-height: 1.2;
    }

    .nav-name span:last-child {
      font-size: 11px; color: var(--pink-light);
      font-weight: 500; letter-spacing: 1.5px;
      text-transform: uppercase;
    }

    .nav-links {
      display: flex; gap: 8px;
      list-style: none;
    }

    .nav-links a {
      color: rgba(255,255,255,0.85);
      text-decoration: none;
      font-size: 14px; font-weight: 500;
      padding: 6px 16px;
      border-radius: 6px;
      transition: all 0.2s;
      letter-spacing: 0.3px;
    }

    .nav-links a:hover {
      color: var(--white);
      background: rgba(232,0,111,0.2);
    }

    .nav-links a.active {
      background: var(--pink);
      color: white;
    }

    .hamburger {
      display: none; cursor: pointer;
      background: none; border: none;
      flex-direction: column; gap: 5px; padding: 4px;
    }

    .hamburger span {
      display: block; width: 24px; height: 2px;
      background: white; border-radius: 2px;
      transition: 0.3s;
    }

    /* ── HERO ── */
    #home {
      position: relative;
      height: 100vh; min-height: 600px;
      display: flex; align-items: center;
      overflow: hidden;
    }

    .hero-bg {
      position: absolute; inset: 0;
      background-image: url('/mnt/user-data/uploads/41711.jpg');
      background-size: cover; background-position: center;
      filter: brightness(0.35);
    }

    .hero-overlay {
      position: absolute; inset: 0;
      background: linear-gradient(135deg, rgba(10,36,114,0.7) 0%, rgba(232,0,111,0.25) 100%);
    }

    .hero-content {
      position: relative; z-index: 2;
      padding: 0 8%;
      max-width: 900px;
      animation: fadeUp 1s ease both;
    }

    .hero-badge {
      display: inline-flex; align-items: center; gap: 8px;
      background: rgba(232,0,111,0.2);
      border: 1px solid var(--pink);
      color: var(--pink-light);
      font-size: 12px; font-weight: 600;
      letter-spacing: 2px; text-transform: uppercase;
      padding: 6px 16px; border-radius: 100px;
      margin-bottom: 24px;
    }

    .hero-badge::before {
      content: ''; width: 6px; height: 6px;
      background: var(--pink-light);
      border-radius: 50%;
      animation: pulse 1.5s infinite;
    }

    h1.hero-title {
      font-family: 'Playfair Display', serif;
      font-size: clamp(2rem, 5vw, 4rem);
      font-weight: 900;
      color: var(--white);
      line-height: 1.15;
      margin-bottom: 8px;
    }

    h1.hero-title span {
      color: var(--pink-light);
    }

    .hero-sub {
      font-size: 16px; color: rgba(255,255,255,0.7);
      font-style: italic; letter-spacing: 1px;
      margin-bottom: 20px;
    }

    .hero-desc {
      font-size: 17px; color: rgba(255,255,255,0.8);
      line-height: 1.7; max-width: 600px;
      margin-bottom: 40px;
    }

    .hero-actions {
      display: flex; gap: 16px; flex-wrap: wrap;
    }

    .btn-primary {
      background: var(--pink);
      color: white;
      padding: 14px 32px;
      border-radius: 8px;
      text-decoration: none;
      font-weight: 600; font-size: 15px;
      border: none; cursor: pointer;
      transition: all 0.25s;
      display: inline-flex; align-items: center; gap: 8px;
      box-shadow: 0 4px 20px rgba(232,0,111,0.4);
    }

    .btn-primary:hover {
      background: var(--pink-light);
      transform: translateY(-2px);
      box-shadow: 0 8px 28px rgba(232,0,111,0.5);
    }

    .btn-outline {
      background: transparent;
      color: white;
      padding: 14px 32px;
      border-radius: 8px;
      text-decoration: none;
      font-weight: 600; font-size: 15px;
      border: 2px solid rgba(255,255,255,0.5);
      cursor: pointer;
      transition: all 0.25s;
      display: inline-flex; align-items: center; gap: 8px;
    }

    .btn-outline:hover {
      border-color: white;
      background: rgba(255,255,255,0.1);
    }

    /* Stats ribbon */
    .stats-ribbon {
      position: absolute; bottom: 0; left: 0; right: 0; z-index: 2;
      background: rgba(10,36,114,0.92);
      backdrop-filter: blur(8px);
      display: flex; justify-content: center;
      padding: 24px 5%;
      gap: 60px;
      flex-wrap: wrap;
    }

    .stat-item {
      text-align: center; color: white;
    }

    .stat-num {
      font-family: 'Playfair Display', serif;
      font-size: 2rem; font-weight: 900;
      color: var(--pink-light);
    }

    .stat-label {
      font-size: 12px; color: rgba(255,255,255,0.7);
      letter-spacing: 1px; text-transform: uppercase;
      margin-top: 2px;
    }

    /* ── SECTION COMMON ── */
    section { padding: 90px 8%; }

    .section-label {
      display: inline-block;
      font-size: 12px; font-weight: 600;
      letter-spacing: 2.5px; text-transform: uppercase;
      color: var(--pink);
      margin-bottom: 12px;
    }

    .section-title {
      font-family: 'Playfair Display', serif;
      font-size: clamp(1.8rem, 3.5vw, 2.8rem);
      font-weight: 700;
      color: var(--blue);
      line-height: 1.2;
      margin-bottom: 16px;
    }

    .section-desc {
      color: var(--gray);
      font-size: 16px; line-height: 1.8;
      max-width: 620px;
    }

    /* ── ABOUT ── */
    #about {
      background: var(--off-white);
    }

    .about-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 80px;
      align-items: center;
      margin-top: 50px;
    }

    .about-image-wrap {
      position: relative;
    }

    .about-image-wrap img {
      width: 100%; border-radius: 16px;
      box-shadow: 0 20px 60px rgba(10,36,114,0.2);
      display: block;
    }

    .about-badge-box {
      position: absolute; bottom: -24px; right: -24px;
      background: var(--pink);
      color: white; padding: 20px 28px;
      border-radius: 12px;
      box-shadow: 0 8px 30px rgba(232,0,111,0.4);
      text-align: center;
    }

    .about-badge-box strong {
      display: block;
      font-family: 'Playfair Display', serif;
      font-size: 2.2rem; font-weight: 900;
    }

    .about-badge-box span {
      font-size: 12px; letter-spacing: 1px;
      opacity: 0.9;
    }

    .about-features {
      display: grid; grid-template-columns: 1fr 1fr;
      gap: 16px; margin-top: 32px;
    }

    .feature-card {
      background: white;
      border-radius: 12px;
      padding: 20px;
      border-left: 4px solid var(--blue-light);
      box-shadow: 0 2px 12px rgba(10,36,114,0.07);
      transition: transform 0.2s;
    }

    .feature-card:hover { transform: translateY(-3px); }

    .feature-icon {
      font-size: 24px; margin-bottom: 8px;
    }

    .feature-title {
      font-weight: 600; font-size: 14px;
      color: var(--blue); margin-bottom: 4px;
    }

    .feature-desc {
      font-size: 13px; color: var(--gray); line-height: 1.5;
    }

    /* ── COURSES ── */
    #courses { background: var(--white); }

    .courses-header {
      display: flex; justify-content: space-between;
      align-items: flex-end; flex-wrap: wrap; gap: 16px;
      margin-bottom: 50px;
    }

    .tabs {
      display: flex; gap: 8px; flex-wrap: wrap;
    }

    .tab-btn {
      padding: 8px 20px; border-radius: 100px;
      border: 2px solid var(--blue-light);
      background: transparent;
      color: var(--blue-light);
      font-size: 13px; font-weight: 600;
      cursor: pointer;
      transition: all 0.2s;
      font-family: 'DM Sans', sans-serif;
    }

    .tab-btn.active, .tab-btn:hover {
      background: var(--blue);
      border-color: var(--blue);
      color: white;
    }

    .courses-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 24px;
    }

    .course-card {
      border-radius: 16px;
      overflow: hidden;
      border: 1px solid #e5e9f5;
      transition: all 0.3s;
      background: white;
    }

    .course-card:hover {
      transform: translateY(-6px);
      box-shadow: 0 16px 40px rgba(10,36,114,0.12);
      border-color: var(--blue-light);
    }

    .course-header {
      padding: 24px 24px 16px;
      background: linear-gradient(135deg, var(--blue) 0%, var(--blue-mid) 100%);
    }

    .course-icon {
      font-size: 32px; margin-bottom: 10px;
    }

    .course-name {
      font-family: 'Playfair Display', serif;
      font-size: 17px; font-weight: 700;
      color: white; line-height: 1.3;
    }

    .course-body {
      padding: 20px 24px;
    }

    .course-meta {
      display: flex; gap: 16px;
      margin-bottom: 12px;
    }

    .meta-tag {
      font-size: 12px; font-weight: 600;
      color: var(--pink);
      background: var(--pink-pale);
      padding: 4px 10px; border-radius: 100px;
    }

    .course-desc {
      font-size: 13px; color: var(--gray);
      line-height: 1.6; margin-bottom: 16px;
    }

    .course-link {
      font-size: 13px; font-weight: 600;
      color: var(--blue-light);
      text-decoration: none;
      display: flex; align-items: center; gap: 4px;
      transition: gap 0.2s;
    }

    .course-link:hover { gap: 8px; }

    /* ── CONTACT ── */
    #contact {
      background: linear-gradient(135deg, var(--dark) 0%, var(--blue) 60%, #1a1060 100%);
      color: white;
    }

    #contact .section-title { color: white; }
    #contact .section-desc { color: rgba(255,255,255,0.7); }

    .contact-grid {
      display: grid;
      grid-template-columns: 1fr 1.2fr;
      gap: 80px;
      margin-top: 50px;
      align-items: start;
    }

    .contact-info {
      display: flex; flex-direction: column; gap: 28px;
    }

    .info-item {
      display: flex; gap: 16px; align-items: flex-start;
    }

    .info-icon {
      width: 44px; height: 44px;
      background: rgba(232,0,111,0.2);
      border: 1px solid rgba(232,0,111,0.4);
      border-radius: 10px;
      display: flex; align-items: center; justify-content: center;
      font-size: 18px; flex-shrink: 0;
    }

    .info-text strong {
      display: block; font-size: 13px;
      color: var(--pink-light);
      letter-spacing: 1px; text-transform: uppercase;
      margin-bottom: 4px;
    }

    .info-text span {
      font-size: 15px; color: rgba(255,255,255,0.85);
      line-height: 1.6;
    }

    .contact-form {
      background: rgba(255,255,255,0.06);
      border: 1px solid rgba(255,255,255,0.12);
      border-radius: 20px;
      padding: 36px;
      backdrop-filter: blur(12px);
    }

    .form-row {
      display: grid; grid-template-columns: 1fr 1fr;
      gap: 16px;
    }

    .form-group {
      margin-bottom: 20px;
    }

    .form-group label {
      display: block; font-size: 13px;
      font-weight: 600; color: rgba(255,255,255,0.7);
      letter-spacing: 0.5px; margin-bottom: 8px;
    }

    .form-group input,
    .form-group select,
    .form-group textarea {
      width: 100%;
      background: rgba(255,255,255,0.08);
      border: 1px solid rgba(255,255,255,0.15);
      border-radius: 10px;
      padding: 12px 16px;
      color: white;
      font-size: 14px;
      font-family: 'DM Sans', sans-serif;
      outline: none;
      transition: border-color 0.2s;
    }

    .form-group input::placeholder,
    .form-group textarea::placeholder {
      color: rgba(255,255,255,0.35);
    }

    .form-group input:focus,
    .form-group select:focus,
    .form-group textarea:focus {
      border-color: var(--pink);
    }

    .form-group select option { background: var(--blue); }

    .form-group textarea { resize: vertical; min-height: 100px; }

    .form-submit {
      width: 100%;
      padding: 14px;
      background: var(--pink);
      border: none; border-radius: 10px;
      color: white; font-size: 15px;
      font-weight: 700; cursor: pointer;
      font-family: 'DM Sans', sans-serif;
      transition: all 0.25s;
      box-shadow: 0 4px 20px rgba(232,0,111,0.4);
    }

    .form-submit:hover {
      background: var(--pink-light);
      transform: translateY(-2px);
    }

    .form-success {
      display: none;
      text-align: center;
      padding: 20px;
      background: rgba(0,200,100,0.15);
      border: 1px solid rgba(0,200,100,0.3);
      border-radius: 12px;
      color: #6effc0;
      font-weight: 600;
      margin-top: 16px;
    }

    /* ── FOOTER ── */
    footer {
      background: var(--dark);
      color: rgba(255,255,255,0.6);
      padding: 32px 8%;
      display: flex; justify-content: space-between;
      align-items: center; flex-wrap: wrap; gap: 16px;
      font-size: 13px;
    }

    footer strong { color: var(--pink-light); }

    .footer-links {
      display: flex; gap: 20px; flex-wrap: wrap;
    }

    .footer-links a {
      color: rgba(255,255,255,0.5);
      text-decoration: none;
      transition: color 0.2s;
    }

    .footer-links a:hover { color: var(--pink-light); }

    /* ── MOBILE NAV ── */
    .mobile-menu {
      display: none;
      position: fixed; top: 72px; left: 0; right: 0;
      background: rgba(10,36,114,0.98);
      padding: 20px 5%;
      z-index: 999;
      flex-direction: column; gap: 8px;
      backdrop-filter: blur(12px);
    }

    .mobile-menu.open { display: flex; }

    .mobile-menu a {
      color: rgba(255,255,255,0.85);
      text-decoration: none;
      font-size: 15px; font-weight: 500;
      padding: 12px 16px; border-radius: 8px;
      transition: 0.2s;
    }

    .mobile-menu a:hover {
      background: rgba(232,0,111,0.2);
      color: white;
    }

    /* ── ANIMATIONS ── */
    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(30px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    @keyframes pulse {
      0%, 100% { opacity: 1; transform: scale(1); }
      50%       { opacity: 0.5; transform: scale(1.5); }
    }

    .reveal {
      opacity: 0; transform: translateY(24px);
      transition: opacity 0.6s ease, transform 0.6s ease;
    }

    .reveal.visible {
      opacity: 1; transform: translateY(0);
    }

    /* ── RESPONSIVE ── */
    @media (max-width: 900px) {
      .about-grid { grid-template-columns: 1fr; gap: 40px; }
      .about-badge-box { right: 16px; }
      .contact-grid { grid-template-columns: 1fr; gap: 40px; }
      .form-row { grid-template-columns: 1fr; }
      .nav-links { display: none; }
      .hamburger { display: flex; }
    }

    @media (max-width: 600px) {
      section { padding: 70px 5%; }
      .stats-ribbon { gap: 30px; }
      .about-features { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>

<!-- NAV -->
<nav>
  <a class="nav-brand" href="#home">
    <div class="nav-logo">
      <img src="1.jpeg" alt="KIT Logo" />
    </div>
    <div class="nav-name">
      <span>Kalaignarkarunanidhi Institute of Technology</span>
      <span>Coimbatore · Excellence Beyond Expectation</span>
    </div>
  </a>
  <ul class="nav-links">
    <li><a href="#home" class="active">Home</a></li>
    <li><a href="#about">About</a></li>
    <li><a href="#courses">Courses</a></li>
    <li><a href="#contact">Contact</a></li>
  </ul>
  <button class="hamburger" id="hamburger" aria-label="Menu">
    <span></span><span></span><span></span>
  </button>
</nav>

<div class="mobile-menu" id="mobileMenu">
  <a href="#home" onclick="closeMobile()">Home</a>
  <a href="#about" onclick="closeMobile()">About</a>
  <a href="#courses" onclick="closeMobile()">Courses</a>
  <a href="#contact" onclick="closeMobile()">Contact</a>
</div>

<!-- HERO -->
<section id="home">
  <div class="hero-bg"></div>
  <div class="hero-overlay"></div>
  <div class="hero-content">
    <div class="hero-badge">Autonomous Institution · AICTE Approved</div>
    <h1 class="hero-title">
      Kalaignarkarunanidhi<br/>
      <span>Institute of Technology</span>
    </h1>
    <p class="hero-sub">Excellence Beyond Expectation · Coimbatore</p>
    <p class="hero-desc">
      A premier engineering institution shaping future leaders through innovation, 
      world-class infrastructure, and a commitment to holistic development.
    </p>
    <div class="hero-actions">
      <a href="#courses" class="btn-primary">Explore Courses →</a>
      <a href="#contact" class="btn-outline">Apply Now</a>
    </div>
  </div>
  <div class="stats-ribbon">
    <div class="stat-item">
      <div class="stat-num">25+</div>
      <div class="stat-label">Years of Excellence</div>
    </div>
    <div class="stat-item">
      <div class="stat-num">8000+</div>
      <div class="stat-label">Alumni Network</div>
    </div>
    <div class="stat-item">
      <div class="stat-num">18+</div>
      <div class="stat-label">Departments</div>
    </div>
    <div class="stat-item">
      <div class="stat-num">95%</div>
      <div class="stat-label">Placement Rate</div>
    </div>
  </div>
</section>

<!-- ABOUT -->
<section id="about">
  <div class="reveal">
    <span class="section-label">Who We Are</span>
    <h2 class="section-title">Shaping Tomorrow's<br/>Engineers Today</h2>
    <p class="section-desc">
      KIT Coimbatore stands as a beacon of engineering excellence in Tamil Nadu, 
      offering state-of-the-art facilities, industry-aligned curriculum, 
      and experienced faculty committed to student success.
    </p>
  </div>

  <div class="about-grid">
    <div class="about-image-wrap reveal">
      <img src="2.jpeg" alt="KIT Campus" />
      <div class="about-badge-box">
        <strong>A+</strong>
        <span>NAAC Grade</span>
      </div>
    </div>
    <div>
      <div class="about-features reveal">
        <div class="feature-card">
          <div class="feature-icon">🏛️</div>
          <div class="feature-title">World-Class Campus</div>
          <div class="feature-desc">100-acre campus with modern labs, libraries, and sports facilities.</div>
        </div>
        <div class="feature-card">
          <div class="feature-icon">🔬</div>
          <div class="feature-title">Research & Innovation</div>
          <div class="feature-desc">Dedicated R&D centers fostering cutting-edge research projects.</div>
        </div>
        <div class="feature-card">
          <div class="feature-icon">🤝</div>
          <div class="feature-title">Industry Partnerships</div>
          <div class="feature-desc">Tie-ups with 200+ companies for internships and placements.</div>
        </div>
        <div class="feature-card">
          <div class="feature-icon">🌐</div>
          <div class="feature-title">Global Exposure</div>
          <div class="feature-desc">International collaborations and student exchange programs.</div>
        </div>
        <div class="feature-card">
          <div class="feature-icon">🏆</div>
          <div class="feature-title">Award Winning</div>
          <div class="feature-desc">Multiple state and national accolades for academic excellence.</div>
        </div>
        <div class="feature-card">
          <div class="feature-icon">🎓</div>
          <div class="feature-title">Experienced Faculty</div>
          <div class="feature-desc">400+ qualified faculty with PhDs and industry experience.</div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- COURSES -->
<section id="courses">
  <div class="courses-header reveal">
    <div>
      <span class="section-label">Academic Programs</span>
      <h2 class="section-title">Our Courses</h2>
    </div>
    <div class="tabs">
      <button class="tab-btn active" onclick="filterCourses('ug', this)">UG Programs</button>
      <button class="tab-btn" onclick="filterCourses('pg', this)">PG Programs</button>
    </div>
  </div>

  <div class="courses-grid" id="coursesGrid">
    <!-- Filled by JS -->
  </div>
</section>

<!-- CONTACT -->
<section id="contact">
  <div class="reveal">
    <span class="section-label" style="color:#ff3d9a">Get In Touch</span>
    <h2 class="section-title">Connect With Us</h2>
    <p class="section-desc">
      Have questions about admissions, courses, or campus life? Our team is here to help you every step of the way.
    </p>
  </div>

  <div class="contact-grid">
    <div class="contact-info reveal">
      <div class="info-item">
        <div class="info-icon">📍</div>
        <div class="info-text">
          <strong>Address</strong>
          <span>Kalaignarkarunanidhi Institute of Technology,<br/>Kannampalayam, Coimbatore – 641402,<br/>Tamil Nadu, India</span>
        </div>
      </div>
      <div class="info-item">
        <div class="info-icon">📞</div>
        <div class="info-text">
          <strong>Phone</strong>
          <span>+91 422 260 1999 / +91 422 260 2999</span>
        </div>
      </div>
      <div class="info-item">
        <div class="info-icon">✉️</div>
        <div class="info-text">
          <strong>Email</strong>
          <span>admissions@kitcbe.ac.in<br/>info@kitcbe.ac.in</span>
        </div>
      </div>
      <div class="info-item">
        <div class="info-icon">🕐</div>
        <div class="info-text">
          <strong>Office Hours</strong>
          <span>Monday – Saturday: 9:00 AM – 5:00 PM</span>
        </div>
      </div>
    </div>

    <div class="contact-form reveal">
      <h3 style="font-family:'Playfair Display',serif; font-size:1.4rem; margin-bottom:24px; color:white;">Send an Enquiry</h3>
      <div class="form-row">
        <div class="form-group">
          <label>First Name</label>
          <input type="text" id="fname" placeholder="Your first name" />
        </div>
        <div class="form-group">
          <label>Last Name</label>
          <input type="text" id="lname" placeholder="Your last name" />
        </div>
      </div>
      <div class="form-group">
        <label>Email Address</label>
        <input type="email" id="email" placeholder="your@email.com" />
      </div>
      <div class="form-group">
        <label>Phone Number</label>
        <input type="tel" id="phone" placeholder="+91 9876543210" />
      </div>
      <div class="form-group">
        <label>Program of Interest</label>
        <select id="program">
          <option value="">Select a program</option>
          <option>B.E. Computer Science Engineering</option>
          <option>B.E. Electronics & Communication Engineering</option>
          <option>B.E. Mechanical Engineering</option>
          <option>B.E. Civil Engineering</option>
          <option>B.E. Electrical Engineering</option>
          <option>M.E. Computer Science Engineering</option>
          <option>MBA</option>
          <option>MCA</option>
        </select>
      </div>
      <div class="form-group">
        <label>Message</label>
        <textarea id="message" placeholder="Your message or question..."></textarea>
      </div>
      <button class="form-submit" onclick="submitForm()">Send Enquiry →</button>
      <div class="form-success" id="formSuccess">
        ✅ Thank you! We'll get back to you within 24 hours.
      </div>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div>
    © 2024 <strong>Kalaignarkarunanidhi Institute of Technology</strong>, Coimbatore. All rights reserved.
  </div>
  <div class="footer-links">
    <a href="#home">Home</a>
    <a href="#about">About</a>
    <a href="#courses">Courses</a>
    <a href="#contact">Contact</a>
  </div>
</footer>

<script>
  // ── Courses Data ──
  const courses = {
    ug: [
      { icon: '💻', name: 'B.E. Computer Science & Engineering', duration: '4 Years', intake: '120 Seats', desc: 'Covers programming, algorithms, AI/ML, data science and software engineering.' },
      { icon: '📡', name: 'B.E. Electronics & Communication Engineering', duration: '4 Years', intake: '120 Seats', desc: 'Focuses on VLSI, embedded systems, wireless communication and signal processing.' },
      { icon: '⚙️', name: 'B.E. Mechanical Engineering', duration: '4 Years', intake: '60 Seats', desc: 'Covers design, manufacturing, thermodynamics, and CAD/CAM technologies.' },
      { icon: '🏗️', name: 'B.E. Civil Engineering', duration: '4 Years', intake: '60 Seats', desc: 'Structural design, construction management, and environmental engineering.' },
      { icon: '⚡', name: 'B.E. Electrical & Electronics Engineering', duration: '4 Years', intake: '60 Seats', desc: 'Power systems, control systems, drives and renewable energy technologies.' },
      { icon: '🤖', name: 'B.E. Artificial Intelligence & Data Science', duration: '4 Years', intake: '60 Seats', desc: 'Machine learning, deep learning, big data analytics and intelligent systems.' },
    ],
    pg: [
      { icon: '🧠', name: 'M.E. Computer Science & Engineering', duration: '2 Years', intake: '18 Seats', desc: 'Advanced topics in AI, cloud computing, cybersecurity and research methods.' },
      { icon: '📊', name: 'MBA', duration: '2 Years', intake: '60 Seats', desc: 'Business administration with specializations in marketing, finance, and operations.' },
      { icon: '💾', name: 'MCA', duration: '2 Years', intake: '30 Seats', desc: 'Advanced computer applications, software development and enterprise systems.' },
      { icon: '🔧', name: 'M.E. Applied Electronics', duration: '2 Years', intake: '18 Seats', desc: 'Embedded systems, IoT, VLSI design and advanced electronics research.' },
    ]
  };

  function renderCourses(type) {
    const grid = document.getElementById('coursesGrid');
    grid.innerHTML = courses[type].map(c => `
      <div class="course-card">
        <div class="course-header">
          <div class="course-icon">${c.icon}</div>
          <div class="course-name">${c.name}</div>
        </div>
        <div class="course-body">
          <div class="course-meta">
            <span class="meta-tag">${c.duration}</span>
            <span class="meta-tag">${c.intake}</span>
          </div>
          <p class="course-desc">${c.desc}</p>
          <a href="#contact" class="course-link">Enquire Now →</a>
        </div>
      </div>
    `).join('');
  }

  function filterCourses(type, btn) {
    document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    renderCourses(type);
  }

  renderCourses('ug');

  // ── Form ──
  function submitForm() {
    const fname = document.getElementById('fname').value.trim();
    const email = document.getElementById('email').value.trim();
    const program = document.getElementById('program').value;

    if (!fname) { alert('Please enter your first name.'); return; }
    if (!email || !email.includes('@')) { alert('Please enter a valid email.'); return; }
    if (!program) { alert('Please select a program of interest.'); return; }

    document.getElementById('formSuccess').style.display = 'block';
    ['fname','lname','email','phone','message'].forEach(id => document.getElementById(id).value = '');
    document.getElementById('program').value = '';
    setTimeout(() => document.getElementById('formSuccess').style.display = 'none', 5000);
  }

  // ── Hamburger ──
  document.getElementById('hamburger').addEventListener('click', () => {
    document.getElementById('mobileMenu').classList.toggle('open');
  });

  function closeMobile() {
    document.getElementById('mobileMenu').classList.remove('open');
  }

  // ── Active Nav on scroll ──
  const sections = document.querySelectorAll('section[id]');
  const navLinks = document.querySelectorAll('.nav-links a');

  window.addEventListener('scroll', () => {
    let current = '';
    sections.forEach(s => {
      if (window.scrollY >= s.offsetTop - 100) current = s.getAttribute('id');
    });
    navLinks.forEach(a => {
      a.classList.remove('active');
      if (a.getAttribute('href') === '#' + current) a.classList.add('active');
    });
  });

  // ── Reveal on scroll ──
  const reveals = document.querySelectorAll('.reveal');
  const observer = new IntersectionObserver(entries => {
    entries.forEach(e => {
      if (e.isIntersecting) { e.target.classList.add('visible'); observer.unobserve(e.target); }
    });
  }, { threshold: 0.12 });
  reveals.forEach(r => observer.observe(r));
</script>
</body>
</html>
