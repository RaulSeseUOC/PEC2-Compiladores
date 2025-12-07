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
