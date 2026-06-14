/* REXX - REXX15   - LE O DIRETORIO DE UM PDS/PDSE                   */ 
TRACE O                                                                 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* OBTEM DIRETORIO */                                                 
  SYSUT0 = "'"INEFE00.WORKBOOK.REXX"'"                                  
  X = OUTTRAP('DIR.')                                                   
 "LISTDS "SYSUT0" MEMBERS"                                              
  X = OUTTRAP('OFF')                                                    
                                                                        
  /* TRATAMENTO PARA CADA MEMBRO */                                     
  DO I = 7 TO DIR.0 BY 1                                                
     /* OBTEM O NOME DO MEMBRO */                                       
     MEMBRO = WORD(DIR.I,01)                                            
     SAY 'MEMBRO='MEMBRO                                                
  END                                                                   
                                                                        
EXIT 2                                                                  