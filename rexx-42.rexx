/* REXX - REXX42   - TESTE DE UM PANEL POP-UP                        */ 
                                                                        
  /* ALOCA ISPPLIB PARA PANELS */                                       
  ISPPLIB = 'INEFE00.WORKBOOK.REXX'                                     
  ADDRESS ISPEXEC "LIBDEF ISPPLIB DATASET ID('"ISPPLIB"')"              
                                                                        
  /* ATIVA JANELA DE VISUALIZACAO */                                    
 "ISPEXEC ADDPOP COLUMN(10) ROW(05)"                                    
                                                                        
  /* INICIALIZA CAMPO DA TELA */                                        
  OPT1 = '*$#'                                                          
  OPT2 = 'BBB'                                                          
                                                                        
  /* EXIBICAO DA TELA COMO POP-PUP */                                   
 "ISPEXEC DISPLAY PANEL(REXX42T)"                                       
                                                                        
  /* DESATIVA JANELA DE VIZUALIZACAO */                                 
 "ISPEXEC REMPOP"                                                       
                                                                        
  /* DESALOCA ISPPLIB PARA PANELS */                                    
  ADDRESS ISPEXEC "LIBDEF ISPPLIB"                                      
                                                                        
  /* EXIBE MENSAGEM DA TELA */                                          
  SAY "USUARIO "NOME" DIGITOU: "OPT1' - 'OPT2                           
                                                                        
RETURN 2                                                                