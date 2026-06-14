/* REXX - REXX16   - LE O CONTEUDO DE UM ARQUIVO VSAM E GRAVA EM PS  */ 
TRACE I                                                                 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* ESTABELECE QUAIS ARQUIVOS DE ENTRADA E SAIDA */                    
  VSAMIN  = 'INEFE00.WORKBOOK.REXX.VSAM'                                
  VSAMOUT = 'INEFE00.WORKBOOK.REXX.QSAM'                                
                                                                        
  /* EXECUTA IDCAMS */                                                  
 "FREE FILE(VSAMIN, VSAMOUT)"                                           
 "ALLOC FILE(VSAMIN)  DSN('"VSAMIN"') SHR"                              
 "ALLOC FILE(VSAMOUT) DSN('"VSAMOUT"') SHR"                             
                                                                        
  /* EXECUTA IDCAMS */                                                  
 "REPRO IFILE(VSAMIN) OFILE(VSAMOUT)"                                   
  IF RC <> 0  THEN DO                                                   
     SAY 'ERRO NA EXECUCAO DO REPRO - RC='RC                            
     SAY '     ENTRADA='VSAMIN                                          
     SAY '     SAIDA  ='VSAMOUT                                         
     EXIT 12                                                            
  END                                                                   
                                                                        
  /* LIBERA ARQUIVOS */                                                 
 "FREE FILE(VSAMIN, VSAMOUT)"                                           
                                                                        
EXIT 0                                                                  