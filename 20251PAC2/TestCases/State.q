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



