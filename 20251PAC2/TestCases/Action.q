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

