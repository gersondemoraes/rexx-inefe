 /* REXX - REXX44   - TESTE DE UM PANEL DINAMICO                      */ 
                                                                         
   /* ALOCA ARQUIVO ARQ01 */                                             
   SYSUT2 = 'INEFE00.WORKBOOK.REXX(ARQ01)'                               
  "FREE FI(SYSUT2)"                                                      
  "ALLOC FI(SYSUT2) DA('"SYSUT2"') SHR"                                  
   IF RC <> 0  THEN DO                                                   
      SAY 'ERRO DE I/O NA ALOCACAO DO ARQUIVO 'SYSUT2' - RC='RC          
      EXIT 12                                                            
   END                                                                   
                                                                         
   /* OBTEM CONTEUDO DO ARQUIVO ARQ01 */                                 
   DROP UT2.                                                             
  "EXECIO * DISKR SYSUT2(FINIS STEM UT2.)"                               
   XRC = RC                                                              
  "FREE FI(SYSUT2)"                                                      
   I2 = UT2.0                                                            
   IF XRC <> 0  THEN DO                                                  
      SAY 'ERRO DE I/O NA LEITURA DO ARQUIVO 'SYSUT2' - RC='XRC          
      EXIT 12                                                            
   END                                                                   
                                                                         
   /* CRIA ARQUIVO DE TELA */                                            
   DYNLIB = 'DYN'RANDOM(99999)                                           
   CMD = "ALLOC FI("DYNLIB") RTDSN(SYSDSNAME)",                          
               "NEW DELETE REUSE SPACE(1,1)",                            
               "LRECL(80) BLKSIZE(0) DIR(5)"                             
   RC = BPXWDYN(CMD)                                                     
   IF RC <> 0  THEN DO                                                   
      SAY 'ERRO NA ALOCACAO DO ARQUIVO TEMPORARIO - RC='RC DYNLIB        
      EXIT 12                                                            
   END                                                                   
   ISPDYN = SYSDSNAME                                                    
                                                                         
   /* MONTA TELA BASICA */                                               
   MAXLINES = I2                                                         
   DYNDATA = ''                                                          
   DO I = 1 TO I2 BY 1                                                   
                                                                         
      /* VERIFICA TROCA DE CARACTERES ESPECIAIS */                       
      TALLY1 = 1                                                         
      DO FOREVER                                                         
         /* IDENTIFICA DESVIOS */                                        
         TALLY1 = INDEX(UT2.I,'$',TALLY1)                                
         IF TALLY1 = 0  THEN LEAVE                                       
                                                                         
         /* OBTEM PALAVRA */                                             
         PALAVRA = WORD(SUBSTR(UT2.I,TALLY1 + 1),01)                     
         PALAVRA = TRANSLATE(PALAVRA,'     ','@#!{$')                    
                                                                         
         /* INCLUI PALAVRA NA TABELA */                                  
 /*      IF WORDPOS(PALAVRA,HCMDS) = 0  THEN DO                          
            HCMDS = HCMDS PALAVRA                                        
           "ISPEXEC VPUT (HCMDS) PROFILE"                                
         END                                                             
 */      TALLY1 = TALLY1 + 1                                             
      END                                                                
                                                                         
      /* CONVERTE CARACTERES DE CONTROLE */                              
      UT2.I = TRANSLATE(UT2.I,CORES,'@#!{$^')                            
      UT2.I = LEFT(UT2.I,80)                                             
                                                                         
      /* INCLUI LINHA NOVA NA TELA */                                    
      DYNDATA =DYNDATA||UT2.I                                            
   END                                                                   
   TAMANHO = LENGTH(DYNDATA)                                             
                                                                         
   /* EXIBICAO DA TELA */                                                
   CURLINE = 1                /* POSICIONA A LINHA INICIAL */            
   QTDLINHAS_TELA = 39                                                   
   DO UNTIL XRC > 0                                                      
 TRACE OFF                                                               
      /* VERIFICA SE FOI PEDIDO O NUMERO DE LINHA */                     
      IF DATATYPE(ZCMD,'N') = 1  THEN CURLINE = ZCMD                     
      ZCMD = ''                                                          
                                                                         
      /* POSICIONA INICIO DOS CAMPOS NA TELA */                          
      TALLY1 = CURLINE * (TAMANHO_LINHA + 2) - TAMANHO_LINHA - 1         
      IF TALLY1 < 1  THEN TALLY1 = 1                                     
                                                                         
      /* EXIBE A TELA */                                                 
     "ISPEXEC CONTROL DISPLAY REFRESH"                                   
     "ISPEXEC DISPLAY PANEL(HLPT02)"                                     
      XRC = RC; XMENSAG = ''                                             
                                                                         
      /* VERIFICA COMANDOS PADRAO DE SAIDA DA TELA */                    
      IF XRC <> 0  THEN DO                                               
         IF CMD = 'MENU'  THEN RETURN 12                                 
         RETURN 3                                                        
      END                                                                
      IF SUBSTR(ZCMD,01,03) = 'CAN'  THEN DO                             
         RETURN 12                                                       
      END                                                                
                                                                         
      /* VERIFICA SE HOUVE DIGITACAO DE COMANDO VALIDO */                
      IF ZCMD <> ''  THEN DO                                             
         IF ZCMD = 'ENCRIPTA' & WORDPOS(USERID(),HADM) <> 0  THEN DO     
            RETORNO = HLPR04(HELPLIB,'C')                                
            XMENSAG = DELWORD(RETORNO,01,01)                             
                                                                         
            /* REGISTRA LOG */                                           
            RETORNO = HLPRLOG(HELPLOG,TITULOL,'ENCRIPTA',XMENSAG)        
                                                                         
            ITERATE                                                      
         END                                                             
         IF ZCMD = 'DECRIPTA' & WORDPOS(USERID(),HADM) <> 0  THEN DO     
            RETORNO = HLPR04(HELPLIB,'D')                                
            XMENSAG = DELWORD(RETORNO,01,01)                             
                                                                         
            /* REGISTRA LOG */                                           
            RETORNO = HLPRLOG(HELPLOG,TITULOL,'DECRIPTA',XMENSAG)        
                                                                         
            ITERATE                                                      
         END                                                             
         IF WORD(ZCMD,01) = 'SUB' & WORDPOS(USERID(),HADM) <> 0  THEN DO 
            TALLY3 = DELWORD(ZCMD,01,01)                                 
            RETORNO = HLPR03(ARG(1),CMDX,ARG(3),HELPWORK,TALLY3)         
            XMENSAG = DELWORD(RETORNO,01,01)                             
                                                                         
            /* REGISTRA LOG */                                           
            RETORNO = HLPRLOG(HELPLOG,TITULOL,CMD,'SUBMISSAO 'XMENSAG)   
                                                                         
            ITERATE                                                      
         END                                                             
         IF ZCMD = 'EDITA' & WORDPOS(USERID(),HADM) <> 0  THEN DO        
            ADDRESS ISPEXEC "EDIT DATASET("SYSUT2")"                     
                                                                         
            /* REGISTRA LOG */                                           
            PARSE VAR SYSUT2 TALLY01 '(' TALLY02 ')'                     
            RETORNO = HLPRLOG(HELPLOG,TITULOL,CMD,'EDICAO')              
                                                                         
            SIGNAL PONTO01                                               
         END                                                             
         IF ZCMD = 'HELPLOG'  THEN DO                                    
            ADDRESS ISPEXEC "VIEW DATASET("HELPLOG")"                    
            SIGNAL PONTO01                                               
         END                                                             
                                                                         
         IF DATATYPE(ZCMD,'N') = 1  THEN ITERATE                         
                                                                         
         /* VERIFICA SE E ALGUM COMANDO PARA NOVA PESQUISA */            
         TALLY2 = HELPLIB'('ZCMD')'                                      
         OK = SYSDSN("'"TALLY2"'")                                       
         IF OK = 'OK'  THEN DO                                           
            RETURN 0 ZCMD                                                
         END                                                             
      END                                                                
                                                                         
      /* OBTEM INFORMACOES DIGITADAS */                                  
      RETORNO = STRIP(HLPRLIN())                                         
      PARSE VAR RETORNO LINHA COLUNA                                     
      RETORNO = STRIP(HLPRCURS())                                        
      IF SUBSTR(RETORNO,01,04) = 'HELP'  THEN DO                         
         XMENSAG = 'UTILIZE O COMANDO "TSO 'RETORNO'"'                   
         ITERATE                                                         
      END                                                                
                                                                         
      /* OBTEM INFORMACOES DIGITADAS */                                  
     "ISPEXEC VGET (ZVERB,ZSCROLLA,ZSCROLLN)"                            
 TRACE OFF                                                               
      SELECT                                                             
        WHEN ZVERB = 'UP' THEN DO                                        
          IF (CURLINE - QTDLINHAS_TELA) < 1  THEN DO                     
             XMENSAG = 'INICIO DOS DADOS'                                
             CURLINE = 1                                                 
 /*          ITERATE */                                                  
          END                                                            
          IF ZSCROLLA = 'MAX' THEN                                       
             CURLINE = 1                                                 
          ELSE                                                           
             CURLINE = MAX(1, CURLINE - ZSCROLLN)                        
         END                                                             
        WHEN ZVERB = 'DOWN' THEN DO                                      
          IF (CURLINE + QTDLINHAS_TELA) > MAXLINES  THEN DO              
             XMENSAG = 'FIM DOS DADOS'                                   
             ITERATE                                                     
          END                                                            
          IF ZSCROLLA = 'MAX' THEN                                       
             CURLINE = MAXLINES                                          
          ELSE                                                           
          IF LINHA < 5  THEN                                             
             CURLINE = MIN(MAXLINES, CURLINE + ZSCROLLN)                 
          ELSE DO                                                        
             CURLINE = CURLINE + (LINHA - 4)                             
          END                                                            
         END                                                             
        OTHERWISE NOP                                                    
      END                                                                
      IF DATATYPE(ZSCROLLN,'N') = 1  THEN DO                             
         IF QTDLINHAS_TELA = 0  THEN QTDLINHAS_TELA = ZSCROLLN           
      END                                                                
 TRACE OFF                                                               
                                                                         
      /* REPOSICIONA LINHA INICIAL DA TELA */                            
      IF CURLINE >= 1 THEN DO                                            
         IF CURLINE <= I2  THEN DO                                       
            DYNDATA = ''                                                 
            DO I = CURLINE TO I2 BY 1                                    
               DYNDATA =DYNDATA||UT2.I                                   
            END                                                          
         END                                                             
      END                                                                
                                                                         
      /* OBTEM CONTEUDO DA POSICAO DO CURSOR */                          
      PALAVRA = HLPRCUR()                                                
      TALLY2 = HELPLIB'('PALAVRA')'                                      
      OK = SYSDSN("'"TALLY2"'")                                          
      IF OK = 'OK'  THEN DO                                              
         RETURN 0 PALAVRA                                                
      END                                                                
   END                                                                   
                                                                         
 RETURN 2                                                                