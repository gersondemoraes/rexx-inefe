)ATTR                                                                   
/* REXX - REXX41T  - TESTE DE UM PANEL SIMPLES                       */ 
 @ TYPE(TEXT)   INTENS(LOW) CAPS(OFF) JUST(LEFT) COLOR(YELLOW)          
 # TYPE(OUTPUT) INTENS(LOW) CAPS(OFF) JUST(LEFT) COLOR(RED)             
 % TYPE(INPUT)  INTENS(LOW) CAPS(OFF) JUST(LEFT) COLOR(BLUE) PAD('_')   
)BODY                                                                   
+            @MEU PRIMEIRO PAINEL #NOME                                 
+                                                                       
+             DIGITE ALGUMA COISA:%OPT1+                                
+                                                                       
+             DIGITE OUTRA COISA :%OPT2+                                
)INIT                                                                   
)PROC                                                                   
)END                                                                    