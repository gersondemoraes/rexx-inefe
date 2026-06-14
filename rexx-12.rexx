/* REXX - REXX12   - LE UM ARQUIVO E GRAVA OUTRO (SO 4 REGISTROS)    */ 
TRACE O                                                                 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* LIBERA UM DDNAME DENTRO DE UMA SESSAO TSO */                       
 "FREE FI(SYSUT1)"                                                      
                                                                        
  /* ALOCA O DDNAME SYSUT1 PARA O ARQUIVO ARQ001 */                     
  SYSUT1 = 'INEFE00.WORKBOOK.REXX(ARQ001)'                              
 "ALLOC FI(SYSUT1) DSN('"SYSUT1"') SHR"                                 
                                                                        
  /* LEITURA DE TODOS OS REGISTROS DO ARQUIVO */                        
 "EXECIO 4 DISKR SYSUT1 (FINIS STEM UT1.)"                              
  I1 = UT1.0                                                            
                                                                        
  /* LIBERA UM DDNAME DENTRO DE UMA SESSAO TSO */                       
 "FREE FI(SYSUT1)"                                                      
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
  /* LIBERA UM DDNAME DENTRO DE UMA SESSAO TSO */                       
 "FREE FI(SYSUT2)"                                                      
                                                                         
   /* GRAVACAO DO ARQUIVO ARQ001X */                                     
   SYSUT2 = 'INEFE00.WORKBOOK.REXX(ARQ001Y)'                             
  "ALLOC FI(SYSUT2) DSN('"SYSUT2"') SHR"                                 
                                                                         
   /* LEITURA DE TODOS OS REGISTROS DO ARQUIVO */                        
  "EXECIO "I1" DISKW SYSUT2 (FINIS STEM UT1.)"                           
                                                                         
   /* LIBERA UM DDNAME DENTRO DE UMA SESSAO TSO */                       
  "FREE FI(SYSUT2)"                                                      
                                                                         
 EXIT 2                                                                  