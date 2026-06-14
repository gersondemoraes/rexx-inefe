)ATTR DEFAULT(%$_)                                                      
  $ TYPE(INPUT)   INTENS(LOW)  CAPS(ON) JUST(LEFT)                      
  % TYPE(OUTPUT)  INTENS(HIGH) CAPS(OFF)                                
  # TYPE(TEXT)    INTENS(NON)                                           
  @ TYPE(TEXT)    INTENS(LOW)  COLOR(RED)                               
  + TYPE(TEXT)    INTENS(LOW)                                           
)BODY EXPAND(!!)                                                        
@!-! TESTE DO PANEL COM MODEL !-!                                       
@COMMAND ===>_ZCMD                                                      
%XMENSAG                                                                
+                                                                       
+       TESTE DO PANEL COM MODEL                                        
+                                                                       
)MODEL                                                                  
+    $Z%Z                                                               
)INIT                                                                   
 .HELP = REXX45H                                                        
 .ZVARS = '(T45SEL T45CP2)'                                             
                                                                        
)PROC                                                                   
  IF (.PFKEY ¬= ' ')                                                    
     &RESP = .PFKEY                                                     
  ELSE                                                                  
     IF (&ZCMD ¬= ' ')                                                  
%XMENSAG                                                                
+                                                                       
+       TESTE DO PANEL COM MODEL                                        
+                                                                       
)MODEL                                                                  
+    $Z%Z                                                               
)INIT                                                                   
 .HELP = REXX45H                                                        
 .ZVARS = '(T45SEL T45CP2)'                                             
                                                                        
)PROC                                                                   
  IF (.PFKEY ¬= ' ')                                                    
     &RESP = .PFKEY                                                     
  ELSE                                                                  
     IF (&ZCMD ¬= ' ')                                                  
        &RESP = ' '                                                     
     ELSE                                                               
        &RESP = .RESP                                                   
)END                                                                    