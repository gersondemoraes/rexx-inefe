 /* REXX - REXX32   - TESTE ACESSANDO DB2                             */ 
                                                                         
   /* INICIALIZA VARIAVEIS */                                            
   DB2SSID = 'DB9G'                                                      
   LOCATION = ''                                                         
   TESTE = 'S'                                                           
                                                                         
   /* ALOCA ISPLLIB PARA LOAD DO DB2 */                                  
 /*ISPLLIB = 'DSN910.SDSNLOAD'                                           
   ADDRESS ISPEXEC "LIBDEF ISPLLIB DATASET ID('"ISPLLIB"')" */           
                                                                         
   /* ABRE CONEXAO DB2 */                                                
   ADDRESS TSO "SUBCOM DSNREXX"                                          
   IF RC = 1  THEN RC = RXSUBCOM('ADD', 'DSNREXX', 'DSNREXX')            
 IF TESTE = 'S'  THEN SAY 'RC ='RC' - CONEXAO SUBCOMM'                   
   IF RC > 1 THEN DO                                                     
      SAY 'RC ='RC' - ERRO NA ABERTURA DE CONEXAO AO DB2'                
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* CONECTA SESSAO TSO AO DB2 */                                       
   ADDRESS DSNREXX CONNECT DB2SSID                                       
 IF TESTE = 'S'  THEN SAY 'SQL='SQLCODE' - CONNECT DB2'                  
   IF SQLCODE <> 0 THEN DO                                               
     SAY 'SQL='SQLCODE' - ERRO AO CONECTAR DB2'                   
     SIGNAL RC8                                                   
  END                                                             
                                                                  
  /* CAMPOS DO SELECT */                                          
  CAMPOS = 'CREATOR__, TYPE, DBNAME__, TSNAME__, DBID, COLCOUNT'  
IF TESTE = 'S'  THEN SAY CAMPOS                                   
  TABELA = 'SYSIBM.SYSTABLES'                                     
                                                                  
  /* MONTA SQL */                                                 
  SQL = "SELECT "TRANSLATE(CAMPOS,' ','_'),                       
        "  FROM "LOCATION||TABELA,                                
        " WHERE NAME = 'COPA_MUNDO'"                              
/*      " FETCH FIRST 1 ROW ONLY"  */                             
                                                                  
  /* EXECUTA DECLARE CURSOR */                                    
  ADDRESS DSNREXX "EXECSQL DECLARE C1 CURSOR FOR S1"              
IF TESTE = 'S'  THEN SAY 'SQL='SQLCODE' - DECLARE C1'             
  IF SQLCODE <> 0 THEN DO                                         
     SAY 'SQL='SQLCODE' - ERRO NO DECLARE CURSOR'                 
     SIGNAL RC8                                                   
  END                                                             
                                                                  
  /* EXECUTA PREPARE CURSOR */                                    
  ADDRESS DSNREXX "EXECSQL PREPARE S1 INTO :OUTSQLDA FROM:SQL"    
 IF TESTE = 'S'  THEN SAY 'SQL='SQLCODE' - PREPARE S1'                   
   IF SQLCODE <> 0 THEN DO                                               
      SAY 'SQL='SQLCODE' - ERRO NO PREPARE'                              
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* EXECUTA OPEN CURSOR */                                             
   ADDRESS DSNREXX "EXECSQL OPEN C1"                                     
 IF TESTE = 'S'  THEN SAY 'SQL='SLQCODE' - OPEN CURSOR'                  
   IF SQLCODE <> 0 THEN DO                                               
      SELECT                                                             
        WHEN SQLCODE = -551  THEN SAY 'SQL='SQLCODE' - ERRO - USUARIO',  
                       'SEM AUTORIZACAO NA TABELA DB2 - 'TABELA          
        OTHERWISE SAY 'SQL='SQLCODE' - ERRO NO OPEN CURSOR'              
      END                                                                
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* MONTA CABECALHO */                                                 
   TALLY4 = ''                                                           
   DO I = 1 TO WORDS(CAMPOS) BY 1                                        
      TALLY1 = WORD(CAMPOS,I)                                            
      TALLY4 = TALLY4 TALLY1                                             
   END                                                                   
TALLY4 = TRANSLATE(TALLY4,'  ',',_')
IF TESTE = 'S'  THEN SAY 'SEQ 'TALLY4
                                                                         
   /* LOOP PARA FETCH */                                                 
   SEQUENCIA = 0                                                         
   DO FOREVER                                                            
                                                                         
      /* EXECUTA FETCH CURSOR */                                         
      ADDRESS DSNREXX "EXECSQL FETCH C1 USING DESCRIPTOR :OUTSQLDA"      
                                                                         
      /* TESTE DO SQLCODE */                                             
      IF SQLCODE = +100  THEN DO                                         
         SAY 'SQL='SQLCODE' - FIM DE REGISTROS NA TABELA 'TABELA         
                                                                         
         /* FECHA CURSOR */                                              
         ADDRESS DSNREXX "EXECSQL CLOSE C1"                              
         LEAVE                                                           
      END                                                                
                                                                         
      IF SQLCODE <> 0 THEN DO                                            
         SAY 'SQL='SQLCODE' - ERRO NO FETCH CURSOR'                      
         SIGNAL RC8                                                      
      END                                                                
                                                                         
      /* SEPARA O CONTEUDO DOS CAMPOS */                                 
      TALLY4 = ''                                                        
      DO I = 1 TO WORDS(CAMPOS) BY 1                                     
               TALLY1 = TRANSLATE(WORD(CAMPOS,I),' ',',')                      
         TALLY3 = LEFT(OUTSQLDA.I.SQLDATA,LENGTH(TALLY1))                
         TALLY4 = TALLY4 TALLY3                                          
      END                                                                
      SEQUENCIA = SEQUENCIA + 1                                          
 IF TESTE = 'S'  THEN SAY RIGHT(SEQUENCIA,03,'0') TALLY4                 
                                                                         
   END                                                                   
                                                                         
   /* DESCONECTA SESSAO TSO AO DB2 */                                    
   ADDRESS DSNREXX "DISCONNECT"                                          
   IF SQLCODE <> 0 THEN DO                                               
      SAY 'SQL='SQLCODE' - ERRO AO DESCONECTAR DB2'                      
      SIGNAL RC8                                                         
   END                                                                   
                                                                         
   /* DESALOCA ISPLLIB */                                                
   ADDRESS ISPEXEC "LIBDEF ISPLLIB"                                      
                                                                         
 RETURN 2                                                                
                                                                         
                                                                         
                                                                         
                                                                         
 RC8:                                                                    
                                                                          
   /* DESALOCA ISPLLIB */                                                
   ADDRESS ISPEXEC "LIBDEF ISPLLIB"                                      
 EXIT 8                                                                  