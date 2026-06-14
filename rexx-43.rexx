/* REXX - REXX43   - TESTE DE UM PANEL LOCK                          */ 
                                                                        
  /* ALOCA ISPPLIB PARA PANELS */                                       
  ISPPLIB = 'INEFE00.WORKBOOK.REXX'                                     
  ADDRESS ISPEXEC "LIBDEF ISPPLIB DATASET ID('"ISPPLIB"')"              
                                                                        
  /* LOOP */                                                            
  DO 50                                                                 
     OPT = TIME('L')                                                    
                                                                        
     /* ATIVA JANELA DE VISUALIZACAO */                                 
    "ISPEXEC ADDPOP COLUMN(10) ROW(05)"                                 
                                                                        
     /* EXIBICAO DA TELA COMO POP-PUP */                                
    "ISPEXEC CONTROL DISPLAY REFRESH LOCK"                              
    "ISPEXEC DISPLAY PANEL(REXX43T)"                                    
                                                                        
     /* DESATIVA JANELA DE VIZUALIZACAO */                              
    "ISPEXEC REMPOP"                                                    
  END                                                                   
                                                                        
  /* DESALOCA ISPPLIB PARA PANELS */                                    
  ADDRESS ISPEXEC "LIBDEF ISPPLIB"                                      
                                                                        
RETURN 2                                                               