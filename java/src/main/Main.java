package main;

import irrgarten.Weapon;
import java.util.ArrayList;

public class Main {

    public static void main(String[] args) {

       /* System.out.println("=== Pruebas de enumerados ===");
        System.out.println("Direcciones: " +
                Directions.LEFT + ", " + Directions.RIGHT + ", " +
                Directions.UP + ", " + Directions.DOWN);

        System.out.println("Orientaciones: " +
                Orientation.VERTICAL + ", " + Orientation.HORIZONTAL);

        System.out.println("Personajes: " +
                Game_character.PLAYER + ", " + Game_character.MONSTER);

        System.out.println("\n=== Pruebas de Weapon ===");
        Weapon w1 = new Weapon(2.0f, 5);
        Weapon w2 = new Weapon(1.5f, 0);
        System.out.println("w1: " + w1);
        System.out.println("w2: " + w2);
        System.out.println("w1 attack: " + w1.attack());
        System.out.println("w1 tras atacar: " + w1);
        System.out.println("w2 attack (sin usos): " + w2.attack());
        System.out.println("Descartar w1? " + w1.discard());
        System.out.println("Descartar w2? " + w2.discard());

        System.out.println("\n=== Pruebas de Shield ===");
        Shield s1 = new Shield(3.0f, 4);
        Shield s2 = new Shield(1.0f, 0);
        System.out.println("s1: " + s1);
        System.out.println("s2: " + s2);
        System.out.println("s1 protect: " + s1.protect());
        System.out.println("s1 tras proteger: " + s1);
        System.out.println("s2 protect (sin usos): " + s2.protect());
        System.out.println("Descartar s1? " + s1.discard());
        System.out.println("Descartar s2? " + s2.discard());

        System.out.println("\n=== Pruebas de Dice ===");
        int nPruebas = 100;
        int resurrectCount = 0;

        for (int i = 0; i < nPruebas; i++) {
            if (Dice.resurrectPlayer()) {
                resurrectCount++;
            }
        }

        double prob = (resurrectCount * 100.0 / nPruebas);
        System.out.printf("Probabilidad practica de resurreccion (~30%% esperado)\n", prob);

        System.out.println("Posicion aleatoria (max 10): " + Arrays.toString(Dice.randomPos(10)));
        System.out.println("Jugador inicial (4 jugadores): " + Dice.whoStarts(4));
        System.out.println("Inteligencia aleatoria: " + Dice.randomIntelligence());
        System.out.println("Fuerza aleatoria: " + Dice.randomStrength());
        System.out.println("Recompensa armas: " + Dice.weaponsReward());
        System.out.println("Recompensa escudos: " + Dice.shieldsReward());
        System.out.println("Recompensa salud: " + Dice.healthReward());
        System.out.println("Potencia de arma: " + Dice.weaponPower());
        System.out.println("Potencia de escudo: " + Dice.shieldPower());
        System.out.println("Usos restantes: " + Dice.usesLeft());
        System.out.println("Intensidad con competencia 5.0: " + Dice.intensity(5.0f));
        System.out.println("Descartar elemento con 3 usos? " + Dice.discardElement(3));
        System.out.println("Descartar elemento sin usos? " + Dice.discardElement(0));

        System.out.println("\n=== Prueba de GameState ===");
        Gamestate gs = new Gamestate("Lab1", "P1,P2", "M1,M2", 0, false, "Inicio del juego");

        System.out.println("Labyrinth: " + gs.getLabyrinth());
        System.out.println("Players: " + gs.getPlayers());
        System.out.println("Monsters: " + gs.getMonsters());
        System.out.println("Current Player: " + gs.getCurrentPlayer());
        System.out.println("Winner?: " + gs.isWinner());
        System.out.println("Log: " + gs.getLog());

        System.out.println("\n=== Fin de las pruebas ===");*/
       
       Weapon w = new Weapon(3.5f,2);
       
       Weapon w2 = new Weapon();
       
       Weapon w3 = new Weapon(3.1f, 6, 155);
       
       float ataque1 = w.attack();
       
       float ataque2 = w2.attack();
       
       System.out.println(ataque1);
       System.out.println(ataque2);
       
       boolean descartar = w.discard();
       
       System.out.println(descartar);
       
       System.out.println(w.toString());
       System.out.println(w2.toString());
       System.out.println(w3.toString());
       
    }
}
