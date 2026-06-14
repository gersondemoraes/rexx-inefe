/* REXX - REXX46   - TESTE DE COMANDO DE CONSOLE                     */ 
  MSGT = MSG('OFF')                                                     
                                                                        
TRACE O                                                                 
  IMAGEM = ''                                                           
  COMANDO = 'D A,L'                                                     
  IF IMAGEM <> ''  THEN COMANDO = IMAGEM','COMANDO                      
  CMD = '/RO 'COMANDO                                                   
  CMD = '/ 'COMANDO                                                     
                                                                        
  DROP ISFULOG.                                                         
                                                                        
  RC = ISFCALLS('ON')                                                   
  ISFCONS = 'ZOS'                                                       
  ADDRESS SDSF "ISFEXEC '"CMD"'"                                        
  XRC = RC                                                              
  ISFTMARK = 'ALL'                                                      
  RC = ISFCALLS('OFF')                                                  
                                                                        
  SAY 'ISFULOG.0='ISFULOG.0                                             
  DO I = 1 TO ISFULOG.0 BY 1                                            
     SAY 'ISFULOG.'I'='ISFULOG.I                                        
  END                                                                   
EXIT 0                                                                  