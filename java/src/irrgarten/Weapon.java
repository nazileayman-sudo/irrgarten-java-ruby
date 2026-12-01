package irrgarten;

public class Weapon extends CombatElement {
    
    private int color;

    // CONSTRUCTOR
    public Weapon(float power, int uses) {
        super(power, uses);
        color = 0;
    }
    
    public Weapon(float power, int uses, int color) {
        super(power, uses);
        this.color = color;
    }

    // METODO PARA CREAR UN ARMA POR DEFECTO
    public Weapon() {
        super(Dice.weaponPower(), Dice.usesLeft());       
    }

    // METODO ATACAR
    public float attack() {
       return this.produceEffect();
    }

    // METODO TOSTRING
    @Override
    public String toString() {
        return "W" + super.toString() + " " + color;
    }
}
