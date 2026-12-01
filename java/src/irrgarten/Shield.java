package irrgarten;

public class Shield extends CombatElement
{
    // CONSTRUCTOR
    public Shield(float protection, int uses) {
        super(protection, uses);
    }

    // METODO PARA CREAR UN ESCUHDO POR DEFECTO
    public Shield() {
        super(Dice.shieldPower(), Dice.usesLeft());       
    }

    // METODO DEFENDER
    public float defend() {
       return this.produceEffect();
    }

    // METODO TOSTRING
    @Override
    public String toString() {
        return "S" + super.toString();
    }
}
