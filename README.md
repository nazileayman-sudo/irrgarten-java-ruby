# Irrgarten – Object-Oriented Labyrinth Game (Java & Ruby)

## Overview
Irrgarten is an object-oriented labyrinth game implemented in both Java and Ruby. The project models a turn-based game where players navigate a labyrinth, interact with monsters, and manage combat elements such as weapons and shields. Building the same domain model in two languages demonstrates adaptability, strong OOP fundamentals, and language-agnostic software design thinking.

## Features
- **Dual-language implementation**: Java and Ruby versions of the same game domain.
- **Domain modeling**: players, monsters, labyrinth, dice, weapons, shields, and game state.
- **Turn-based game flow**: game controller/UI logic separated from core domain rules.
- **Extensible OOP design**: clear entity responsibilities and reusable game abstractions.

## Technologies
- Java
- Ruby
- Object-Oriented Programming (encapsulation, inheritance, polymorphism)
- Console-based UI / text controller

## Project Structure
```text
irrgarten-java-ruby/
├── java/
│   ├── src/            # Java source code
│   └── docs/
├── ruby/
│   ├── lib/            # Ruby source code
│   └── docs/
├── docs/               # Shared documentation
├── .gitignore
└── README.md
```

## Installation
### Prerequisites
- Java JDK 11+ (or compatible)
- Ruby 3.0+ (or compatible)

### Clone
```bash
git clone <repository-url>
cd irrgarten-java-ruby
```

## Build
### Java
```bash
cd java
javac -d out $(find src -name "*.java")
```

### Ruby
Ruby does not require compilation.

## Usage
### Run Java version
```bash
cd java
java -cp out main.Main
```

### Run Ruby version
```bash
cd ruby
ruby lib/main/main.rb
```

## Learning Outcomes
- Applied OOP principles across two programming languages.
- Modeled a non-trivial domain with clear class responsibilities.
- Practiced separation of concerns between game logic, control flow, and UI.
- Improved ability to read, implement, and maintain multi-file codebases.

## Future Improvements
- Add automated tests (JUnit for Java, Minitest/RSpec for Ruby).
- Add a build tool for Java (Maven/Gradle).
- Create a unified game configuration format.
- Improve documentation with class diagrams and gameplay examples.

## Attribution
See [ATTRIBUTION.md](ATTRIBUTION.md) for course/student attribution notes.

## License
This project is licensed under the MIT License. See [LICENSE](LICENSE).
