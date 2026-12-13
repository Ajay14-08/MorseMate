<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon"
          type="image/svg+xml"
          href="${pageContext.request.contextPath}/morse-code.svg">
    <title>MorseMate | Endurance Quantum Telemetry</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css?v=9">
</head>
<body>

<div class="vignette-overlay"></div>

<!-- Top NASA / Endurance Telemetry Header -->
<header class="app-header">
    <div class="mission-tag">ENDURANCE // TESSERACT RELAY // SYS-04</div>
    <h1>MORSEMATE</h1>
    <p class="subtitle">QUANTUM GRAVITATIONAL MORSE ENCODER &amp; DECODER</p>
</header>

<!-- Main Spacecraft Console Container -->
<main class="console-frame">

    <!-- Top Telemetry Status & Navigation Bar -->
    <div class="console-topbar">
        <div class="status-left">
            <span class="status-dot"></span>
            <span class="telemetry-text">LINK: ACTIVE &nbsp;|&nbsp; PROTOCOL: ITU-R M.1677</span>
        </div>

        <div class="topbar-right">
            <nav class="mm-nav-group" aria-label="Console Sections">
                <button type="button"
                        class="mm-nav-btn mm-nav-active"
                        data-target="view-home"
                        onclick="switchConsoleView('view-home', this)">
                    HOME
                </button>
                <button type="button"
                        class="mm-nav-btn"
                        data-target="view-project"
                        onclick="switchConsoleView('view-project', this)">
                    ABOUT PROJECT
                </button>
                <button type="button"
                        class="mm-nav-btn"
                        data-target="view-developer"
                        onclick="switchConsoleView('view-developer', this)">
                    ABOUT ME
                </button>
            </nav>

            <div class="signal-bars" title="Carrier Signal Active">
                <span></span><span></span><span></span><span></span><span></span>
            </div>
        </div>
    </div>

    <!-- =========================================
         VIEW 01: HOME (TRANSLATOR & REFERENCE MATRIX)
    ========================================= -->
    <div id="view-home" class="mm-view-section mm-view-active">

        <!-- Two-Column Translator Panels -->
        <div class="cards-wrapper">

            <!-- Text to Morse -->
            <section class="terminal-panel panel-gold">

                <div class="panel-header">
                    <h2>01 // TEXT TO MORSE</h2>
                    <span class="tag-gold">ENCODE</span>
                </div>

                <form id="encodeForm" action="${pageContext.request.contextPath}/encode" method="post">

                    <label for="message">PLAINTEXT INPUT STREAM</label>

                    <textarea
                        id="message"
                        name="message"
                        placeholder="Transmit message across dimensions (e.g., SOS)..."
                    ><c:out value="${message}"/></textarea>

                    <button type="submit" class="btn-tungsten">
                        Transmit Signal
                    </button>

                </form>

                <div class="output-section">
                    <label>ENCODED MORSE TELEMETRY</label>

                    <div class="result-display" id="encodedResult">
                        <c:choose>
                            <c:when test="${not empty encodedResult}">
                                <c:out value="${encodedResult}"/>
                            </c:when>

                            <c:when test="${not empty encodeError}">
                                <span class="placeholder-text"><c:out value="${encodeError}"/></span>
                            </c:when>

                            <c:otherwise>
                                <span class="placeholder-text">... --- ...</span>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="mm-output-actions">

                        <!-- Copy (Tungsten Orange) -->
                        <button type="button"
                                class="mm-action-btn mm-btn-copy"
                                onclick="copyOutput('encodedResult')">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                 width="22" height="22" viewBox="0 0 24 24"
                                 fill="none" stroke="currentColor" stroke-width="2.2"
                                 stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <rect x="9" y="9" width="13" height="13" rx="2" ry="2"></rect>
                                <path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"></path>
                            </svg>
                            <span>Copy</span>
                        </button>

                        <!-- Download (Ice Cyan-Blue) -->
                        <button type="submit"
                                form="encodeForm"
                                formaction="${pageContext.request.contextPath}/download"
                                formmethod="post"
                                name="mode"
                                value="encode"
                                onclick="handleDownloadSubmit(event, 'encodeForm', 'encode')"
                                class="mm-action-btn mm-btn-download">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                 width="22" height="22" viewBox="0 0 24 24"
                                 fill="none" stroke="currentColor" stroke-width="2.2"
                                 stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                                <polyline points="7 10 12 15 17 10"></polyline>
                                <line x1="12" y1="15" x2="12" y2="3"></line>
                            </svg>
                            <span>Download</span>
                        </button>

                        <!-- Play Morse (Quantum Emerald) -->
                        <button type="button"
                                class="mm-action-btn mm-btn-play"
                                onclick="playEncodedMorse()">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                 width="22" height="22" viewBox="0 0 24 24"
                                 fill="none" stroke="currentColor" stroke-width="2.2"
                                 stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <polygon points="11 5 6 9 2 9 2 15 6 15 11 19 11 5"></polygon>
                                <path d="M15.54 8.46a5 5 0 0 1 0 7.07"></path>
                                <path d="M19.07 4.93a10 10 0 0 1 0 14.14"></path>
                            </svg>
                            <span>Play Morse</span>
                        </button>

                    </div>

                </div>

            </section>

            <!-- Morse to Text -->
            <section class="terminal-panel panel-ice">

                <div class="panel-header">
                    <h2>02 // MORSE TO TEXT</h2>
                    <span class="tag-ice">DECODE</span>
                </div>

                <form id="decodeForm" action="${pageContext.request.contextPath}/decode" method="post">

                    <label for="morse">INCOMING SIGNAL STREAM</label>

                    <textarea
                        id="morse"
                        name="morse"
                        placeholder="Separate letters with spaces and words with / ..."
                    ><c:out value="${morse}"/></textarea>

                    <button type="submit" class="btn-ice">
                        Decode Signal
                    </button>

                </form>

                <div class="output-section">
                    <label>DECODED PLAINTEXT OUTPUT</label>

                    <div class="result-display output-ice" id="decodedResult">
                        <c:choose>
                            <c:when test="${not empty decodedResult}">
                                <c:out value="${decodedResult}"/>
                            </c:when>

                            <c:when test="${not empty decodeError}">
                                <span class="placeholder-text"><c:out value="${decodeError}"/></span>
                            </c:when>

                            <c:otherwise>
                                <span class="placeholder-text">SOS</span>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="mm-output-actions">

                        <!-- Copy (Tungsten Orange) -->
                        <button type="button"
                                class="mm-action-btn mm-btn-copy"
                                onclick="copyOutput('decodedResult')">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                 width="22" height="22" viewBox="0 0 24 24"
                                 fill="none" stroke="currentColor" stroke-width="2.2"
                                 stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <rect x="9" y="9" width="13" height="13" rx="2" ry="2"></rect>
                                <path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"></path>
                            </svg>
                            <span>Copy</span>
                        </button>

                        <!-- Download (Ice Cyan-Blue) -->
                        <button type="submit"
                                form="decodeForm"
                                formaction="${pageContext.request.contextPath}/download"
                                formmethod="post"
                                name="mode"
                                value="decode"
                                onclick="handleDownloadSubmit(event, 'decodeForm', 'decode')"
                                class="mm-action-btn mm-btn-download">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                 width="22" height="22" viewBox="0 0 24 24"
                                 fill="none" stroke="currentColor" stroke-width="2.2"
                                 stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                                <polyline points="7 10 12 15 17 10"></polyline>
                                <line x1="12" y1="15" x2="12" y2="3"></line>
                            </svg>
                            <span>Download</span>
                        </button>

                        <!-- Play Morse (Quantum Emerald) -->
                        <button type="button"
                                class="mm-action-btn mm-btn-play"
                                onclick="playIncomingMorse()">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                 width="22" height="22" viewBox="0 0 24 24"
                                 fill="none" stroke="currentColor" stroke-width="2.2"
                                 stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <polygon points="11 5 6 9 2 9 2 15 6 15 11 19 11 5"></polygon>
                                <path d="M15.54 8.46a5 5 0 0 1 0 7.07"></path>
                                <path d="M19.07 4.93a10 10 0 0 1 0 14.14"></path>
                            </svg>
                            <span>Play Morse</span>
                        </button>

                    </div>

                </div>

            </section>

        </div>

        <!-- Morse Reference Matrix -->
        <details class="reference-drawer">

            <summary class="drawer-toggle">
                <span>
                    // OPEN ITU MORSE REFERENCE MATRIX (A<svg xmlns="http://www.w3.org/2000/svg" width="12" height="10" viewBox="0 0 12 10" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" style="vertical-align: middle; margin: 0 2px;" aria-hidden="true"><line x1="1" y1="5" x2="11" y2="5"></line></svg>Z &amp; 0<svg xmlns="http://www.w3.org/2000/svg" width="12" height="10" viewBox="0 0 12 10" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" style="vertical-align: middle; margin: 0 2px;" aria-hidden="true"><line x1="1" y1="5" x2="11" y2="5"></line></svg>9)
                </span>
                <span class="drawer-hint">[CLICK TO EXPAND]</span>
            </summary>

            <div class="morse-grid-scroll">
                <div class="morse-grid">

                <!-- Alphabets A-Z -->
                <div class="morse-cell" onclick="copyMorse(this)"><b>A</b><span>.-</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>B</b><span>-...</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>C</b><span>-.-.</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>D</b><span>-..</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>E</b><span>.</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>F</b><span>..-.</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>G</b><span>--.</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>H</b><span>....</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>I</b><span>..</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>J</b><span>.---</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>K</b><span>-.-</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>L</b><span>.-..</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>M</b><span>--</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>N</b><span>-.</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>O</b><span>---</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>P</b><span>.--.</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>Q</b><span>--.-</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>R</b><span>.-.</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>S</b><span>...</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>T</b><span>-</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>U</b><span>..-</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>V</b><span>...-</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>W</b><span>.--</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>X</b><span>-..-</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>Y</b><span>-.--</span></div>
                <div class="morse-cell" onclick="copyMorse(this)"><b>Z</b><span>--..</span></div>

                <!-- Numbers 0-9 -->
                <div class="morse-cell num" onclick="copyMorse(this)"><b>0</b><span>-----</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>1</b><span>.----</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>2</b><span>..---</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>3</b><span>...--</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>4</b><span>....-</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>5</b><span>.....</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>6</b><span>-....</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>7</b><span>--...</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>8</b><span>---..</span></div>
                <div class="morse-cell num" onclick="copyMorse(this)"><b>9</b><span>----.</span></div>

                </div>
            </div>

        </details>

    </div>

    <!-- =========================================
         VIEW 02: ABOUT THE PROJECT
    ========================================= -->
    <section id="view-project" class="mm-view-section mm-dossier-view" aria-labelledby="aboutProjectHeading">

        <div class="mm-section-topbar">
            <h2 id="aboutProjectHeading">03 // MISSION BRIEFING &mdash; ABOUT THE PROJECT</h2>
            <span class="tag-gold">ARCHIVE LOG</span>
        </div>

        <div class="mm-briefing-grid">

            <!-- Mission Overview & Interstellar Inspiration -->
            <div class="mm-glass-card mm-card-gold">
                <div class="mm-card-label">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                         fill="none" stroke="currentColor" stroke-width="2.2"
                         stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <circle cx="12" cy="12" r="10"></circle>
                        <polygon points="16.24 7.76 14.12 14.12 7.76 16.24 9.88 9.88 16.24 7.76"></polygon>
                    </svg>
                    <span>PURPOSE &amp; CINEMATIC INSPIRATION</span>
                </div>

                <p class="mm-body-text">
                    <strong>MorseMate</strong> is a server-rendered quantum-themed telemetry console built to encode plaintext messages into international Morse code (<strong>ITU-R M.1677</strong>) and decode incoming dot-dash signals back into readable text.
                </p>

                <p class="mm-body-text">
                    Inspired by Christopher Nolan&rsquo;s <em>Interstellar</em>&mdash;where Cooper transmits critical quantum gravity data across dimensions to Murph using Morse code through the hands of a wristwatch&mdash;this interface reimagines classic telegraphy as an <strong>Endurance</strong> spacecraft relay terminal.
                </p>

                <div class="mm-journey-callout">
                    <span class="mm-callout-title">// DEVELOPMENT &amp; LEARNING JOURNEY</span>
                    <p>
                        Originally conceived as a core Java console application to master <code>HashMap</code> lookups, string tokenization, and bidirectional parsing, MorseMate evolved into a full-stack Java web application to bridge backend Servlet request handling with custom space-grade UI engineering.
                    </p>
                </div>
            </div>

            <!-- Core Capabilities & Tech Stack -->
            <div class="mm-glass-card mm-card-ice">
                <div class="mm-card-label mm-label-ice">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                         fill="none" stroke="currentColor" stroke-width="2.2"
                         stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <polyline points="16 18 22 12 16 6"></polyline>
                        <polyline points="8 6 2 12 8 18"></polyline>
                    </svg>
                    <span>SYSTEM CAPABILITIES &amp; ARCHITECTURE</span>
                </div>

                <ul class="mm-feature-list">
                    <li><span class="mm-bullet-dot"></span><strong>Text-to-Morse Encoding:</strong> Converts alphanumeric streams into spaced ITU Morse signals.</li>
                    <li><span class="mm-bullet-dot"></span><strong>Morse-to-Text Decoding:</strong> Parses letter spaces and <code>/</code> word delimiters with validation alerts.</li>
                    <li><span class="mm-bullet-dot"></span><strong>Interactive ITU Matrix:</strong> One-click A&ndash;Z and 0&ndash;9 reference grid with instant clipboard buffering.</li>
                    <li><span class="mm-bullet-dot"></span><strong>Telemetry Actions:</strong> Copy output directly, download signal logs, and play Morse audio tones.</li>
                </ul>

                <div class="mm-stack-block">
                    <span class="mm-sub-label">DEPLOYED TECHNOLOGY STACK</span>
                    <div class="mm-badge-group">
                        <span class="mm-tech-badge">Java</span>
                        <span class="mm-tech-badge">Java Servlets</span>
                        <span class="mm-tech-badge">JSP &amp; JSTL</span>
                        <span class="mm-tech-badge">HTML5</span>
                        <span class="mm-tech-badge">CSS3</span>
                        <span class="mm-tech-badge">Apache Tomcat</span>
                        <span class="mm-tech-badge">Apache Maven</span>
                    </div>
                </div>
            </div>

        </div>

    </section>

    <!-- =========================================
         VIEW 03: ABOUT THE DEVELOPER
    ========================================= -->
    <section id="view-developer" class="mm-view-section mm-dossier-view" aria-labelledby="aboutDeveloperHeading">

        <div class="mm-section-topbar">
            <h2 id="aboutDeveloperHeading">04 // CREW DOSSIER &mdash; ABOUT THE DEVELOPER</h2>
            <span class="tag-ice">PERSONNEL FILE</span>
        </div>

        <div class="mm-dev-layout">

            <!-- Left Column: Profile Photo, Identity & Social Links -->
            <aside class="mm-glass-card mm-dev-identity">

                <div class="mm-avatar-frame">
                    <img src="${pageContext.request.contextPath}/images/developer-photo.jpg"
                         alt="Ajay Sundaram A - Developer Portrait"
                         class="mm-dev-photo"
                         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                    <div class="mm-photo-placeholder" aria-hidden="true">
                        <span>AS</span>
                        <small>ADD PHOTO</small>
                    </div>
                </div>

                <h3 class="mm-dev-name">Ajay Sundaram A</h3>
                <p class="mm-dev-role">B.E. Computer Science and Engineering Student (2nd Year)</p>
                <p class="mm-dev-college">College of Engineering, Guindy, Anna University</p>

                <div class="mm-goal-pill">
                    <span class="mm-goal-dot"></span>
                    <span>TARGET TRAJECTORY: SOFTWARE DEVELOPER</span>
                </div>

                <div class="mm-social-links">
                    <a href="https://github.com/Ajay14-08"
                       target="_blank"
                       rel="noopener noreferrer"
                       class="mm-social-btn mm-social-github">
                        <svg xmlns="http://www.w3.org/2000/svg" width="17" height="17" viewBox="0 0 24 24"
                             fill="none" stroke="currentColor" stroke-width="2.2"
                             stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M9 19c-5 1.5-5-2.5-7-3m14 6v-3.87a3.37 3.37 0 0 0-.94-2.61c3.14-.35 6.44-1.54 6.44-7A5.44 5.44 0 0 0 20 4.77 5.07 5.07 0 0 0 19.91 1S18.73.65 16 2.48a13.38 13.38 0 0 0-7 0C6.27.65 5.09 1 5.09 1A5.07 5.07 0 0 0 5 4.77a5.44 5.44 0 0 0-1.5 3.78c0 5.42 3.3 6.61 6.44 7A3.37 3.37 0 0 0 9 18.13V22"></path>
                        </svg>
                        <span>GitHub</span>
                    </a>

                    <a href="https://www.linkedin.com/in/ajay-sundaram-a-a342a0379/"
                       target="_blank"
                       rel="noopener noreferrer"
                       class="mm-social-btn mm-social-linkedin">
                        <svg xmlns="http://www.w3.org/2000/svg" width="17" height="17" viewBox="0 0 24 24"
                             fill="none" stroke="currentColor" stroke-width="2.2"
                             stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M16 8a6 6 0 0 1 6 6v7h-4v-7a2 2 0 0 0-2-2 2 2 0 0 0-2 2v7h-4v-7a6 6 0 0 1 6-6z"></path>
                            <rect x="2" y="9" width="4" height="12"></rect>
                            <circle cx="4" cy="4" r="2"></circle>
                        </svg>
                        <span>LinkedIn</span>
                    </a>
                </div>

            </aside>

            <!-- Right Column: Bio, Skills, Interests, Currently Learning & Philosophy -->
            <div class="mm-dev-details">

                <!-- Introduction & Aspirations -->
                <div class="mm-glass-card mm-card-ice">
                    <div class="mm-card-label mm-label-ice">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                             fill="none" stroke="currentColor" stroke-width="2.2"
                             stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                            <circle cx="12" cy="7" r="4"></circle>
                        </svg>
                        <span>PROFILE SUMMARY &amp; ASPIRATIONS</span>
                    </div>

                    <p class="mm-body-text">
                        Second-year B.E. Computer Science and Engineering student at the
                        <strong>College of Engineering, Guindy, Anna University</strong>,
                        aspiring to become a <strong>Software Developer</strong>.
                        Passionate about problem-solving and building practical applications,
                        I enjoy understanding how things work and continuously improving
                        through hands-on development.
                    </p>

                    <div class="mm-meta-split">
                        <div>
                            <span class="mm-sub-label">CORE INTERESTS</span>
                            <div class="mm-badge-group">
                                <span class="mm-skill-chip chip-ice">Data Structures &amp; Algorithms (DSA)</span>
                                <span class="mm-skill-chip chip-ice">Software Development</span>
                                <span class="mm-skill-chip chip-ice">Web Development</span>
                                <span class="mm-skill-chip chip-ice">Problem Solving &amp; Project Building</span>
                            </div>
                        </div>

                        <div>
                            <span class="mm-sub-label">CURRENTLY EXPLORING</span>
                            <div class="mm-badge-group">
                                <span class="mm-skill-chip chip-gold">Java Servlets &amp; Backend Development</span>
                                <span class="mm-skill-chip chip-gold">React.js &amp; Node.js</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Programming Languages & Technical Skills -->
                <div class="mm-glass-card mm-card-gold">
                    <div class="mm-card-label">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                             fill="none" stroke="currentColor" stroke-width="2.2"
                             stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <rect x="2" y="3" width="20" height="14" rx="2" ry="2"></rect>
                            <line x1="8" y1="21" x2="16" y2="21"></line>
                            <line x1="12" y1="17" x2="12" y2="21"></line>
                        </svg>
                        <span>PROGRAMMING LANGUAGES &amp; TECHNICAL ARSENAL</span>
                    </div>

                    <div class="mm-meta-split">
                        <div>
                            <span class="mm-sub-label">PROGRAMMING LANGUAGES</span>
                            <div class="mm-badge-group">
                                <span class="mm-skill-chip chip-gold">C</span>
                                <span class="mm-skill-chip chip-gold">C++</span>
                                <span class="mm-skill-chip chip-gold">Java</span>
                                <span class="mm-skill-chip chip-gold">Python</span>
                                <span class="mm-skill-chip chip-gold">JavaScript</span>
                            </div>
                        </div>

                        <div>
                            <span class="mm-sub-label">WEB &amp; TECHNICAL SKILLS</span>
                            <div class="mm-badge-group">
                                <span class="mm-skill-chip chip-ice">HTML</span>
                                <span class="mm-skill-chip chip-ice">CSS</span>
                                <span class="mm-skill-chip chip-ice">JSP</span>
                                <span class="mm-skill-chip chip-ice">Java Servlets</span>
                                <span class="mm-skill-chip chip-ice">DSA &amp; OOP</span>
                            </div>
                        </div>
                    </div>

                    <blockquote class="mm-philosophy-quote">
                        <span class="mm-sub-label">// DEVELOPER PHILOSOPHY</span>
                        &ldquo;Don't just make it work. Understand why it works,
                        build it with purpose, and keep making it better.&rdquo;
                    </blockquote>
                </div>

            </div>

        </div>

    </section>

    <!-- Console Footer -->
    <footer class="console-footer">
        <span>ARCHITECTURE: JAVA SERVLETS + APACHE TOMCAT</span>
        <span>WORD SEPARATOR: <strong>/</strong> &nbsp;|&nbsp; LETTER SEPARATOR: <strong>SPACE</strong></span>
    </footer>

</main>

<!-- Custom Error Popup (Handles Encode, Decode & Download Errors) -->
<c:if test="${not empty encodeError or not empty decodeError or not empty downloadError}">

    <div class="mm-error-overlay mm-error-visible" id="mmErrorPopup">

        <div class="mm-error-box"
             role="alertdialog"
             aria-modal="true"
             aria-labelledby="mmErrorTitle">

            <div class="mm-error-header">
                <span class="mm-error-icon">!</span>
                <span class="mm-error-brand">MORSEMATE // SYSTEM ALERT</span>
            </div>

            <div class="mm-error-content">

                <h2 id="mmErrorTitle">
                    <c:choose>
                        <c:when test="${not empty downloadError}">TELEMETRY DOWNLOAD FAILED</c:when>
                        <c:otherwise>SIGNAL VALIDATION FAILED</c:otherwise>
                    </c:choose>
                </h2>

                <c:choose>
                    <c:when test="${not empty encodeError}">
                        <p class="mm-error-message">
                            <c:out value="${encodeError}"/>
                        </p>
                        <p class="mm-error-code">MODULE: TEXT-TO-MORSE</p>
                    </c:when>

                    <c:when test="${not empty decodeError}">
                        <p class="mm-error-message">
                            <c:out value="${decodeError}"/>
                        </p>
                        <p class="mm-error-code">MODULE: MORSE-TO-TEXT</p>
                    </c:when>

                    <c:otherwise>
                        <p class="mm-error-message">
                            <c:out value="${downloadError}"/>
                        </p>
                        <p class="mm-error-code">MODULE: TELEMETRY DOWNLOAD RELAY</p>
                    </c:otherwise>
                </c:choose>

            </div>

            <button type="button"
                    class="mm-error-button"
                    onclick="closeMorseMateError()">
                ACKNOWLEDGE
            </button>

        </div>

    </div>

    <script>
        const mmErrorPopup = document.getElementById("mmErrorPopup");

        function closeMorseMateError() {
            mmErrorPopup.classList.remove("mm-error-visible");
        }

        mmErrorPopup.addEventListener("click", function(event) {
            if (event.target === mmErrorPopup) {
                closeMorseMateError();
            }
        });

        document.addEventListener("keydown", function(event) {
            if (event.key === "Escape") {
                closeMorseMateError();
            }
        });
    </script>

</c:if>

<!-- Custom Info / Clipboard / Download Popup -->
<div class="mm-error-overlay" id="mmInfoPopup">

    <div class="mm-error-box mm-info-box"
         id="mmInfoBox"
         role="dialog"
         aria-modal="true"
         aria-labelledby="mmInfoTitle">

        <div class="mm-error-header">
            <span class="mm-error-icon" id="mmInfoIcon">i</span>
            <span class="mm-error-brand" id="mmInfoBrand">MORSEMATE // TELEMETRY NOTICE</span>
        </div>

        <div class="mm-error-content">
            <h2 id="mmInfoTitle">SIGNAL BUFFERED</h2>
            <p class="mm-error-message" id="mmInfoMessage"></p>
            <p class="mm-error-code" id="mmInfoCode">MODULE: CLIPBOARD RELAY</p>
        </div>

        <button type="button"
                class="mm-error-button mm-info-button"
                id="mmInfoAckBtn"
                onclick="closeMorseMateInfo()">
            ACKNOWLEDGE
        </button>

    </div>

</div>

<!-- Navigation, Copy, Download & Info Popup Scripts -->
<script>
    function switchConsoleView(viewId, activeBtn) {
        document.querySelectorAll(".mm-view-section").forEach(function(section) {
            section.classList.remove("mm-view-active");
        });

        document.querySelectorAll(".mm-nav-btn").forEach(function(btn) {
            btn.classList.remove("mm-nav-active");
        });

        document.getElementById(viewId).classList.add("mm-view-active");
        activeBtn.classList.add("mm-nav-active");
    }

    const mmInfoPopup = document.getElementById("mmInfoPopup");
    const mmInfoBox = document.getElementById("mmInfoBox");
    const mmInfoIcon = document.getElementById("mmInfoIcon");
    const mmInfoBrand = document.getElementById("mmInfoBrand");
    const mmInfoTitle = document.getElementById("mmInfoTitle");
    const mmInfoMessage = document.getElementById("mmInfoMessage");
    const mmInfoCode = document.getElementById("mmInfoCode");
    const mmInfoAckBtn = document.getElementById("mmInfoAckBtn");

    function showMorseMateInfo(title, message, moduleCode, isWarning, customBrand) {
        mmInfoBrand.textContent = customBrand || (isWarning ? "MORSEMATE // SYSTEM ALERT" : "MORSEMATE // TELEMETRY NOTICE");
        mmInfoTitle.textContent = title;
        mmInfoMessage.textContent = message;
        mmInfoCode.textContent = "MODULE: " + moduleCode;

        if (isWarning) {
            mmInfoBox.classList.add("mm-info-warn");
            mmInfoIcon.textContent = "!";
        } else {
            mmInfoBox.classList.remove("mm-info-warn");
            mmInfoIcon.textContent = "i";
        }

        mmInfoPopup.classList.add("mm-error-visible");
        mmInfoAckBtn.focus();
    }

    function closeMorseMateInfo() {
        mmInfoPopup.classList.remove("mm-error-visible");
    }

    mmInfoPopup.addEventListener("click", function(event) {
        if (event.target === mmInfoPopup) {
            closeMorseMateInfo();
        }
    });

    document.addEventListener("keydown", function(event) {
        if (event.key === "Escape" && mmInfoPopup.classList.contains("mm-error-visible")) {
            closeMorseMateInfo();
        }
    });

    function copyMorse(cell) {
        let character = cell.querySelector("b").textContent;
        let morseCode = cell.querySelector("span").textContent;

        navigator.clipboard.writeText(morseCode)
            .then(() => {
                showMorseMateInfo(
                    "SIGNAL BUFFERED",
                    "Reference glyph '" + character + "' (" + morseCode + ") copied to clipboard.",
                    "ITU REFERENCE MATRIX",
                    false
                );
            })
            .catch(() => {
                showMorseMateInfo(
                    "CLIPBOARD RELAY FAILED",
                    "Unable to access system clipboard for Morse signal.",
                    "ITU REFERENCE MATRIX",
                    true
                );
            });
    }

    function copyOutput(elementId) {
        let outputElement = document.getElementById(elementId);
        let moduleName = (elementId === "encodedResult") ? "TEXT-TO-MORSE" : "MORSE-TO-TEXT";

        if (outputElement.querySelector(".placeholder-text")) {
            showMorseMateInfo(
                "NO ACTIVE TELEMETRY",
                "Transmit or decode a valid signal first before copying.",
                moduleName,
                true
            );
            return;
        }

        let outputText = outputElement.textContent.trim();

        navigator.clipboard.writeText(outputText)
            .then(() => {
                showMorseMateInfo(
                    "TELEMETRY COPIED",
                    "Signal '" + outputText + "' copied to clipboard.",
                    moduleName,
                    false
                );
            })
            .catch(() => {
                showMorseMateInfo(
                    "CLIPBOARD RELAY FAILED",
                    "Unable to copy output signal to clipboard.",
                    moduleName,
                    true
                );
            });
    }

    /* =========================================
       DOWNLOAD SERVLET HANDLER (SUCCESS & ERROR POPUPS)
    ========================================= */
    async function handleDownloadSubmit(event, formId, mode) {
        event.preventDefault();

        const form = document.getElementById(formId);
        const moduleName = (mode === "encode") ? "TEXT-TO-MORSE // DOWNLOAD" : "MORSE-TO-TEXT // DOWNLOAD";
        const downloadUrl = "${pageContext.request.contextPath}/download";

        const formData = new URLSearchParams(new FormData(form));
        formData.set("mode", mode);

        try {
            const response = await fetch(downloadUrl, {
                method: "POST",
                headers: {
                    "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8"
                },
                body: formData.toString()
            });

            const contentType = response.headers.get("Content-Type") || "";
            const disposition = response.headers.get("Content-Disposition") || "";

            // If DownloadServlet forwarded back to JSP due to validation/empty input error
            if (!response.ok || (contentType.includes("text/html") && !disposition.includes("attachment"))) {
                const htmlText = await response.text();
                const parser = new DOMParser();
                const doc = parser.parseFromString(htmlText, "text/html");

                const serverErrorEl = doc.querySelector("#mmErrorPopup .mm-error-message") ||
                                      doc.querySelector(".placeholder-text");
                const errorMsg = serverErrorEl
                    ? serverErrorEl.textContent.trim()
                    : "Unable to generate telemetry download. Please enter a valid input signal first.";

                showMorseMateInfo(
                    "SIGNAL VALIDATION FAILED",
                    errorMsg,
                    moduleName,
                    true,
                    "MORSEMATE // SYSTEM ALERT"
                );
                return;
            }

            // Extract filename from Content-Disposition header if provided by DownloadServlet
            let filename = (mode === "encode") ? "morsemate-encoded.txt" : "morsemate-decoded.txt";
            const filenameMatch = disposition.match(/filename\*?=(?:UTF-8''|")?([^";\n]+)/i);
            if (filenameMatch && filenameMatch[1]) {
                filename = decodeURIComponent(filenameMatch[1].replace(/"/g, "").trim());
            }

            const blob = await response.blob();
            const blobUrl = window.URL.createObjectURL(blob);
            const tempLink = document.createElement("a");
            tempLink.href = blobUrl;
            tempLink.download = filename;
            document.body.appendChild(tempLink);
            tempLink.click();
            tempLink.remove();
            window.URL.revokeObjectURL(blobUrl);

            showMorseMateInfo(
                "TELEMETRY EXPORTED",
                "Signal archive '" + filename + "' downloaded successfully.",
                moduleName,
                false,
                "MORSEMATE // TELEMETRY NOTICE"
            );

        } catch (err) {
            showMorseMateInfo(
                "DOWNLOAD RELAY FAILED",
                "Connection interrupted while contacting the download server.",
                moduleName,
                true,
                "MORSEMATE // SYSTEM ALERT"
            );
        }
    }


/* =========================================
   MORSEMATE // PLAY MORSE AUDIO
   Based on MorseAudioLab implementation
========================================= */

// YOUR ORIGINAL BEEP FUNCTION

function playBeep(audioContext, startTime, duration)
{
    const oscillator = audioContext.createOscillator();
    const gainNode = audioContext.createGain();

    oscillator.type = "sine";
    oscillator.frequency.value = 600;

    // FADE IN
    gainNode.gain.setValueAtTime(0, startTime);
    gainNode.gain.linearRampToValueAtTime(0.3, startTime + 0.005);

    // FADE OUT
    gainNode.gain.setValueAtTime(0.3, startTime + duration - 0.005);
    gainNode.gain.linearRampToValueAtTime(0, startTime + duration);

    oscillator.connect(gainNode);
    gainNode.connect(audioContext.destination);

    oscillator.start(startTime);
    oscillator.stop(startTime + duration);

    // Release audio nodes after playback
    oscillator.onended = function()
    {
        oscillator.disconnect();
        gainNode.disconnect();
    };
}


// YOUR ORIGINAL AUDIO CONTEXT TRACKER

let activeAudioContext = null;


// Identifies the latest playback request
let playbackRequest = 0;


// PANEL 01: TEXT TO MORSE

function playEncodedMorse()
{
    const outputElement = document.getElementById("encodedResult");

    // Check placeholder or empty output
    if (!outputElement ||
        outputElement.querySelector(".placeholder-text") ||
        !outputElement.textContent.trim())
    {
        showMorseMateInfo(
            "NO ACTIVE TELEMETRY",
            "Transmit a valid message first before playing its Morse signal.",
            "TEXT-TO-MORSE // PLAY MORSE",
            true
        );

        return;
    }

    const morse = outputElement.textContent.trim();

    // Validate Morse output
    if (!/^[.\-\s\/]+$/.test(morse) || !/[.-]/.test(morse))
    {
        showMorseMateInfo(
            "INVALID SIGNAL",
            "The generated output does not contain a valid Morse signal.",
            "TEXT-TO-MORSE // PLAY MORSE",
            true
        );

        return;
    }

    playMorseSequence(morse);
}


// PANEL 02: MORSE TO TEXT

function playIncomingMorse()
{
    const morseInput = document.getElementById("morse");

    const morse = morseInput.value.trim();

    // Check empty or invalid input
    if (!morse || !/^[.\-\s\/]+$/.test(morse) || !/[.-]/.test(morse))
    {
        showMorseMateInfo(
            "INVALID SIGNAL",
            "Enter a valid Morse signal before starting audio playback.",
            "MORSE-TO-TEXT // PLAY MORSE",
            true
        );

        return;
    }

    playMorseSequence(morse);
}


// YOUR ORIGINAL MORSE SEQUENCE FUNCTION
// Modified to accept dynamic Morse input

async function playMorseSequence(morse)
{
    const currentRequest = ++playbackRequest;

    // Stop previous playback
    if (activeAudioContext)
    {
        const previousContext = activeAudioContext;

        activeAudioContext = null;

        if (previousContext.state !== "closed")
        {
            try
            {
                await previousContext.close();
            }
            catch(error)
            {
                // Previous context may already be closed
            }
        }
    }

    // Ignore an older click if a newer click happened
    if (currentRequest !== playbackRequest)
    {
        return;
    }

    activeAudioContext = new AudioContext();

    const audioContext = activeAudioContext;

    // YOUR ORIGINAL TIMING
    const dotDuration = 0.1;

    let start = audioContext.currentTime + 0.2;

    for(let i = 0; i < morse.length; i++)
    {
        let duration;

        // DOT
        if(morse[i] == '.')
        {
            duration = dotDuration;

            playBeep(audioContext, start, duration);

            start += duration + dotDuration;
        }

        // DASH
        else if(morse[i] == '-')
        {
            duration = 3 * dotDuration;

            playBeep(audioContext, start, duration);

            start += duration + dotDuration;
        }

        // SPACE
        else if(morse[i] == ' ')
        {
            if(morse[i + 1] != '/')
            {
                // One unit was already added after the previous symbol.
                // Add two more units to make the total letter gap three.
                start += 2 * dotDuration;
            }
        }

        // WORD SPLIT
        else if(morse[i] == '/')
        {
            // One unit was already added after the previous symbol.
            // Add six more units to make the total word gap seven.
            start += 6 * dotDuration;

            // Skip the space after /
            if(morse[i + 1] == ' ')
            {
                i++;
            }
        }
    }
}

</script>

</body>
</html>