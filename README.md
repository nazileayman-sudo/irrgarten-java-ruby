# Irrgarten (Java and Ruby)

Irrgarten is a turn-based labyrinth game. I implemented the same game in Java and in Ruby, mainly to practice object-oriented design and to see how the same domain model looks in two different languages.

## What's inside

- `java/src/`: the Java implementation, including the game model, controller and a text UI.
- `ruby/lib/`: the Ruby implementation of the same game.
- The game has players, monsters, a labyrinth, dice, weapons and shields.

## Build

For Java you need a JDK:

```bash
cd java
javac -d out $(find src -name "*.java")
```

Ruby does not need a build step.

## Run

Java:

```bash
cd java
java -cp out main.Main
```

Ruby:

```bash
cd ruby
ruby lib/main/main.rb
```

## Notes

The two versions are not a line-by-line translation. I kept the same game rules but adapted the code to the language. The Java version uses a simple text controller; the Ruby version has a small text UI.

## License

MIT — see [LICENSE](LICENSE).
