//REXCL    PROC STUB=EFPL,                     TYPE OF STUB            
//             OPTIONS='XREF OBJECT NOCEXEC SL',                       
//             MBR=,                                                   
//             BIBLIN=,                                                
//             BIBLOUT=                                                
//*                                                                    
//*-----------------------------------------------------------------   
//* COMPILE REXX PROGRAM                                               
//*-----------------------------------------------------------------   
//REXX     EXEC PGM=REXXCOMP,                                          
//             PARM='&OPTIONS'                                         
//STEPLIB  DD DISP=SHR,DSN=FAN140.SFANLMD                              
//SYSPUNCH DD DISP=(NEW,PASS),DSN=&&OBJECT,                            
//             UNIT=SYSDA,SPACE=(800,(800,100))                        
//SYSIN    DD DISP=SHR,DSN=&BIBLIN(&MBR)                               
//SYSPRINT DD SYSOUT=*                                                 
//SYSTERM  DD SYSOUT=*                                                 
//*                                                                    
//*-----------------------------------------------------------------   
//* PREPARE SYSLIN DATA SET FOR SUBSEQUENT LINK STEP.                  
//*-----------------------------------------------------------------   
//PLKED    EXEC PGM=IRXJCL,COND=(8,LT,REXX),                           
//             PARM='REXXL &STUB'                                      
//SYSEXEC  DD DISP=SHR,DSN=FAN140.SEAGCMD                              
//SYSIN    DD DISP=(OLD,DELETE),DSN=&&OBJECT                            
//SYSOUT   DD DISP=(MOD,PASS),DSN=&&SYSOUT,                             
//             UNIT=SYSDA,SPACE=(800,(800,100)),                        
//             DCB=(RECFM=FB,LRECL=80,BLKSIZE=800)                      
//SYSTSPRT DD DUMMY                                                     
//*                                                                     
//*-----------------------------------------------------------------    
//* LINK TOGETHER STUB AND PROGRAM.                                     
//*-----------------------------------------------------------------    
//LKED     EXEC PGM=HEWL,COND=((9,LT,REXX),(0,NE,PLKED)),               
//             PARM='LIST,AMODE=31,RMODE=ANY,RENT,MAP'                  
//SYSLIB   DD DISP=SHR,DSN=FAN140.SEAGLMD                               
//SYSUT1   DD UNIT=SYSDA,SPACE=(1024,(200,20))                          
//SYSLMOD  DD DISP=SHR,DSN=&BIBLOUT(&MBR)                               
//SYSLIN   DD DISP=(OLD,DELETE),DSN=&&SYSOUT                            
//SYSPRINT DD SYSOUT=*                                                  
//         PEND                                                         