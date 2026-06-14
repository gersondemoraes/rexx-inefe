)ATTR                                                                   
/* REXX - REXX42T  - TESTE DE UM PANEL POP-UP                        */ 
 # TYPE(OUTPUT) INTENS(LOW) CAPS(OFF) JUST(RIGHT) COLOR(RED)            
 % TYPE(INPUT)  INTENS(LOW) CAPS(OFF) JUST(RIGHT) COLOR(BLUE) PAD('_')  
 } TYPE(TEXT)   INTENS(LOW) CAPS(OFF) JUST(RIGHT) COLOR(BLUE) SKIP(ON)  
)BODY WINDOW(40,06)                                                     
+OLHE ALGUMA COISA :#OPT1+                                              
+                                                                       
+DIGITE OUTRA COISA:%OPT2}                                              
)INIT                                                                   
)PROC                                                                   
 &PFKEY = .PFKEY                                                        
)END                                                                    