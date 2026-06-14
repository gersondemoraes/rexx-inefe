/* REXX - REXX18   - MONTA STRING E SUBMETE                          */ 
TRACE O                                                                 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* MONTAGEM DO STRING */                                              
 "NEWSTACK"                                                             
  QUEUE "//#00REX18 JOB (ACCT),'REXX',CLASS=A,NOTIFY=&SYSUID"           
  QUEUE "//*"                                                           
  QUEUE "//IEFBR14  EXEC PGM=IEFBR14"                                   
  QUEUE "//DDNAME   DD SYSOUT=*"                                        
                                                                        
  /* SUBMETE JOB */                                                     
  MSGT = MSG(ON)                                                        
  O = OUTTRAP(LOGM.)                                                    
 "SUBMIT *"                                                             
  XRC = RC                                                              
  O = OUTTRAP(OFF)                                                      
  MSGT = MSG(OFF)                                                       
  SAY 'LOGM.0='LOGM.0                                                   
  SAY 'LOGM.1='LOGM.1                                                   
  SAY 'LOGM.2='LOGM.2                                                   
                                                                        
  /* TESTA RESULTADO  DA SUBMISSAO */                                   
  IF XRC <> 0  THEN DO                                                  
     SAY 'ERRO NA SUBMISSAO DO STRING - RC='XRC                         
     EXIT 12                                                            
  END                                                                   
                                                                        
  /* SEPARA ITENS DA MENSAGEM DE SUBMISSAO */                           
  PARSE VAR LOGM.2 "JOB "JOBNAME"("JOBID")"MESSAGE                      
                                                                        
  /* EXIBE MENSAGEM DA SUBMISSAO */                                     
  SAY 'JOBNAME='JOBNAME 'JOBID='JOBID 'MESSAGE='MESSAGE                 
                                                                        
EXIT XRC                                                                