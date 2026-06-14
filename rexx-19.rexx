/* REXX - REXX19   - GRAVA CONTEUDO EM ARQUIVO ATRAVES DO QUEUE      */ 
TRACE O                                                                 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* CRIA ARQUIVO DE SAIDA */                                           
  SYSUT1 = 'INEFE00.WORKBOOK.REXX.QUEUE'                                
 "FREE FILE(SYSUT1)"                                                    
 "DELETE '"SYSUT1"'"                                                    
 "ALLOC FILE(SYSUT1) DSN("SYSUT1") NEW",                                
       "UNIT(SYSDA) SPACE(01 01) TRACKS",                               
       "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(0)"                      
  IF RC <> 0  THEN DO                                                   
     SAY "ERRO NA CRIACAO DO ARQUIVO SYSUT1 - RC="RC SYSUT1             
     EXIT 12                                                            
  END                                                                   
                                                                        
  /* MONTAGEM DO STRING */                                              
 "NEWSTACK"                                                             
  QUEUE "//#00REX19 JOB (ACCT),'REXX',CLASS=A,NOTIFY=&SYSUID"           
  QUEUE "//*"                                                           
  QUEUE "//IEFBR14  EXEC PGM=IEFBR14"                                   
  QUEUE "//DDNAME   DD SYSOUT=*"                                        
  I1 = QUEUED()                                                         
  /* GRAVA ARQUIVO SYSUT1 */                                            
 "EXECIO "QUEUED()" DISKW SYSUT1(FINIS)"                                
  XRC = RC                                                              
  IF RC > 1  THEN DO                                                    
     SAY "ERRO NA GRAVACAO DO ARQUIVO SYSUT1 - RC="RC SYSUT1            
     EXIT 12                                                            
  END                                                                   
 "DELSTACK"                                                             
                                                                        
  /* LIBERA DDNAME SYSUT1 */                                            
 "FREE FILE(SYSUT1)"                                                    
                                                                        
  SAY RIGHT(I1,04,'0')' REGISTROS GRAVADOS NO ARQUIVO 'SYSUT1           
EXIT 0                                                                  