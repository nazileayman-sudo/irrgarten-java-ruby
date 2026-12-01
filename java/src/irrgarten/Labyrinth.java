package Irrgarten;
        
public class Labyrinth {
    
    // ATRIBUTOS DE CLASE
    private static final char BLOCK_CHAR = 'X';
    private static final char EMPTY_CHAR = '-';
    private static final char MONSTER_CHAR = 'M';
    private static final char COMBAT_CHAR = 'C';
    private static final char EXIT_CHAR = 'E';
    private static final int ROW = 0;
    private static final int COL = 1;

    // ATRIBUTOS DE INSTANCIA
    private int nRows;
    private int nCols;
    private int exitRow;
    private int exitCol;

    private char[][] labyrinth;
    private Monster[][] monsters;
    private Player[][] players;

    // CONSTRUCTOR
    public Labyrinth(int nRows, int nCols, int exitRow, int exitCol) {
        this.nRows = nRows;
        this.nCols = nCols;
        this.exitRow = exitRow;
        this.exitCol = exitCol;

        labyrinth = new char[nRows][nCols];
        monsters = new Monster[nRows][nCols];
        players = new Player[nRows][nCols];

        for (int i = 0; i < nRows; i++) {
            for (int j = 0; j < nCols; j++) {
                labyrinth[i][j] = EMPTY_CHAR;
            }
        }

        labyrinth[exitRow][exitCol] = EXIT_CHAR;
    }

    public boolean haveAWinner() {
        for (Player[] rowPlayers : players) {
            for (Player player : rowPlayers) {
                if (player != null) {
                    int row = player.getRow();
                    int col = player.getCol();
                    if (row == exitRow && col == exitCol) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    @Override
    public String toString() {
        StringBuilder result = new StringBuilder();
        for (int i = 0; i < nRows; i++) {
            for (int j = 0; j < nCols; j++) {
                result.append(labyrinth[i][j]);
            }
            result.append("\n");
        }
        return result.toString();
    }

    public void addMonster(int row, int col, Monster monster) {
        if (posOk(row, col) && emptyPos(row, col)) {
            labyrinth[row][col] = MONSTER_CHAR;
            monsters[row][col] = monster;
            monster.setPos(row, col);
        }
    }

    public boolean posOk(int row, int col) {
        return row >= 0 && row < nRows && col >= 0 && col < nCols;
    }

    public boolean emptyPos(int row, int col) {
        return labyrinth[row][col] == EMPTY_CHAR;
    }

    public boolean monsterPos(int row, int col) {
        return labyrinth[row][col] == MONSTER_CHAR;
    }

    public boolean exitPos(int row, int col) {
        return labyrinth[row][col] == EXIT_CHAR;
    }

    public boolean combatPos(int row, int col) {
        return labyrinth[row][col] == COMBAT_CHAR;
    }

    public boolean canStepOn(int row, int col) {
        return posOk(row, col) && 
              (emptyPos(row, col) || monsterPos(row, col) || exitPos(row, col));
    }

    public void updateOldPos(int row, int col) {
        if (posOk(row, col)) {
            if (combatPos(row, col)) {
                labyrinth[row][col] = MONSTER_CHAR;
            } else {
                labyrinth[row][col] = EMPTY_CHAR;
            }
        }
    }

    public int[] dir2Pos(int row, int col, Directions direction) {
        int newRow = row;
        int newCol = col;

        switch (direction) {
            case UP:    newRow--; break;
            case DOWN:  newRow++; break;
            case LEFT:  newCol--; break;
            case RIGHT: newCol++; break;
        }

        return new int[]{newRow, newCol};
    }

    public int[] randomEmptyPos() {
        while (true) {
            int[] pos = Dice.randomPos(nCols);
            if (emptyPos(pos[0], pos[1])) {
                return pos;
            }
        }
    }

    public void spreadPlayers(Player[] playersList) {
        for (Player p : playersList) {
            int[] pos = randomEmptyPos();
            putPlayer2D(-1, -1, pos[0], pos[1], p);
        }
    }

    public Monster putPlayer(Directions direction, Player player) {
        int oldRow = player.getRow();
        int oldCol = player.getCol();
        int[] newPos = dir2Pos(oldRow, oldCol, direction);
        return putPlayer2D(oldRow, oldCol, newPos[0], newPos[1], player);
    }

    public void addBlock(Orientation orientation, int startRow, int startCol, int length) {
        int incRow = (orientation == Orientation.VERTICAL) ? 1 : 0;
        int incCol = (orientation == Orientation.VERTICAL) ? 0 : 1;

        int row = startRow;
        int col = startCol;

        while (posOk(row, col) && emptyPos(row, col) && length > 0) {
            labyrinth[row][col] = BLOCK_CHAR;
            length--;
            row += incRow;
            col += incCol;
        }
    }

    public Monster putPlayer2D(int oldRow, int oldCol, int row, int col, Player player) {
        Monster output = null;

        if (canStepOn(row, col)) {
            if (posOk(row, col) && posOk(oldRow, oldCol)) {
                Player p = players[oldRow][oldCol];
                if (p == player) {
                    updateOldPos(oldRow, oldCol);
                    players[oldRow][oldCol] = null;
                }
            }

            if (monsterPos(row, col)) {
                labyrinth[row][col] = COMBAT_CHAR;
                output = monsters[row][col];
            } else {
                int number = player.getNumber();
                labyrinth[row][col] = (char) ('0' + number);
            }

            players[row][col] = player;
            player.setPos(row, col);
        }

        return output;
    }

    public Directions validMoves(int row, int col) {
        Directions output = new java.util.ArrayList<>();

        if (canStepOn(row + 1, col)) output.add(Directions.DOWN);
        if (canStepOn(row - 1, col)) output.add(Directions.UP);
        if (canStepOn(row, col + 1)) output.add(Directions.RIGHT);
        if (canStepOn(row, col - 1)) output.add(Directions.LEFT);

        return output;
    }
}
