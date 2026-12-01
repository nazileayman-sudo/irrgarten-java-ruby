package irrgarten;

import java.util.ArrayList;

public class Player {
    
    // Constantes de clase 
    private static final int MAX_WEAPONS = 5;  
    private static final int MAX_SHIELDS = 5;  
    private static final int HITS2LOSE = 3;    

    // Atributos
    private String name;
    private int row;
    private int col;
    private float health;
    private float strength;
    private float intelligence;
    private ArrayList<Weapon> weapons;
    private ArrayList<Shield> shields;
    private int consecutiveHits;

    // CONSTRUCTOR
    public Player(int playerNumber, float strength, float intelligence) {
        this.name = "Player " + playerNumber;
        this.health = 100.0f;  
        this.strength = strength;
        this.intelligence = intelligence;
        this.weapons = new ArrayList<>();
        this.shields = new ArrayList<>();
        this.consecutiveHits = 0;
        this.row = -1;
        this.col = -1;
    }

    // METODOS
    public void resurrect() {
        weapons.clear();
        shields.clear();
        health = 100.0f;  
        consecutiveHits = 0;
    }

    public void setPos(int row, int col) {
        this.row = row;
        this.col = col;
    }

    public boolean dead() {
        return health <= 0;
    }

    public float attack() {
        return strength + sumWeapons();
    }

    public boolean defend(float receivedAttack) {
        throw new UnsupportedOperationException();
    }

    @Override
    public String toString() {
        return "Player{" +
                "name='" + name + '\'' +
                ", row=" + row +
                ", col=" + col +
                ", health=" + health +
                ", strength=" + strength +
                ", intelligence=" + intelligence +
                ", consecutiveHits=" + consecutiveHits +
                ", weapons=" + weapons +
                ", shields=" + shields +
                '}';
    }

    public Weapon newWeapon() {
        throw new UnsupportedOperationException();
    }

    public Shield newShield() {
        throw new UnsupportedOperationException();
    }

    public float defensiveEnergy() {
        return intelligence + sumShields();
    }

    public void resetHits() {
        consecutiveHits = 0;
    }

    public void gotWounded() {
        health--;
    }

    public void incConsecutiveHits() {
        consecutiveHits++;
    }

    public float sumWeapons() {
        float sum = 0;
        for (Weapon w : weapons) {
            sum += w.attack();
        }
        return sum;
    }

    public float sumShields() {
        float sum = 0;
        for (Shield s : shields) {
            sum += s.protect();
        }
        return sum;
    }
    
    public Directions move(Directions direction,
                           ArrayList<Directions> validMoves){
        // Paso 1.1
        int size = validMoves.size();
        
        // Paso 1.2
        boolean contained = validMoves.contains(direction);
        
        // ALT
        if ((size>0) && !contained){
            // Paso 1.3
            Directions firstElement = validMoves.get(0);
            
            // Paso 1.4
            return firstElement;
        } else {
            // Paso 1.5
            return direction;
        }
    }
    // Método receiveReward
    public void receiveReward() {
        int wReward = Dice.weaponsReward();
        int sReward = Dice.shieldsReward();

        for (int i = 0; i < wReward; i++) {
            Weapon wnew = newWeapon();
            receiveWeapon(wnew);
        }

        for (int i = 0; i < sReward; i++) {
            Shield snew = newShield();
            receiveShield(snew);
        }

        int extraHealth = Dice.healthReward();
        health += extraHealth;
    }

    // Método receiveWeapon
    public void receiveWeapon(Weapon w) {
        for (int i = weapons.size() - 1; i >= 0; i--) {
            Weapon wi = weapons.get(i);
            wi.next();
            boolean discard = wi.discard();
            if (discard) {
                weapons.remove(i);
            }
        }

        int size = weapons.size();
        if (size < MAX_WEAPONS) {
            weapons.add(w);
        }
    }

    // Método receiveShield
    public void receiveShield(Shield s) {
        for (int i = shields.size() - 1; i >= 0; i--) {
            Shield si = shields.get(i);
            si.next();
            boolean discard = si.discard();
            if (discard) {
                shields.remove(i);
            }
        }

        int size = shields.size();
        if (size < MAX_SHIELDS) {
            shields.add(s);
        }
    }

    // Método manageHit
    public boolean manageHit(float receivedAttack) {
        float defense = defensiveEnergy();
        boolean lose;

        if (defense < receivedAttack) {
            gotWounded();
            incConsecutiveHits();
        }

        if (consecutiveHits == HITS2LOSE || dead()) {
            resetHits();
            lose = true;
        } else {
            lose = false;
        }

        return lose;

    }
}
