# Enemy with no actions
BOSS example1_no_actions {
  DATA {
    var1 = true
  }
  STATE {}
  ACTION {}
}

# Enemy with one action
BOSS example2_one_action {
  DATA {
    var1 = true
    var2 = false
  }

  STATE {}
  ACTION { do_something }

  ACTION do_something {
    var1 = false;
    do_something;
  }
 
}

# Enemy with several actions
BOSS example2_multiple_actions {
  DATA {
    var1 = true
    var2 = true
  }

  STATE {}
  ACTION { do_one_thing, do_another, yet_another }

  ACTION do_one_thing {
    do_another;
    yet_another;
  }

  ACTION do_another {
    yet_another;
    var1 = false;
    var2 = false;
  }

  ACTION yet_another {
    var2 = true;
  }

}

# Enemy with a single variable
BOSS example1 {
  DATA {
    var1 = true
  }
  STATE {}
  ACTION {}
}

# Enemy with several variables
BOSS example2 {
  DATA {
    var1 = true
    var2 = false
    var3 = true
  }
  STATE {}
  ACTION {}
}



BOSS example_expressions {
  DATA {
    # Constant expressions
    var1 = true
    var2 = false
    var3 = 147
    var4 = 191
    var5 = 176.24
    var6 = "Hello"

   # Variable assignments
   var7 = var8

   # Boolean expressions 
   var9 = NOT true
   var10 = true AND false 
   var11 = NOT true AND (var10 OR var11 OR var12)

   # ARITHMETIC expressions
   var12 = (a + b) - c *2
   var13 = (a / d)

   # Comparisons
   var14 = var13 >= var12
   var15 = var14 != 2
   var16 = var12 = var13   

   # Everything
   var17 = NOT a * b -1 >= 14
  }
  
  STATE {}
  ACTION {}  

}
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


BOSS enemy1_no_states {
  DATA {
    var1 = true
    var2 = false
  }
  STATE {}
  ACTION {}
}

BOSS enemy2_one_state {
   DATA {
     var1 = true
   }
   STATE { default }
   ACTION {}
 
   STATE  default {
     CHANCE(10%) -> do;
     CHANCE(90%) -> do_not;
     IF var1 = true -> GOTO default; var1 = false;
   }
}

BOSS enemy3_two_state {
  DATA {
    var1 = false
    var2 = false
  }

  STATE { test1, test2 }
  ACTION {}
  
  STATE test1 {
    CHANCE(0%) -> you_win;
  }
  
 STATE test2 {
    CHANCE(1%) -> var1 = true; GOTO test1; GOTO test2;
 }
 
}



