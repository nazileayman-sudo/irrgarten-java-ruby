package irrgarten;

public class Monster {

    private static final int INITIAL_HEALTH = 5;

    private String name;
    private float intelligence;
    private int health;
    private float strength;

    private int row;
    private int col;

    // Constructor
    public Monster(String name, float intelligence, float strength) {
        this.name = name;
        this.intelligence = intelligence;
        this.strength = strength;

        this.health = INITIAL_HEALTH;

        // Igual que en Ruby: empieza fuera del laberinto
        this.row = -1;
        this.col = -1;
    }

    // Getters
    public int getRow() { return row; }
    public int getCol() { return col; }
    public int getHealth() { return health; }
    public float getStrength() { return strength; }

    public boolean isDead() {
        return health <= 0;
    }

    public float attack() {
        return Dice.intensity(strength);
    }

    public void setPos(int row, int col) {
        this.row = row;
        this.col = col;
    }

    public void gotWounded() {
        health -= 1;
    }

    // Devuelve true si el monstruo muere tras defender
    public boolean defend(float receivedAttack) {
        boolean dead = isDead();

        if (!dead) {
            float defensiveEnergy = Dice.intensity(strength);

            if (defensiveEnergy < receivedAttack) {
                gotWounded();
                dead = isDead();
            }
        }

        return dead;
    }

    @Override
    public String toString() {
        return "Monster{row=" + row +
               ", col=" + col +
               ", health=" + health +
               ", strength=" + strength + "}";
    }
}
