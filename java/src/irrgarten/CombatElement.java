package irrgarten;

import irrgarten.Dice;
import irrgarten.Dice;

public abstract class CombatElement {
    private float effect;
    private int uses;
    
    public CombatElement(float effect, int uses){
        this.effect = effect;
        this.uses = uses;
    }
    
    protected float produceEffect(){
        float efecto = 0.0f;
        if (uses > 0) {
            uses--;
            efecto = effect;
        }
        return efecto;  
    }
    
    public boolean discard(){
        return Dice.discardElement(uses);
    }
    
    @Override
    public String toString() {
        return "[" + effect + ", " + uses + "]";
    }
}
