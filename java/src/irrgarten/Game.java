package irrgarten;

import java.util.ArrayList;

public class Game {

    // Constantes
    private static final int MAX_ROUNDS = 10;

    // Atributos
    private ArrayList<Player> players;
    private ArrayList<Monster> monsters;
    private int currentPlayerIndex;
    private Player currentPlayer;
    private Labyrinth labyrinth;
    private String log;

    // Constructor
    public Game(int nPlayers) {
        players = new ArrayList<>();

        for (int i = 0; i < nPlayers; i++) {
            int strength = Dice.randomStrength();
            int intelligence = Dice.randomIntelligence();
            Player player = new Player(i, strength, intelligence);
            players.add(player);
        }

        monsters = new ArrayList<>();

        currentPlayerIndex = Dice.whoStarts(nPlayers);
        currentPlayer = players.get(currentPlayerIndex);

        labyrinth = new Labyrinth(10, 10, 5, 5);

        log = "";

        configureLabyrinth();
        labyrinth.spreadPlayers(players);

        labyrinth.addBlock(Orientation.VERTICAL, 3, 4, 2);
        labyrinth.addBlock(Orientation.VERTICAL, 2, 1, 4);
        labyrinth.addBlock(Orientation.HORIZONTAL, 5, 5, 3);
        labyrinth.addBlock(Orientation.HORIZONTAL, 3, 4, 2);
    }

    // Métodos públicos
    public boolean finished() {
        return labyrinth.haveAWinner();
    }

    public Gamestate getGamestate() {
        return new Gamestate(
                labyrinth.toString(),
                players.toString(),
                monsters.toString(),
                currentPlayerIndex,
                false,
                log
        );
    }

    public void configureLabyrinth() {
        Monster m1 = new Monster("M1", Dice.randomIntelligence(), Dice.randomStrength());
        labyrinth.addMonster(2, 3, m1);
        monsters.add(m1);

        Monster m2 = new Monster("M2", Dice.randomIntelligence(), Dice.randomStrength());
        labyrinth.addMonster(5, 7, m2);
        monsters.add(m2);

        Monster m3 = new Monster("M3", Dice.randomIntelligence(), Dice.randomStrength());
        labyrinth.addMonster(7, 4, m3);
        monsters.add(m3);
    }

    public void nextPlayer() {
        currentPlayerIndex = (currentPlayerIndex + 1) % players.size();
        currentPlayer = players.get(currentPlayerIndex);
    }

    // LOGS
    private void logPlayerWon() { log += "Player ganó el combate\n"; }
    private void logMonsterWon() { log += "Monster ganó el combate\n"; }
    private void logResurrected() { log += "Player revivió\n"; }
    private void logPlayerSkipTurn() { log += "Player se saltó su turno\n"; }
    private void logPlayerNoOrders() { log += "Player no siguió las órdenes\n"; }
    private void logNoMonster() { log += "Player se movió a una celda sin monstruo\n\n"; }

    private void logRounds(int rounds, int max) {
        log += rounds + " rondas de " + max + "\n";
    }

    public boolean nextStep(Orientation preferredDirection) {
        log = "";

        boolean dead = currentPlayer.isDead();

        if (!dead) {
            Orientation direction = actualDirection(preferredDirection);

            if (direction != preferredDirection) {
                logPlayerNoOrders();
            }

            Monster monster = labyrinth.putPlayer(direction, currentPlayer);

            if (monster == null) {
                logNoMonster();
            } else {
                int winner = combat(monster);
                manageReward(winner);
            }

        } else {
            manageResurrection();
        }

        boolean endGame = finished();

        if (!endGame) {
            nextPlayer();
        }

        return endGame;
    }

    public Orientation actualDirection(Orientation preferredDirection) {
        int currentRow = currentPlayer.getRow();
        int currentCol = currentPlayer.getCol();

        ArrayList<Orientation> validMoves =
                labyrinth.validMoves(currentRow, currentCol);

        return currentPlayer.move(preferredDirection, validMoves);
    }

    public int combat(Monster monster) {
        int rounds = 0;
        int winner = GameCharacter.PLAYER;

        int playerAttack = currentPlayer.attack();
        boolean lose = monster.defend(playerAttack);

        while (!lose && rounds < MAX_ROUNDS) {
            winner = GameCharacter.MONSTER;
            rounds++;

            int monsterAttack = monster.attack();
            lose = currentPlayer.defend(monsterAttack);

            if (!lose) {
                playerAttack = currentPlayer.attack();
                winner = GameCharacter.PLAYER;
                lose = monster.defend(playerAttack);
            }
        }

        logRounds(rounds, MAX_ROUNDS);
        return winner;
    }

    public void manageReward(int winner) {
        if (winner == GameCharacter.PLAYER) {
            currentPlayer.receiveReward();
            logPlayerWon();
        } else {
            logMonsterWon();
        }
    }

    public void manageResurrection() {
        boolean resurrect = Dice.resurrectPlayer();

        if (resurrect) {
            currentPlayer.resurrect();
            logResurrected();
        } else {
            logPlayerSkipTurn();
        }
    }
}
