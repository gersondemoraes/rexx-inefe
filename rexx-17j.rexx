//#00REX17 JOB (ACCT),'TREINAMENTO REXX',CLASS=A,NOTIFY=&SYSUID         
//*                                                                     
//*====================================================*                
//* CRIACAO DE ARQUIVOS PARA TESTE DE ARQUIVO VSAM     *                
//*====================================================*                
//STEP01   EXEC PGM=IEFBR14                                             
//QSAM     DD DISP=(MOD,DELETE),DSN=INEFE00.WORKBOOK.REXX.QSAM,         
//             UNIT=SYSDA,SPACE=(TRK,(1,1),RLSE),                       
//             DSORG=PS,RECFM=FB,LRECL=80,BLKSIZE=0                     
//*                                                                     
//STEP02   EXEC PGM=IEFBR14                                             
//QSAM     DD DISP=(NEW,CATLG),DSN=INEFE00.WORKBOOK.REXX.QSAM,          
//             UNIT=SYSDA,SPACE=(TRK,(1,1),RLSE),                       
//             DSORG=PS,RECFM=FB,LRECL=80,BLKSIZE=0                     
//*                                                                     
//STEP03   EXEC PGM=IDCAMS                                              
//SYSPRINT DD SYSOUT=*                                                  
//ENTRADA  DD *                                                         
001 REGISTRO 01 DE TESTE DO ARQUIVO VSAM                                
002 REGISTRO 02 DE TESTE DO ARQUIVO VSAM                                
003 REGISTRO 03 DE TESTE DO ARQUIVO VSAM                                
004 REGISTRO 04 DE TESTE DO ARQUIVO VSAM                                
//SYSIN    DD *                                                         
                                                                       
/* FORCA DELECAO DO ARQUIVO VSAM */                                   
DELETE INEFE00.WORKBOOK.REXX.VSAM                                     
SET MAXCC = 0                                                         
                                                                      
/* CRIACAO DO ARQUIVO VSAM */                                         
DEFINE CLUSTER (NAME(INEFE00.WORKBOOK.REXX.VSAM) -                    
       INDEXED SHAREOPTIONS(2 3))                -                    
  DATA (NAME(INEFE00.WORKBOOK.REXX.VSAM.DATA)    -                    
       VOLUME(WORK01)                            -                    
       RECORDS(100 200)                          -                    
       KEYS(03 01)                               -                    
       CONTROLINTERVALSIZE(4096)                 -                    
       RECORDSIZE(80 80)                         -                    
       FREESPACE(0 0))                           -                    
 INDEX (NAME(INEFE00.WORKBOOK.REXX.VSAM.INDEX)   -                    
       VOLUME(WORK01))                                                
                                                                      
/* REPRO INICIAL */                                                   
REPRO INFILE(ENTRADA) OUTDATASET(INEFE00.WORKBOOK.REXX.VSAM)          