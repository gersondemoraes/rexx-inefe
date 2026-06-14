/* REXX - REXX13   - LE UM ARQUIVO E GRAVA OUTRO (SO 3 REGISTROS)    */ 
TRACE O                                                                 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* LIBERA UM DDNAME DENTRO DE UMA SESSAO TSO */                       
 "FREE FI(SYSUT1)"                                                      
 "FREE FI(SYSUT2)"                                                      
                                                                        
  /* ALOCA O DDNAME SYSUT1 PARA O ARQUIVO ARQ001 */                     
  SYSUT1 = 'INEFE00.WORKBOOK.REXX(ARQ001)'                              
 "ALLOC FI(SYSUT1) DSN('"SYSUT1"') SHR"                                 
                                                                        
  SYSUT2 = 'INEFE00.WORKBOOK.REXX(ARQ001Z)'                             
 "ALLOC FI(SYSUT2) DSN('"SYSUT2"') SHR"                                 
                                                                        
  /* ABERTURA DO ARQUIVO */                                             
 "EXECIO 0 DISKR SYSUT1 (STEM UT1.)"                                    
 "EXECIO 0 DISKW SYSUT2 (STEM UT1.)"                                    
                                                                        
  /* LEITURA E GRAVACAO DO PRIMEIRO REGISTRO */                         
 "EXECIO 1 DISKR SYSUT1 (STEM UT1.)"                                    
 "EXECIO 1 DISKW SYSUT2 (STEM UT1.)"                                    
                                                                        
  /* LEITURA E GRAVACAO DO SEGUNDO REGISTRO */                          
  "EXECIO 2 DISKR SYSUT1 (STEM UT1.)"                           
  "EXECIO 2 DISKW SYSUT2 (STEM UT1.)"                           
                                                                
   /* FECHAMENTO DO ARQUIVO */                                  
  "EXECIO 0 DISKR SYSUT1 (FINIS STEM UT1.)"                     
  "EXECIO 0 DISKW SYSUT2 (FINIS STEM UT1.)"                     
                                                                
   /* LIBERA UM DDNAME DENTRO DE UMA SESSAO TSO */              
  "FREE FI(SYSUT1)"                                             
  "FREE FI(SYSUT2)"                                             
                                                                
                                                                
                                                                
 EXIT 2                                                         