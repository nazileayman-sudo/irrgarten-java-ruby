package irrgarten;

import java.util.Random; // Clase random

public class Dice {

    // ATRIBUTOS DE CLASE   
    static private int MAX_USES = 5;                // usos maximos armas y escudos
    static private float MAX_INTELLIGENCE = 10.0f; // valor maximo inteligencia monstruos y jugador
    static private float MAX_STRENGTH = 10.0f;     // valor maximo fuerza monstruos y jugador
    static private float RESURRECT_PROB = 0.3f;    // probabilidad de que el jugador sea resucitado cada turno
    static private int WEAPONS_REWARD = 2;         // maximas armas recibidas al ganar combate
    static private int SHIELDS_REWARD = 3;         // maximos escudos recibidos al ganar combate
    static private int HEALTH_REWARD = 5;          // maximas unidades de salud recibidas al ganar combate
    static private float MAX_ATTACK = 3.0f;        // potencia maxima armas
    static private float MAX_SHIELD = 2.0f;        // potencia maxima escudos

    static private Random generator = new Random(); // objeto de la clase random

    // METODOS DE CLASE

    // devuelve un valor aleatorio de inteligencia
    public static float randomIntelligence() {
        return Dice.generator.nextFloat() * Dice.MAX_INTELLIGENCE;
    }

    // devuelve un valor aleatorio de fuerza
    public static float randomStrength() {
        return Dice.generator.nextFloat() * Dice.MAX_STRENGTH;
    }

    // devuelve un numero de filas y columnas
    public static int[] randomPos(int max) {
        int fila = Dice.generator.nextInt(max + 1);
        int columna = Dice.generator.nextInt(max + 1);
        return new int[]{fila, columna};
    }

    // Indice del jugador que comenzara la partida
    public static int whoStarts(int nplayers) {
        return Dice.generator.nextInt(nplayers + 1);
    }

    // Indica si el jugador muerto debe resucitar o no
    public static boolean resurrectPlayer() {
        return Dice.generator.nextFloat() < Dice.RESURRECT_PROB;
    }

    // Indica la cantidad de armas que obtendra el jugador por ganar el combate
    public static int weaponsReward() {
        return Dice.generator.nextInt(Dice.WEAPONS_REWARD + 1);
    }

    // Indica la cantidad de escudos que obtendra el jugador por ganar el combate
    public static int shieldsReward() {
        return Dice.generator.nextInt(Dice.SHIELDS_REWARD + 1);
    }

    // Indica la cantidad de puntos de salud que obtendra el jugador por ganar el combate
    public static int healthReward() {
        return Dice.generator.nextInt(Dice.HEALTH_REWARD + 1);
    }

    // Indica el poder que tendra el arma
    public static float weaponPower() {
        return Dice.generator.nextFloat() * Dice.MAX_ATTACK;
    }

    // Indica el poder que tendra el escudo
    public static float shieldPower() {
        return Dice.generator.nextFloat() * Dice.MAX_SHIELD;
    }

    // Indica el numero de usos a asignar a un arma o escudo
    public static int usesLeft() {
        return Dice.generator.nextInt(Dice.MAX_USES + 1);
    }

    // Indica el nivel de competencia aplicada
    public static float intensity(float competence) {
        return Dice.generator.nextFloat() * competence;
    }

    // Descarta el arma/escudo mas cercano al numero de usos maximo
    public static boolean discardElement(int usesLeft) {
        float probabilidad = 1.0f - ((float) usesLeft / Dice.MAX_USES);
        return Dice.generator.nextFloat() < probabilidad;
    }
}
