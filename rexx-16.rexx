/* REXX - REXX16   - EXECUTA O PROGRAMA SORT                         */ 
  MSGT = MSG(OFF)                                                       
TRACE O                                                                 
                                                                        
  /* ALOCA ARQUIVO DE ENTRADA */                                        
  SORTIN = 'INEFE00.WORKBOOK.REXX(ARQ001)'                              
 "FREE FILE(SORTIN)"                                                    
 "ALLOC FILE(SORTIN) DSN("SORTIN") SHR"                                 
  IF RC <> 0  THEN DO                                                   
     SAY "ERRO NA ALOCACAO DO ARQUIVO SORTIN - RC="RC SORTIN            
     EXIT 12                                                            
  END                                                                   
                                                                        
  /* VERIFICA SE EXISTE ARQUIVO DE SAIDA */                             
  SORTOUT = 'INEFE00.WORKBOOK.REXX.SORTOUT'                             
  OK = SYSDSN(SORTOUT)                                                  
  IF OK <> 'OK'  THEN DO                                                
     /* CRIA ARQUIVO DE SAIDA */                                        
    "FREE FILE(SORTOUT)"                                                
    "ALLOC FILE(SORTOUT) DSN("SORTOUT") NEW",                           
          "UNIT(SYSDA) SPACE(01 01) TRACKS",                            
          "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(0)"                   
     IF RC <> 0  THEN DO                                                
        SAY "ERRO NA CRIACAO DO ARQUIVO SORTOUT - RC="RC SORTOUT        
       EXIT 12                                                         
    END                                                                
 END                                                                   
                                                                       
 /* ALOCA ARQUIVO DE SAIDA */                                          
"FREE FILE(SORTOUT)"                                                   
"ALLOC FILE(SORTOUT) DSN("SORTOUT") SHR"                               
 IF RC <> 0  THEN DO                                                   
    SAY "ERRO NA ALOCACAO DO ARQUIVO SORTOUT - RC="RC SORTOUT          
    EXIT 12                                                            
 END                                                                   
                                                                       
 /* ALOCA ARQUIVO SYSOUT */                                            
 SYSOUT = 'INEFE00.WORKBOOK.REXX.SYSOUT'                               
"FREE FILE(SYSOUT)"                                                    
"DELETE '"SYSOUT"'"       /* ELIMINA ARQUIVO SYSOUT */                 
"ALLOC FILE(SYSOUT) DSN("SYSOUT") NEW",                                
      "UNIT(SYSDA) SPACE(01 01) TRACKS",                               
      "DSORG(PS) RECFM(F B) LRECL(133) BLKSIZE(0)"                     
 IF RC <> 0  THEN DO                                                   
    SAY "ERRO NA CRIACAO DO ARQUIVO SYSOUT - RC="RC SYSOUT             
    EXIT 12                                                            
 END                                                                   
                                                                       
 /* ALOCA ARQUIVOS DE WORK */                                          
"FREE FILE(SORTWK01)"                                                  
"ALLOC FILE(SORTWK01) NEW REU SPACE(60) CYLINDERS"                     
"FREE FILE(SORTWK02)"                                                  
"ALLOC FILE(SORTWK02) NEW REU SPACE(60) CYLINDERS"                     
"FREE FILE(SORTWK03)"                                                  
"ALLOC FILE(SORTWK03) NEW REU SPACE(60) CYLINDERS"                     
"FREE FILE(SORTWK04)"                                                  
"ALLOC FILE(SORTWK04) NEW REU SPACE(60) CYLINDERS"                     
"FREE FILE(SORTWK05)"                                                  
"ALLOC FILE(SORTWK05) NEW REU SPACE(60) CYLINDERS"                     
"FREE FILE(SORTWK06)"                                                  
"ALLOC FILE(SORTWK06) NEW REU SPACE(60) CYLINDERS"                     
                                                                       
 /* ALOCA ARQUIVO SYSIN */                                             
 SYSIN = 'INEFE00.WORKBOOK.REXX.SYSIN'                                 
"FREE FILE(SYSIN)"                                                     
"DELETE '"SYSIN"'"        /* ELIMINA ARQUIVO SYSIN */                  
"ALLOC FILE(SYSIN) DSN("SYSIN") NEW",                                  
      "UNIT(SYSDA) SPACE(01 01) TRACKS",                               
      "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(0)"                      
 IF RC <> 0  THEN DO                                                   
    SAY "ERRO NA CRIACAO DO ARQUIVO SYSIN - RC="RC SYSIN               
    EXIT 12                                                            
 END                                                                   
                                                                       
  /* MONTA ARQUIVO SYSIN DE COMANDOS SORT */                            
 "NEWSTACK"                                                             
  QUEUE "  SORT FIELDS=(22,10,CH,D)"                                    
  QUEUE "  END"                                                         
 "EXECIO "QUEUED()" DISKW SYSIN(FINIS)"                                 
 "DELSTACK"                                                             
                                                                        
TRACE I                                                                 
  /* CHAMA PROGRAMA SORT */                                             
/*PARM = ''                                                             
 "CALL *(SORT) '"PARM"'"                                                
  XRC = RC */                                                           
                                                                        
  /* CHAMA PROGRAMA SORT */                                             
  PARM = ''                                                             
  PGM  = 'SORT'                                                         
  ADDRESS LINKMVS PGM PARM                                              
  XRC = RC                                                              
                                                                        
  /* TESTA RC DO PROGRAMA SORT */                                       
  IF RC <> 0 THEN DO                                                    
     SAY 'ERRO NA EXECUCAO DO SORT - RC='XRC                            
  END                                                                   
 "FREE FILE(SORTIN,SORTOUT,SYSIN,SYSOUT)"                               
 "FREE FILE(SORTWK01,SORTWK02,SORTWK03,SORTWK04,SORTWK05,SORTWK06)"     
                                                                         
 EXIT XRC                                                                