/* REXX - REXX45   - TESTE DE UM PANEL COM MODEL                     */ 
  MSGT = MSG('OFF')                                                     
                                                                        
  /* OBTEM INFORMACOES DA TELA */                                       
  SYSUT0 = 'INEFE00.WORKBOOK.REXX(REXX45D)'                             
 "FREE FI(SYSUT0)"                                                      
 "ALLOC FI(SYSUT0) DSN('"SYSUT0"') SHR"                                 
  IF RC <> 0  THEN DO                                                   
     SAY 'ERRO NA ALOCACAO "'SYSUT0'"-RC='RC                            
     EXIT 12                                                            
  END                                                                   
 "EXECIO * DISKR SYSUT0 (FINIS STEM UT0.)"                              
  XRC = RC                                                              
 "FREE FI(SYSUT0)"                                                      
  IF XRC <> 0  THEN DO                                                  
     SAY 'ERRO NA LEITURA "'SYSUT0'"-RC='XRC                            
     EXIT 12                                                            
  END                                                                   
  I0 = UT0.0                                                            
                                                                        
  /* CRIACAO DE TABELA INTERNA PARA APRESENTACAO DA TELA */             
 "ISPEXEC TBSTATS T45 STATUS1(S1) STATUS2(S2) STATUS3(S3)"              
  IF S2 <> 1  THEN DO                                                   
    "ISPEXEC TBEND T45"                                                 
   END                                                                   
  "ISPEXEC TBCREATE T45 NOWRITE REPLACE SHARE,                           
           NAMES(T45SEL T45CP1 T45CP2)"                                  
                                                                         
   /* CARREGA TABELA INTERNA T?000 */                                    
   DO I = 1 TO I0 BY 1                                                   
                                                                         
      /* IGNORA COMENTARIO */                                            
      IF SUBSTR(UT0.I,01,01) = '*'  THEN DO                              
         ITERATE                                                         
      END                                                                
                                                                         
      /* MONTA INFORMACOES DA TABELA INTERNA */                          
      T45SEL = ' '                                                       
      IF UT0.I <> ''  THEN T45SEL = '_'                                  
      T45CP1 = SUBSTR(UT0.I,01,08)                                       
      T45CP2 = SUBSTR(UT0.I,10)                                          
     "ISPEXEC TBADD T45"                                                 
   END                                                                   
  "ISPEXEC TBTOP T45"                                                    
                                                                         
   /* LIBERA MEMORIA UT0. */                                             
   DROP UT0.                                                             
                                                                         
   /* ALOCA ISPPLIB PARA PANELS */                                       
  ISPPLIB = 'INEFE00.WORKBOOK.REXX'                                     
  ADDRESS ISPEXEC "LIBDEF ISPPLIB DATASET ID('"ISPPLIB"')"              
                                                                        
  /* EXIBICAO DA TELA PRINCIPAL */                                      
  MSG = ''; CURSOR = 'T45SEL'                                           
  DO FOREVER                                                            
     ZCMD = ''; CURSOR = 'T45SEL'                                       
    "ISPEXEC CONTROL DISPLAY REFRESH"                                   
    "ISPEXEC TBDISPL T45 PANEL(REXX45T) MSG("MSG")",                    
                     "CURSOR("CURSOR")"                                 
     CURSOR = ''; MSG = ''; XRC = 0; XMENSAG = ''                       
                                                                        
     /* CONSISTENCIA PADRAO DAS PFS */                                  
     IF SUBSTR(ZCMD,01,03) = 'CAN'  THEN DO                             
        XMENSAG = 'FUNCAO CANCELADA'                                    
        LEAVE                                                           
     END                                                                
     IF RC > 8  THEN DO                                                 
        XMENSAG = 'FUNCAO CANCELADA POR PROBLEMAS'                      
        LEAVE                                                           
     END                                                                
     IF RESP = 'PF03' | RESP = 'END'  THEN DO                           
        XMENSAG = 'FUNCAO FINALIZADA'                                   
        LEAVE                                                           
     END                                                                
                                                                        
     /* GUARDA NUMERO DA LINHA PARA REPOSICIONAMENTO */                 
     ROW = ZTDTOP                                                       
                                                                        
     /* VERIFICA SELECAO DE ALGUMA LINHA */                             
     DO ZTDSELS                                                         
       "ISPEXEC CONTROL DISPLAY SAVE"                                   
        /* PROCESSAMENTO */                                             
        ZSEL = TRANSLATE(TRANSLATE(T45SEL),' ','_')                     
        T45SEL = '_'                                                    
                                                                        
        /* VERIFICA SELECAO */                                          
        IF WORDPOS(ZSEL,'S') <> 0  THEN DO                              
           XMENSAG = T45CP1                                             
           ITERATE                                                      
        END                                                             
                                                                        
        /* POSTERIOR AO PROCESSAMENTO */                                
       "ISPEXEC TBPUT T45"                                              
       "ISPEXEC TBSKIP T45"                                             
       "ISPEXEC CONTROL DISPLAY RESTORE"                                
        IF ZTDSELS <> 1 THEN "ISPEXEC TBDISPL T45"                      
     END                                                                
                                                                        
     /* REPOSICIONA LINHA DA TELA */                                    
     IF ROW <> ""  THEN DO                                              
       "ISPEXEC TBTOP T45"                                              
       "ISPEXEC TBSKIP T45 ROW("ROW")"                                  
     END                                                                
                                                                        
  END                                                                   
                                                                        
  /* ELIMINA TABELA INTERNA */                                          
 "ISPEXEC TBEND T45"                                                    
                                                                        
  /* DESALOCA ISPPLIB PARA PANELS */                                    
  ADDRESS ISPEXEC "LIBDEF ISPPLIB"                                      
                                                                        
  /* FINALIZA PROGRAMA */                                               
EXIT XRC                                                                