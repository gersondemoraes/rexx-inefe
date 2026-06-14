 )ATTR DEFAULT(%$_)                                                      
  @  AREA(DYNAMIC) SCROLL(ON) EXTEND(ON)                                 
  01 TYPE(DATAOUT) COLOR(RED)                                            
  02 TYPE(DATAOUT) COLOR(BLUE)                                           
  03 TYPE(DATAOUT) COLOR(GREEN)                                          
  04 TYPE(DATAOUT) COLOR(WHITE)                                          
  05 TYPE(DATAIN)  COLOR(YELLOW)                                         
  06 TYPE(DATAIN)  COLOR(RED) INTENS(NON)                                
  }  TYPE(TEXT)    COLOR(RED)                                            
  %  TYPE(OUTPUT)  COLOR(BLUE)                                           
  {  TYPE(INPUT)   COLOR(BLUE)                                           
 )BODY EXPAND(||)                                                        
                              %TITULO1                                   
 }COMMAND ===>{ZCMD                                            }SCROLL ==
 %XMENSAG                                                                
 @DYNDATA                                                                
 )INIT                                                                   
  .HELP = "REXX44H"                                                      
 )PROC                                                                   
  &RESP = .PFKEY                                                         
 )END                                                                    
   &   TYPE(typeval) INTENS(intensval) CAPS(capsval) JUST(justval)       
       PAD/PADC(padval) SKIP(skipval) ATTN(attnval) COLOR(colval)        
       HILITE(hilval) FORMAT(formval) NUMERIC(numval) OUTLINE(outval)    
       REP(repval) PAS(pasval) CKBOX(ckboxval) RADIO(radioval)           
       LISTBOX(lb-val) DDLIST(dd-val) COMBO(cl-val) CSRGRP(cgrp-val)     
       WIDTH(wid-val) DEPTH(dep-val) UNAVAIL(unav-val) CUADYN(cdynval)   