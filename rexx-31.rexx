 /* REXX - REXX31A - OBTEM INFORMACOES DE JOBS NO SDSF                */ 
   MSGT = MSG('OFF')                                                     
   ADDRESS TSO                                                           
                                                                         
   /* INICIALIZA VARIAVEIS */                                            
   MODO      = 'ST'          /* FUNCAO ST/DA  */                         
   JOBNAME   = 'INEFE00'     /* FILTRO DOS JOBNAMES A TRATAR */          
   JOBNUMBER = 'TSU00044'    /* FILTRO DO JOBNUMBER A TRATAR */          
   OWNER     = ''            /* FILTRO DO OWNER A TRATAR */              
   IMAGEM    = ''            /* FILTRO DA IMAGEM A TRATAR */             
   PURGE     = 'N'           /* PURGA O JOB? S/N */                      
   SEARCH    = ''            /* PALAVRAS A SEREM PESQUISADAS */          
   TESTE     = 'S'                                                       
                                                                         
   /* FILTRO DE DDNAME_STEPNAME A SEREM TRATADOS */                      
   DDNAME_STEPNAME = 'JESJCL_JES2 JESMSGLG_JES2'                         
                                                                         
   /* DADOS DO ARQUIVO DE SAIDA */                                       
   SYSUT1 = 'INEFE00.WORKBOOK.REXX.SDSF'                                 
   I1 = 0                                                                
                                                                         
   /* ATIVA SERVICO SDSF */                                              
   RC = ISFCALLS('ON')                                                   
                                                                         
   /* PREPARA PESQUISA NO SDSF */                                        
   ISFPREFIX  = JOBNAME                                                  
   ISFOWNER   = OWNER                                                    
   ISFSYSNAME = IMAGEM                                                   
   ISFFILTER  = ''                                                       
   ISFCOLS    = 'JOBID QUEUE'                                            
                                                                         
   /* OBTEM RELACAO DE JOBS */                                           
   ADDRESS SDSF "ISFEXEC "MODO                                           
   CALL VERIFICA_RC                                                      
                                                                         
   /* PESQUISA SOBRE OS JOBS SELECIONADOS */                             
   NUMROWS = ISFROWS                                                     
   DO IX = 1 TO NUMROWS BY 1                                             
 IF TESTE = 'S'  THEN SAY 'PESQUISANDO JOBNAME='LEFT(JNAME.IX,08),       
                          'JOBNUMBER='JOBID.IX,                          
                          '- 'RIGHT(IX,03,'0'),                          
                          'DE 'RIGHT(NUMROWS,03,'0') STATUS.IX           
                                                                         
      /* IGNORA JOBS QUE NAO SEJAM OS PEDIDOS */                         
      IF JOBNUMBER <> ''  THEN DO                                        
         IF JOBNUMBER <> JOBID.IX  THEN DO                               
 IF TESTE = 'S'  THEN SAY '            JOBNAME='LEFT(JNAME.IX,08),       
                          'JOBNUMBER='JOBID.IX '- IGNORADO'              
            ITERATE                                                      
         END                                                             
      END                                                                
                                                                         
      /* OBTEM INFORMACOES DO JOB */                                     
      ADDRESS  SDSF "ISFACT ST TOKEN('"TOKEN.IX"') PARM(NP ?)",          
                    "("PREFIX J_")"                                      
      CALL VERIFICA_RC                                                   
                                                                         
      /* CARREGA INFORMACOES DOS FILES */                                
      TABELA = ''                                                        
      DO J = 1 TO J_DDNAME.0 BY 1                                        
         TALLY1 = J_DDNAME.J' 'J_STEPN.J' 'J_RECCNT.J' 'J_DSID.J         
         TABELA = TABELA TRANSLATE(TALLY1,'_',' ')                       
      END                                                                
                                                                         
      /* SELECIONA O CONTEUDO DOS FILES */                               
      ADDRESS  SDSF "ISFACT "MODO" TOKEN('"TOKEN.IX"') PARM(NP SA)"      
      CALL VERIFICA_RC                                                   
                                                                         
      /* OBTEM O CONTEUDO DOS FILES SEPARADAMENTE */                     
      DO JX = 1 TO ISFDDNAME.0 BY 1                                      
                                                                         
         /* OBTEM INFORMACOES DO FILE A TRATAR */                        
         TALLY1   = TRANSLATE(WORD(TABELA,JX),' ','_')                   
         DDNAME   = WORD(TALLY1,01)                                      
         STEPNAME = WORD(TALLY1,02)                                      
         RECCOUNT = WORD(TALLY1,03)                                      
         DSID     = WORD(TALLY1,04)                                      
                                                                         
         /* VERIFICA SELECAO DO DDNAME_STEPNAME */                       
         IF DDNAME_STEPNAME <> ''  THEN DO                               
            IF WORDPOS(DDNAME'_'STEPNAME,DDNAME_STEPNAME) = 0  THEN DO   
               ITERATE                                                   
            END                                                          
         END                                                             
                                                                         
         /* MONTA CABECALHO DO FILE A TRATAR */                          
         I1 = I1 + 1                                                     
         UT1.I1 = LEFT('-',63,'-')                                       
 IF TESTE = 'S'  THEN SAY UT1.I1                                         
         I1 = I1 + 1                                                     
         UT1.I1 = 'JOBNAME='LEFT(JNAME.IX,08)'        JOBNUMBER='JOBID.IX
         UT1.I1 = '-'CENTER(UT1.I1,61)'-'                                
 IF TESTE = 'S'  THEN SAY UT1.I1                                         
         I1 = I1 + 1                                                     
         UT1.I1 = 'DDNAME='LEFT(DDNAME,08),                              
                  'STEPNAME='LEFT(STEPNAME,08),                          
                  'DSID='RIGHT(DSID,04,'0'),                             
                  'RECCOUNT='RIGHT(RECCOUNT,08,'0')                      
         UT1.I1 = '-'CENTER(UT1.I1,61)'-'                                
0 IF TESTE = 'S'  THEN SAY UT1.I1                                         
1         I1 = I1 + 1                                                     
2         UT1.I1 = LEFT('-',63,'-')                                       
3 IF TESTE = 'S'  THEN SAY UT1.I1                                         
4                                                                         
5         /* ABRE O FILE */                                               
6        "EXECIO 0 DISKR "ISFDDNAME.JX" (STEM LINE.)"                     
7                                                                         
8         /* TRATAMENTO PARA TODOS OS REGISTROS */                        
9         DO FOREVER                                                      
0                                                                         
1            /* LEITURA DO REGISTRO */                                    
2           "EXECIO 1 DISKR "ISFDDNAME.JX" (STEM LINE.)"                  
3            IF RC <> 0  THEN LEAVE                                       
4                                                                         
5            /* VERIFICA SE SEARCH E APLICADO */                          
6            IF SEARCH <> ''  THEN DO                                     
7               DO KX = 1 TO WORDS(SEARCH) BY 1                           
8                  TALLY1 = TRANSLATE(WORD(SEARCH,KX),' ','_')            
9                  IF INDEX(LINE.1,TALLY1) <> 0  THEN DO                  
0                     LEAVE                                               
1                  END                                                    
2               END                                                       
3            END                                                          
4                                                                         
            /* GRAVACAO DO REGISTRO NA SAIDA */                          
            I1 = I1 + 1                                                  
            UT1.I1 = LINE.1                                              
 IF TESTE = 'S'  THEN SAY STRIP(UT1.I1,'T')                              
         END                                                             
                                                                         
         /* FECHA O FILE */                                              
        "EXECIO 0 DISKR "ISFDDNAME.JX" (FINIS STEM LINE.)"               
      END                                                                
                                                                         
      /* ELIMINA JOB PESQUISADO */                                       
      IF PURGE = 'S'  THEN DO                                            
         ADDRESS SDSF "ISFACT ST TOKEN('"TOKEN.IX"') PARM(NP P)"         
         CALL VERIFICA_RC                                                
 IF TESTE = 'S'  THEN SAY 'JOBNAME='LEFT(JNAME.IX,08),                   
                          'JOBNUMBER='JOBNUMBER 'ELIMINADO'              
      END                                                                
                                                                         
   END                                                                   
                                                                         
   /* DESATIVA SERVICO SDSF */                                           
   RC = ISFCALLS('OFF')                                                  
                                                                         
   /* ELIMINA ARQUIVO DE SAIDA */                                        
  "DELETE '"SYSUT1"'"       /* ELIMINA ARQUIVO SYSUT1 */                 

   /* VERIFICA SE EXISTE REGISTROS NO ARQUIVO */                         
   IF I1 = 0  THEN DO                                                    
      SAY 'ERRO - NAO HA REGISTROS PARA GRAVACAO'                        
      EXIT 12                                                            
   END                                                                   
                                                                         
   /* GRAVA ARQUIVO DE SAIDA */                                          
  "FREE FILE(SYSUT1)"                                                    
  "ALLOC FILE(SYSUT1) DSN("SYSUT1") NEW",                                
        "UNIT(SYSDA) SPACE(01 01) TRACKS",                               
        "DSORG(PS) RECFM(V B) LRECL(256) BLKSIZE(0)"                     
   IF RC <> 0  THEN DO                                                   
      SAY "ERRO NA CRIACAO DO ARQUIVO SYSUT1 - RC="RC SYSUT1             
      EXIT 12                                                            
   END                                                                   
                                                                         
   /* GRAVA ARQUIVO */                                                   
  "EXECIO "I1" DISKW SYSUT1 (FINIS STEM UT1.)"                           
   IF RC <> 0  THEN DO                                                   
      SAY "ERRO NA GRAVACAO DO ARQUIVO SYSUT1 - RC="RC SYSUT1            
     EXIT 12                                                             
   END                                                                   
  "FREE FILE(SYSUT1)"                                                    
   SAY 'ARQUIVO GRAVADO COM 'I1' REGISTROS'                              
   
   /* FINALIZA PROGRAMA */                                               
 RETURN 0                                                                
 EXIT                                                                    
                                                                         
                                                                         
                                                                         
                                                                         
 VERIFICA_RC: /* LISTA MENSAGEM DE ERRO NO ACESSO AO SDSF */             
   /* SE RC=0 - OK */                                                    
   IF RC = 0  THEN RETURN                                                
                                                                         
   /* SE RC<>0 - LISTA MENSAGEM DE ERRO */                               
   IF ISFMSG <> ''   THEN SAY 'REXX31A - 'ISFMSG                         
   DO IX = 1 TO ISFMSG2.0 BY 1                                           
      SAY 'REXX31A - 'ISFMSG2.IX                                         
   END                                                                   
                                                                         
 EXIT 20                                                                 