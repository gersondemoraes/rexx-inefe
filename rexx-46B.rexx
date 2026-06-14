/* REXX - REXX46B  - TESTE DE COMANDO DE CONSOLE                     */ 
  MSGT = MSG('OFF')                                                     
                                                                        
TRACE I                                                                 
  CONSOLE ACTIVATE                                                      
                                                                        
/*ADDRESS TSO "CONSPROF SOLDISP(NO) UNSOLDISP(NO) SOLNUM(1000)"         
*/                                                                      
 "CONSOLE SYSCMD(D A,L)"                                                
                                                                        
  CONSOLE DEACTIVATE                                                    
                                                                        
  MSGRC = GETMSG('MVS.', 'SOL', MYCART, , 5)                            
                                                                        
  SAY 'MSGRC='MSGRC                                                     
  SAY 'MSGRC='MVS.0                                                     
  SAY 'MSGRC='MVS.1                                                     
  SAY 'MSGRC='MVS.2                                                     
  SAY 'MSGRC='MVS.3                                                     
  SAY 'MSGRC='MVS.4                                                     
  SAY 'MSGRC='MVS.5                                                     
                                                                        
  DO I = 1 TO MVS.0 BY 1                                                
     SAY 'MVS.'I'='MVS.I                                                
  END                                                                   
EXIT 0                                                                  