/* REXX - REXX22   - TESTE DE COMANDOS                               */ 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* DEFINICAO DE VARIAVEIS */                                          
  CAMPO1 = 'ABCDEF GHIJKL MNOPQRST '||'0123456789'                      
  SAY 'CAMPO1='CAMPO1                                                   
  CAMPO2 = '5C'X                                                        
  SAY 'CAMPO2='CAMPO2                                                   
                                                                        
                                                                        
  /* OBTEM INFORMACOES DE UM ARQUIVO */                                 
TRACE O                                                                 
  SYSUT1 = 'INEFE00.WORKBOOK.REXXX'                                     
  SAY;SAY;SAY;SAY                                                       
  SAY '-----------------------------------------------------------'     
  SAY '    VERIFICA SE O ARQUIVO EXISTE'                                
  SAY '      OK = SYSDSN(SYSUT1)'                                       
  SAY                                                                   
                                                                        
  OK = SYSDSN(SYSUT1)                                                   
  SAY 'OK='OK                                                           
                                                                        
  SYSUT1 = 'INEFE00.WORKBOOK.REXX'                                      
  SAY;SAY;SAY;SAY                                                       
     SAY '-----------------------------------------------------------'     
  SAY '    VERIFICA SE O ARQUIVO EXISTE'                                
  SAY '      OK = SYSDSN(SYSUT1)'                                       
  SAY                                                                   
                                                                        
  OK = SYSDSN(SYSUT1)                                                   
  SAY 'OK='OK                                                           
                                                                        
  SAY;SAY;SAY;SAY                                                       
  SAY '-----------------------------------------------------------'     
  SAY '    OBTEM INFORMACOES DE UM ARQUIVO'                             
  SAY '      RC = LISTDSI(SYSUT1)'                                      
  SAY                                                                   
                                                                        
  RC = LISTDSI(SYSUT1)                                                  
  IF RC = 0 THEN DO                                                     
     SAY "SUCESSO NA OBTENCAO DE INFORMACOES DO ARQUIVO"                
     SAY "SYSADIRBLK ="SYSADIRBLK    /* SYSADIRBLK =         */         
     SAY "SYSALLOC   ="SYSALLOC      /* SYSALLOC   =15       */         
     SAY "SYSBLKSIZE ="SYSBLKSIZE    /* SYSBLKSIZE =32720    */         
     SAY "SYSCREATE  ="SYSCREATE     /* SYSCREATE  =1997/104 */         
     SAY "SYSDSORG   ="SYSDSORG      /* SYSDSORG   =PO       */         
     SAY "SYSDSNAME  ="SYSDSNAME     /* SYSDSNAME  =DSN.PDS  */         
     SAY "SYSEXTENTS ="SYSEXTENTS    /* SYSEXTENTS =1        */         
     SAY "SYSEXDATE  ="SYSEXDATE     /* SYSEXDATE  =0        */         
           SAY "SYSKEYLEN  ="SYSKEYLEN     /* SYSKEYLEN  =0        */         
     SAY "SYSLRECL   ="SYSLRECL      /* SYSLRECL   =80       */         
     SAY "SYSMEMBERS ="SYSMEMBERS    /* SYSMEMBERS =         */         
     SAY "SYSPASSWORD="SYSPASSWORD   /* SYSPASSWORD=NONE     */         
     SAY "SYSPRIMARY ="SYSPRIMARY    /* SYSPRIMARY =15       */         
     SAY "SYSREFDATE ="SYSREFDATE    /* SYSREFDATE =1997/107 */         
     SAY "SYSRACFA   ="SYSRACFA      /* SYSRACFA   =GENERIC  */         
     SAY "SYSRECFM   ="SYSRECFM      /* SYSRECFM   =FB       */         
     SAY "SYSSECONDS ="SYSSECONDS    /* SYSSECONDS =1        */         
     SAY "SYSTRKSCYL ="SYSTRKSCYL    /* SYSTRKSCYL =15       */         
     SAY "SYSUNIT    ="SYSUNIT       /* SYSUNIT    =3390     */         
     SAY "SYSUNITS   ="SYSUNITS      /* SYSUNITS   =TRACK    */         
     SAY "SYSUPDATED ="SYSUPDATED    /* SYSUPDATED =YES      */         
     SAY "SYSUSED    ="SYSUSED       /* SYSUSED    =N/A      */         
     SAY "SYSVOLUME  ="SYSVOLUME     /* SYSVOLUME  =WORK01   */         
  END                                                                   
  ELSE DO                                                               
     SAY "ERRO NA OBTENCAO DE INFORMACOES DO ARQUIVO"                   
     SAY "SYSREASON  ="SYSREASON   /* SYSREASON  = 0005 */              
     SAY "SYSMSGLVL1 ="SYSMSGLVL1  /* SYSMSGLVL1=IKJ58400I LISTDSI      
                                       FAILED. */                       
     SAY "SYSMSGLVL2 ="SYSMSGLVL2  /* SYSMSGLVL2=IKJ58405I DATA SET     
                                       NOT CATALOGUEDE. */              
  END                                                                   
     SAY;SAY;SAY;SAY                                                       
  SAY '-----------------------------------------------------------'     
  SAY '    OBTEM INFORMACOES DE UM ARQUIVO PDS/E'                       
  SAY '      RC = LISTDSI(SYSUT1 "DIRECTORY")'                          
  SAY                                                                   
                                                                        
  SYSUT1 = 'INEFE00.WORKBOOK.REXX'                                      
  RC = LISTDSI(SYSUT1 'DIRECTORY')                                      
  IF RC = 0 THEN DO                                                     
     SAY "SUCESSO NA OBTENCAO DE INFORMACOES DO ARQUIVO"                
     SAY "SYSADIRBLK ="SYSADIRBLK    /* SYSADIRBLK =         */         
     SAY "SYSALLOC   ="SYSALLOC      /* SYSALLOC   =15       */         
     SAY "SYSBLKSIZE ="SYSBLKSIZE    /* SYSBLKSIZE =32720    */         
     SAY "SYSCREATE  ="SYSCREATE     /* SYSCREATE  =1997/104 */         
     SAY "SYSDSORG   ="SYSDSORG      /* SYSDSORG   =PO       */         
     SAY "SYSDSNAME  ="SYSDSNAME     /* SYSDSNAME  =DSN.PDS  */         
     SAY "SYSEXTENTS ="SYSEXTENTS    /* SYSEXTENTS =1        */         
     SAY "SYSEXDATE  ="SYSEXDATE     /* SYSEXDATE  =0        */         
     SAY "SYSKEYLEN  ="SYSKEYLEN     /* SYSKEYLEN  =0        */         
     SAY "SYSLRECL   ="SYSLRECL      /* SYSLRECL   =80       */         
     SAY "SYSMEMBERS ="SYSMEMBERS    /* SYSMEMBERS =         */         
     SAY "SYSPASSWORD="SYSPASSWORD   /* SYSPASSWORD=NONE     */         
     SAY "SYSPRIMARY ="SYSPRIMARY    /* SYSPRIMARY =15       */         
     SAY "SYSREFDATE ="SYSREFDATE    /* SYSREFDATE =1997/107 */         
     SAY "SYSRACFA   ="SYSRACFA      /* SYSRACFA   =GENERIC  */         
     SAY "SYSRECFM   ="SYSRECFM      /* SYSRECFM   =FB       */         
     SAY "SYSSECONDS ="SYSSECONDS    /* SYSSECONDS =1        */         
     SAY "SYSTRKSCYL ="SYSTRKSCYL    /* SYSTRKSCYL =15       */         
     SAY "SYSUNIT    ="SYSUNIT       /* SYSUNIT    =3390     */         
     SAY "SYSUNITS   ="SYSUNITS      /* SYSUNITS   =TRACK    */         
     SAY "SYSUPDATED ="SYSUPDATED    /* SYSUPDATED =YES      */         
     SAY "SYSUSED    ="SYSUSED       /* SYSUSED    =N/A      */         
     SAY "SYSVOLUME  ="SYSVOLUME     /* SYSVOLUME  =WORK01   */         
  END                                                                   
  ELSE DO                                                               
     SAY "ERRO NA OBTENCAO DE INFORMACOES DO ARQUIVO"                   
     SAY "SYSREASON  ="SYSREASON   /* SYSREASON  = 0005 */              
     SAY "SYSMSGLVL1 ="SYSMSGLVL1  /* SYSMSGLVL1=IKJ58400I LISTDSI      
                                       FAILED. */                       
     SAY "SYSMSGLVL2 ="SYSMSGLVL2  /* SYSMSGLVL2=IKJ58405I DATA SET     
                                       NOT CATALOGUEDE. */              
  END                                                                   
                                                                        
  SAY;SAY;SAY;SAY                                                       
  SAY '-----------------------------------------------------------'     
  SAY '    OBTEM RELACAO DE MEMBROS DE UM DIRETORIO'                    
  SAY '      ADDRESS TSO "LISTDS '''"SYSUT1"''' MEMBERS"'               
  SAY                                                                   
                                                                        
  DIR. = ''                                                             
     OT = OUTTRAP('DIR.')                                                  
  ADDRESS TSO "LISTDS '"SYSUT1"' MEMBERS"                               
  OT = OUTTRAP('OFF')                                                   
                                                                        
  DO I = 7 TO DIR.0 BY 1                                                
     SAY 'MEMBRO='STRIP(SUBSTR(DIR.I,3,8))                              
  END                                                                   
                                                                        
  SAY;SAY;SAY;SAY                                                       