BOSS vulture 
{
    DATA {
        hitpoints = 5000
        attack    = 400
        defense   = 20
        speed     = 200.0
        range     = 20
        cooldown  = 2.5
        shield    = false
    }

    STATE { default, wounded }  
    ACTION { dodge, normal_attack, enrage, super_attack }  
  
    STATE default {
        CHANCE(20%) -> dodge;
        CHANCE(80%) -> normal_attack;    
        IF hitpoints < 2500 -> enrage;  GOTO wounded;
    }

    STATE wounded {
        CHANCE(10%) -> dodge;
        CHANCE(80%) -> normal_attack;
        CHANCE(10%) -> super_attack;
    }

    ACTION dodge {
        shield = true;
    }
}


