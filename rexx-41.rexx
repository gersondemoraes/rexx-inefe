/* REXX - REXX41   - TESTE DE UM PANEL SIMPLES                       */ 
  SAY 'DIGITE SEU NOME:'                                                
  PULL NOME                                                             
                                                                        
  /* ALOCA ISPPLIB PARA PANELS */                                       
  ISPPLIB = 'INEFE00.WORKBOOK.REXX'                                     
  ADDRESS ISPEXEC "LIBDEF ISPPLIB DATASET ID('"ISPPLIB"')"              
                                                                        
  /* EXIBICAO DA TELA */                                                
  OPT1 = 'ABC'                                                          
  OPT2 = ''                                                             
 "ISPEXEC CONTROL DISPLAY REFRESH"                                      
 "ISPEXEC DISPLAY PANEL(REXX41T)"                                       
                                                                        
  /* EXIBE MENSAGEM DA TELA */                                          
  SAY "USUARIO "NOME" DIGITOU: "OPT1' - 'OPT2                           
                                                                        
  /* DESALOCA ISPPLIB PARA PANELS */                                    
  ADDRESS ISPEXEC "LIBDEF ISPPLIB"                                      
                                                                        
RETURN 2                                                                