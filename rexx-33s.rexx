 )CM                                                                     
 )CM TESTE DA CRIACAO DE UM STRING ATRAVES DE SKEL                       
 )CM                                                                     
 )CM CARTAO JOB                                                          
 //#00REX33 JOB (ACCT),'TREINAMENTO REXX',CLASS=A,NOTIFY=&SYSUID         
 )CM                                                                     
 //*                                                                     
 //* SKEL: INEFE00.WORKBOOK.REXX(REXX33S)                                
 //*                                                                     
 //*====================================================*                
 //* TESTE DA CRIACAO DE UM STRING ATRAVES DE SKEL      *                
 //*====================================================*                
 )CM                                                                     
 )CM STEP DE TESTE                                                       
 )CM                                                                     
 //&CAMPOA  EXEC PGM=IEBGENER                                            
 //SYSPRINT DD SYSOUT=*                                                  
 //SYSUT2   DD SYSOUT=*                                                  
 //SYSIN    DD DUMMY                                                     
 //SYSUT1   DD *                                                         
 )SEL  CAMPOA ¬= 'AAAAAA'                                                
   TESTE DO SEL DIFERENTE ¬=                                             
   &CAMPOA                                                               
 )ENDSEL                                                                 
 )SEL  CAMPOA = 'AAAAAA'                                                 
 6   TESTE DO SEL IGUAL =                                                  
7   &CAMPOA                                                               
8 )ENDSEL                                                                 
9 )CM                                                                     
0 )IF &CAMPOB = 'BBBBBB' THEN )DO                                         
1   TESTE DO IF =  THEN &CAMPOB                                           
2 )ENDDO                                                                  
3 )ELSE )DO                                                               
4   TESTE DO IF ¬= ELSE &CAMPOA                                           
5 )ENDDO                                                                  
6 )CM                                                                     
7 )CM                                                                     
8 )CM                                                                     
9 )DO 3                                                                   
0 )TB 20 30 40                                                            
1 !&CAMPOA!&CAMPOB!&CAMPOC                                                
2 )ENDDO                                                                  
3 )BLANK 2                                                                
4 001 REGISTRO 01 DE TESTE DO ARQUIVO VSAM                                
5 002 REGISTRO 02 DE TESTE DO ARQUIVO VSAM                                
6 003 REGISTRO 03 DE TESTE DO ARQUIVO VSAM                                
7 004 REGISTRO 04 DE TESTE DO ARQUIVO VSAM                                