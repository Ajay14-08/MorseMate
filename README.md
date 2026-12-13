# MorseMate | Endurance Quantum Telemetry

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/JAVA-25-orange?style=for-the-badge&logo=openjdk&logoColor=white](https://img.shields.io/badge/JAVA-25-orange?style=for-the-badge\&logo=openjdk\&logoColor=white)" alt="Java 25"/>
&#x20; \<img src="[https://img.shields.io/badge/JAKARTA_SERVLETS-6.1-blue?style=for-the-badge](https://img.shields.io/badge/JAKARTA_SERVLETS-6.1-blue?style=for-the-badge)" alt="Jakarta Servlets 6.1"/>
&#x20; \<img src="[https://img.shields.io/badge/JSP\_%26_JSTL-3.0-purple?style=for-the-badge](https://img.shields.io/badge/JSP_%26_JSTL-3.0-purple?style=for-the-badge)" alt="JSP and JSTL"/>
&#x20; \<img src="[https://img.shields.io/badge/APACHE_TOMCAT-11-yellow?style=for-the-badge&logo=apachetomcat&logoColor=black](https://img.shields.io/badge/APACHE_TOMCAT-11-yellow?style=for-the-badge\&logo=apachetomcat\&logoColor=black)" alt="Apache Tomcat 11"/>
&#x20; \<img src="[https://img.shields.io/badge/MAVEN-WAR-red?style=for-the-badge&logo=apachemaven&logoColor=white](https://img.shields.io/badge/MAVEN-WAR-red?style=for-the-badge\&logo=apachemaven\&logoColor=white)" alt="Maven WAR"/>
\</p>

\<p align="center">
&#x20; \<strong>A Java Servlet-based Morse Code Encoder and Decoder inspired by the science-fiction film Interstellar.\</strong>
\</p>

\<p align="center">
&#x20; \<em>STAY // ENDURANCE // TESSERACT RELAY\</em>
\</p>

---

## 🌌 About the Project

**MorseMate** is a web-based Morse Code Encoder and Decoder built using Java Servlets, JSP, HTML, CSS and JavaScript.

The application allows users to convert plain text into International Morse Code and decode incoming Morse signals back into readable text.

More than a simple translator, MorseMate is designed as a futuristic communication console inspired by the visual atmosphere and communication concept of Christopher Nolan's *Interstellar*.

The project combines server-side Java processing with an interactive, space-themed interface to create an experience that feels like operating a communication terminal aboard the Endurance spacecraft.

### 🎬 Inspiration — Interstellar

The initial idea came from the memorable communication concept in *Interstellar*, where Cooper uses Morse Code to communicate important information to Murph across dimensions.

The idea of transmitting meaningful information through a simple sequence of dots and dashes inspired me to build an application around Morse communication.

I wanted to explore how a familiar concept like Morse Code could be transformed into a functional web application with a cinematic interface.

**The movie provided the inspiration; MorseMate is my own implementation and learning project.**

---

## 📸 Screenshots

### 01. Core System & Telemetry Modules

The main application interface, encoding and decoding panels, and the International Morse Code reference matrix.

\<p align="center">
&#x20; \<img src="screenshots/Home_Sections.png" alt="MorseMate core system and telemetry modules" width="100%"/>
\</p>

### 02. Project Briefing, Crew Dossier & System Alerts

The project explanation, developer profile, and application notification system.

\<p align="center">
&#x20; \<img src="screenshots/About_Sections_Updated.jpg" alt="MorseMate about sections and system alerts" width="100%"/>
\</p>

---

## ✨ Features

### 1. Text-to-Morse Encoding

- Converts alphanumeric text into International Morse Code.
- Supports English letters (A–Z) and numbers (0–9).
- Uses spaces to separate individual Morse characters.
- Uses `/` to represent word separation.

### 2. Morse-to-Text Decoding

- Converts valid Morse Code sequences into readable text.
- Supports letters, numbers and word delimiters.
- Handles invalid input through validation and notification messages.

### 3. Interactive Morse Reference Matrix

- Displays the International Morse Code reference for A–Z and 0–9.
- Provides quick access to individual Morse representations.
- Supports copying reference symbols directly from the matrix.

### 4. Morse Audio Playback

- Plays encoded Morse output as audio signals.
- Allows incoming Morse sequences to be played.
- Uses different signal and silence intervals to represent dots, dashes and character separation.
- Prevents overlapping playback requests.

### 5. Copy to Clipboard

- Copy encoded Morse output.
- Copy decoded plaintext.
- Copy individual Morse characters from the reference matrix.
- Displays notifications when an action is completed.

### 6. Download Signals

- Download encoded Morse output as a text file.
- Download decoded plaintext as a text file.
- Uses separate filenames for encoded and decoded results.

### 7. Input Validation & System Notifications

- Detects empty input.
- Rejects unsupported characters.
- Validates incoming Morse Code.
- Displays warning messages and success notifications through a custom popup interface.

### 8. Responsive, Space-Themed Interface

- Futuristic telemetry-console design.
- Dark cosmic background with blue and gold accents.
- Separate encoding and decoding panels.
- Mobile-friendly layout with a horizontally scrollable reference matrix.

### 9. About Project & About Me

- Explains the inspiration and development journey.
- Describes the application's capabilities and architecture.
- Includes developer information, technical interests and profile links.

---

## ⚙️ Technology Stack

| Technology           | Purpose                                       |
| -------------------- | --------------------------------------------- |
| Java 25              | Core application logic                        |
| Jakarta Servlets 6.1 | Handles HTTP requests and responses           |
| JSP                  | Server-rendered web pages                     |
| JSTL 3.0             | JSP tags and conditional rendering            |
| HTML5                | Application structure                         |
| CSS3                 | Styling and responsive interface              |
| JavaScript           | Browser interactions and Morse audio playback |
| Apache Maven         | Dependency management and WAR packaging       |
| Apache Tomcat 11     | Servlet container and application runtime     |
| Docker               | Containerization                              |
| Render               | Cloud deployment                              |

---

## 🏗️ Application Architecture

MorseMate follows a Servlet-based architecture in which the browser communicates with Java Servlets through HTTP requests.

The conversion logic is separated from the presentation layer using a dedicated Morse service.

### Request Flow

```text
             USER
               |
               v
       JSP / HTML INTERFACE
               |
               v
        HTTP POST REQUEST
               |
       +-------+-------+
       |               |
       v               v
  EncodeServlet   DecodeServlet
       |               |
       +-------+-------+
               |
               v
          MorseService
               |
       +-------+-------+
       |               |
       v               v
   TextToMorse     MorseToText
       |               |
       +-------+-------+
               |
               v
        PROCESSED RESULT
               |
               v
        JSP RESPONSE VIEW
               |
               v
        UPDATED INTERFACE
```

### How the Architecture Works

**1. Presentation Layer — JSP**

The JSP page provides the user interface for entering text, submitting Morse signals and displaying conversion results.

**2. Controller Layer — Java Servlets**

The servlets receive HTTP requests, retrieve submitted parameters and coordinate the required operations.

The main application endpoints are:

| Endpoint    | Responsibility                   |
| ----------- | -------------------------------- |
| `/`         | Loads the home page              |
| `/encode`   | Handles text-to-Morse conversion |
| `/decode`   | Handles Morse-to-text conversion |
| `/download` | Handles result downloads         |

**3. Service Layer — MorseService**

The `MorseService` class contains the conversion logic.

It provides separate encoding and decoding operations, keeping the core conversion process independent of the JSP interface.

**4. Data Mapping — HashMaps**

The application uses mappings between alphanumeric characters and their Morse representations.

- Text-to-Morse mapping
- Morse-to-text mapping

This allows the conversion service to retrieve the corresponding representation efficiently.

**5. Response Layer**

After processing, the servlet makes the result available to the JSP page for display.

---

## 🔤 Morse Code Representation

MorseMate follows the International Morse Code representation for English letters and numbers.

| Symbol | Meaning                    |
| ------ | -------------------------- |
| `.`    | Dot                        |
| `-`    | Dash                       |
| Space  | Separates Morse characters |
| `/`    | Separates words            |

### Example

**Plaintext:**

```text
HELLO WORLD 2026
```

**Morse Code:**

```text
.... . .-.. .-.. --- / .-- --- .-. .-.. -.. / ..--- ----- ..--- -....
```

The same Morse sequence can be entered into the decoder to retrieve the original message.

---

## 📂 Project Structure

```text
MorseMate/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── ... Java Servlets and MorseService
│       │
│       └── webapp/
│           ├── WEB-INF/
│           │   └── views/
│           │       └── index.jsp
│           │
│           └── style.css
│
├── screenshots/
│   ├── Home.png
│   ├── Encode.png
│   ├── Decode.png
│   ├── ITU_Reference_Matrix.png
│   ├── Popups.png
│   ├── About_Project.png
│   ├── About_Me.png
│   ├── Home_Sections.png
│   └── About_Sections_Updated.jpg
│
├── pom.xml
├── Dockerfile
└── README.md
```

*The Java package directories are abbreviated here to keep the structure readable.*

---

## 🚀 Getting Started

Follow these steps to run MorseMate on your local machine.

### Prerequisites

Install the following before starting:

- **JDK 25** — Java Development Kit
- **Apache Maven** — Build and dependency management
- **Apache Tomcat 11** — Servlet container
- **Git** — To clone the repository
- **IntelliJ IDEA** or another Java IDE

You can verify your Java and Maven installations using:

```bash
java -version
mvn -version
```

### Step 1 — Clone the Repository

Open your terminal or PowerShell and execute:

```bash
git clone https://github.com/Ajay14-08/MorseMate.git
```

Navigate into the project directory:

```bash
cd MorseMate
```

### Step 2 — Open the Project

Open the cloned `MorseMate` folder in IntelliJ IDEA.

Allow Maven to load the dependencies from `pom.xml`.

Make sure the project SDK is configured to use JDK 25.

### Step 3 — Build the Application

Run the following command from the project root:

```bash
mvn clean package
```

Maven will:

1. Clean previous build files.
2. Compile the Java source files.
3. Resolve the required dependencies.
4. Package the application as a WAR file.

After a successful build, the generated WAR file will be available at:

```text
target/morsemate-1.0-SNAPSHOT.war
```

### Step 4 — Deploy on Apache Tomcat

1. Locate your Apache Tomcat installation directory.
2. Open its `webapps` folder.
3. Copy `morsemate-1.0-SNAPSHOT.war` into that folder.
4. Optionally rename the copied file to `MorseMate.war`.
5. Start Tomcat using the startup script in its `bin` directory.

On Windows, you can start Tomcat using:

```bat
startup.bat
```

Open your browser and visit:

```text
http://localhost:8080/MorseMate/
```

If you kept the original WAR filename, use:

```text
http://localhost:8080/morsemate-1.0-SNAPSHOT/
```

**Note:** The URL assumes Tomcat is using its default port, 8080. If your configuration uses another port, replace it accordingly.

---

## 💻 Running from IntelliJ IDEA

If you prefer working directly in IntelliJ IDEA:

1. Open the MorseMate Maven project.
2. Configure JDK 25 as the project SDK.
3. Reload the Maven project.
4. Run `mvn clean package` from the integrated terminal.
5. Deploy the generated WAR file to Apache Tomcat 11.
6. Start Tomcat and open the application in your browser.

This approach lets you edit the JSP, CSS and Java files, rebuild the WAR and test the updated application locally.

---

## 🧭 How to Use MorseMate

### Encode a Message

1. Open the Text-to-Morse panel.
2. Enter a message containing letters and numbers.
3. Select **Transmit Signal**.
4. View the generated Morse Code.
5. Use Copy, Download or Play Morse to interact with the result.

### Decode a Morse Signal

1. Open the Morse-to-Text panel.
2. Enter Morse Code using dots and dashes.
3. Separate individual characters using spaces.
4. Use `/` to separate words.
5. Select **Decode Signal**.
6. View the decoded plaintext.

### Explore the Reference Matrix

1. Open the ITU Morse Reference Matrix.
2. Find the required letter or number.
3. Select its reference entry to copy the corresponding Morse representation.

### Play Morse Audio

Use the Play Morse button to hear the encoded output or incoming Morse sequence.

### Download Results

Use the Download button to save the generated result as a text file.

---

## 🛡️ Input Validation

MorseMate provides input validation to prevent unsupported data from being processed as valid Morse communication.

Examples of invalid input include:

- Empty submissions.
- Unsupported special characters in plaintext.
- Invalid characters in Morse input.
- Morse sequences that cannot be decoded.

The application displays system notifications to communicate validation failures and successful operations.

---

## 🧠 What I Learned

Building MorseMate helped me understand how a Java web application works beyond writing standalone Java programs.

Some of the key concepts I explored were:

- Handling HTTP requests and responses using Java Servlets.
- Understanding the request-response lifecycle.
- Using POST requests to submit form data.
- Separating business logic from the presentation layer.
- Implementing text conversion using HashMaps.
- Passing processed data from Servlets to JSP.
- Using JSTL for server-side rendering and conditional output.
- Packaging a Java web application using Maven.
- Deploying a WAR application on Apache Tomcat.
- Working with HTML, CSS and JavaScript for browser interactions.
- Using Docker and Render as part of the deployment workflow.
- Managing source code and project updates using Git and GitHub.

The project began as a Java console-based Morse Code conversion idea and gradually evolved into a full-stack Java web application.

---

## 🔮 Future Improvements

Some possible directions for future development include:

- Expand language and character support.
- Add more advanced Morse audio controls.
- Improve accessibility and keyboard navigation.
- Add additional communication modes.
- Introduce automated testing for conversion and validation logic.

---

## 👨‍💻 About the Developer

**Ajay Sundaram A**

B.E. Computer Science and Engineering student at the College of Engineering, Guindy, Anna University.

Interested in software development, problem-solving, Java, C++, data structures and building practical applications.

This project represents my exploration of Java-based web development and my attempt to turn a creative idea into a working application.

\<p align="center">   \<a href="[https://github.com/Ajay14-08](https://github.com/Ajay14-08)">     \<img src="[https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white](https://img.shields.io/badge/GitHub-181717?style=for-the-badge\&logo=github\&logoColor=white)" alt="GitHub"/>   \</a>   \<a href="[https://www.linkedin.com/in/ajay-sundaram-a-a342a0379/](https://www.linkedin.com/in/ajay-sundaram-a-a342a0379/)">     \<img src="[https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge\&logo=linkedin\&logoColor=white)" alt="LinkedIn"/>   \</a> \</p>

---

## 🙏 Acknowledgements

- Inspired by the communication concept in Christopher Nolan's *Interstellar*.
- International Morse Code reference conventions.
- Java, Jakarta Servlet, JSP and Apache Tomcat documentation.

---

\<p align="center">
&#x20; \<strong>STAY // ENDURANCE // TESSERACT RELAY\</strong>
&#x20; \<br/>
&#x20; \<em>Built to explore communication through dots and dashes.\</em>
\</p>
