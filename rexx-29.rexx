/* REXX - REXX29   - TESTE DE COMANDOS                               */ 
  MSGT = MSG(OFF)                                                       
                                                                        
  /* OBTEM JOBNAME E JOBNUMBER CORRENTE */                              
  CVT       = STORAGE(10,04)                      /* FLCCVT-PSA */      
  TCBP      = STORAGE(D2X(C2D(CVT)),04)           /* CVTTCBP    */      
  TCB       = STORAGE(D2X(C2D(TCBP) + 04),04)     /* TCB        */      
  JSCB      = STORAGE(D2X(C2D(TCB) + 180),04)     /* JSCB       */      
  SSIB      = STORAGE(D2X(C2D(JSCB) + 316),04)    /* SSIB       */      
  TCBTIO    = STORAGE(D2X(C2D(TCB) + 12),04)      /* TCBTIO     */      
  JOBNAME   = STRIP(STORAGE(D2X(C2D(TCBTIO)),08)) /* JOBNAME    */      
  JOBNUMBER = STORAGE(D2X(C2D(SSIB) + 12),08)     /* JOBNUMBER  */      
  SAY 'JOBNAME='JOBNAME 'JOBNUMBER='JOBNUMBER                           
                                                                        
RETURN 2                                                                