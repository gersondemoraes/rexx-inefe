 /* REXX - REXX33   - TESTE DA CRIACAO DE UM STRING ATRAVES DE SKEL   */ 
   MSGT = MSG(OFF)                                                       
                                                                         
   /* INICIALIZA VARIAVEIS */                                            
   DDMMAA = SUBSTR(DATE(E),1,2)||SUBSTR(DATE(E),4,2)||SUBSTR(DATE(E),7,2)
   HHMMSS = SUBSTR(TIME(L),1,2)||SUBSTR(TIME(L),4,2)||SUBSTR(TIME(L),7,2)
   CAMPOA = 'AAAAAA'                                                     
   CAMPOB = 'BBBBBB'                                                     
   CAMPOC = 'CCCCCC'                                                     
                                                                         
   /* CRIACAO DO ARQUIVO TEMPORARIO PARA GUARDAR JCL DE COMPILACAO */    
   ISPFILE = "TEMP.$"DDMMAA".$"HHMMSS".WORK"                             
  "FREE FI(ISPFILE)"                                                     
  "DELETE '"ISPFILE"'"                                                   
  "ALLOC FI(ISPFILE) DSN('"ISPFILE"') NEW CATALOG,                       
         UNIT(SYSDA) SPACE(3,1) TRACKS  RECFM(F B) LRECL(80)             
         BLKSIZE(6080) DSORG(PS)"                                        
   IF RC <> 0 THEN DO                                                    
      SAY 'ERRO RC='RC' - ALLOC='ISPFILE                                 
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* ALOCA ISPSLIB PARA SKEL */                                         
   ISPSLIB = 'INEFE00.WORKBOOK.REXX'                                     
   ADDRESS ISPEXEC "LIBDEF ISPSLIB DATASET ID('"ISPSLIB"') STACK"        
   IF RC <> 0 THEN DO                                                    
      SAY 'ERRO RC='RC' - LIBDEF='ISPSLIB                                
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* ABERTURA DO SERVICO DE SKEL */                                     
   ADDRESS ISPEXEC 'FTOPEN  '                                            
   IF RC <> 0 THEN DO                                                    
      SAY 'ERRO RC='RC' - FTOPEN='ISPSLIB                                
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
 TRACE I                                                                 
   /* EFETUA A EDICAO DO SKEL */                                         
   ADDRESS ISPEXEC 'FTINCL REXX33S'                                      
   IF RC <> 0 THEN DO                                                    
      SAY 'ERRO RC='RC' - FTINCL='ISPSLIB                                
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* FECHA SERVICO DE SKEL */                                           
   ADDRESS ISPEXEC 'FTCLOSE '                                            
   IF RC <> 0 THEN DO                                                    
      SAY 'ERRO RC='RC' - FTCLOSE='ISPSLIB                               
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* DESALOCA ISPSLIB */                                                
   ADDRESS ISPEXEC "LIBDEF ISPSLIB"                                      
                                                                         
   /* VISUALIZA STRING MONTADO */                                        
   ADDRESS ISPEXEC "VIEW DATASET("ISPFILE")"                             
                                                                         
   /* SUBMETE JCL */                                                     
   CALL SUBMETE_SKEL                                                     
                                                                         
 RETURN 2                                                                
                                                                         
                                                                         
                                                                         
                                                                         
 RC8:                                                                    
                                                                         
   /* DESALOCA ISPSLIB */                                                
   ADDRESS ISPEXEC "LIBDEF ISPSLIB"                                      
 EXIT 8                                                                  
                                                                         
                                                                         
                                                                         



 SUBMETE_SKEL: /* SUBMETE STREAM */                                      
  "ALLOC FI(ISPFILE) DSN('"ISPFILE"') SHR REUSE"                         
   MSGT = MSG('ON')                                                      
   MSG.0 = 0                                                             
   X = OUTTRAP('MSG.','*')                                               
   ADDRESS TSO "SUBMIT '"ISPFILE"'"                                      
   X = OUTTRAP('OFF')                                                    
                                                                         
   IF RC = 0  THEN DO                                                    
      XMENSAG = 'COMPILACAO SUBMETIDA - 'MSG.1                           
     "ISPEXEC VPUT (XMENSAG) PROFILE"                                    
   END                                                                   
   MSGT = MSG('OFF')                                                     
                                                                         
   IF RC > 0  THEN  DO                                                   
      XMENSAG = 'PROBLEMAS NA SUBMISSAO 'ISPFILE                         
     "ISPEXEC VPUT (XMENSAG) PROFILE"                                    
      SAY XMENSAG                                                        
      EXIT 12                                                            
   END                                                                   
                                                                         
  "DELETE '"ISPFILE"'"                                                   
                                                                         
 RETURN                                                                  