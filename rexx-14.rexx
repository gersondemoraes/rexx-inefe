/* REXX - REXX14   - LE UM ARQUIVO E GRAVA OUTRO (BATCH)             */ 
TRACE O                                                                 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* LEITURA DE TODOS OS REGISTROS DO ARQUIVO */                        
 "EXECIO * DISKR SYSUT1 (FINIS STEM UT1.)"                              
  I1 = UT1.0                                                            
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
  /* LEITURA DE TODOS OS REGISTROS DO ARQUIVO */                        
 "EXECIO "I1" DISKW SYSUT2 (FINIS STEM UT1.)"                           
                                                                        
EXIT 2                                                                  