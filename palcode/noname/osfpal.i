# 1 "osfpal.S"
 



 


























































































































































# 1 "dc21064.h" 1
 




 





















































































 
 
 










 
























 

















































 































 











































 




















 















 


























 



























 














































 
 
 

 




 





 





 























 



























 









 





































 





































 










 







 












 






 





 

















 


























               
 







 











 










 
 
 


































 
 
 


































 
 
 


































 
 
 

 

































 
















 









 





































# 160 "osfpal.S" 2

# 1 "osf.h" 1
 




 

























































































 



















 








 















































 









 









 









 













 





























 




















# 281 "osf.h"

 












 

















 






 








 






















 









					 
					 
					 



 









































 






























 























































# 161 "osfpal.S" 2

# 1 "macros.h" 1
 




 



























































































 





 





 





 





 





 






 



# 162 "osfpal.S" 2

# 1 "impure.h" 1
 




 































































































 





 







 




































 



















 
































































 










# 283 "impure.h"

 











# 340 "impure.h"

 








# 414 "impure.h"

 










# 444 "impure.h"

 








# 486 "impure.h"

# 163 "osfpal.S" 2










	.global pal_reset


 
 
 

 










 
 
 

	.set noat

        .global pal_mchk_logout
	.global pal_mchk_kernel_mode_trap
	.global pal_interrupt_post
	.global	pal_lockCell
	.global pal_impure

	.global sys_mchk
	.global sys_mchk_logout
	.global sys_crd_logout
	.global sys_scrub_mem
	.global sys_interrupt
	.global	sys_cflush
	.global sys_cserve
	.global sys_enter_console
	.global sys_reset
	.global sys_reset_swppal


 
 
 
 










































	.text	0
	. = 0x0000

pal_base:


 




























































 
	. =  0x0000   

	.global pal_reset
pal_reset:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0 			 
	br	$1 , pal_reset_cont	 

pvc$osf46$1003:				 
pal_lockCell:
	.long	0			 
	.long	(2 <<8) | (8 <<0)
	.long	(0 <<0)
	.long	0	
	.long	pal_impure               
        .long   0

 





























 
	. =  0x0020   

pal_mchk:
	hw_mtpr 	$31 , (1<< 6 )  + 0xF 		 
	br	$31 , pal_mchk_cont	 

 





























 
	. =  0x0060   

pal_arith:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0                   
	hw_mfpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$2 , (1<< 7 )  + 0x9 			 
	blbs	$1 , pal_mchk_pal 	 
	subq	$1 , 2, $1 		 
	hw_mtpr 	$4 , (1<< 7 )  + 0x3 			 
	bic	$1 , 2, $1 		 
	hw_mfpr 	$4 , (1<< 6 )  + 0x5 			 

	sll	     $2  , 63- 3 ,  $2  ;	bge	     $2  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $2  , 63- 3 ,  $2  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $2  , 0x0000 ($30 );	hw_stq/a     $1  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 	 

 	hw_mfpr 	$1 , (1<< 5 )  + 0xA 		 
	bis	$31 , 63, $2 		 
	hw_mtpr 	$31 , (1<< 5 )  + 0xA 		 

	bis	$31 , $31 , $17 		 
	srl	$1 , 2 , $16 	 

	bis	$31 , $31 , $1 		 
	br	$31 , pal_arith_cont	 

 































 
	. =  0x00E0   

pal_interrupt:
	hw_mtpr 	$4 , (1<< 7 )  + 0x3                   
	hw_mfpr 	$4 , (1<< 5 )  + 0xC 		 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$2 , (1<< 5 )  + 0x10 		 
	hw_mtpr 	$1 , (1<< 7 )  + 0x0                   
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 

	and	$2 , $4 , $4 		 
	hw_mfpr 	$2 , (1<< 6 )  + 0x5 			 
	beq	$4 , 1f                   
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	bic	$2 , 3, $2 		 

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $2  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 
 



 


        and     $4 , ((1<< 5 )  | (1<< 6 ) ), $2 
        bne     $2 , pal_err_handler
 


        lda     $2 , ((1<< 9 )  | (1<< 8 ) )($31 )
        and     $4 , $2 , $2 
        bne     $2 , pal_pc_handler
 


	br	$31 , sys_interrupt
 


        .align  3 , 0  

1:	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 			
	hw_rei				 

 

































	. =  0x01E0   

pal_dtb_fault:
	hw_mtpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mtpr 	$5 , (1<< 7 )  + 0x4 			 
	hw_mtpr 	$6 , (1<< 7 )  + 0x5 			 
	hw_mtpr 	$7 , (1<< 7 )  + 0x6 			 
	hw_mfpr 	$4 , (1<< 6 )  + 0x5 			 
	hw_mfpr 	$5 , (1<< 6 )  + 0x4 		 
	hw_mfpr 	$7 , (1<< 5 )  + 0x4 		 
	srl	$5 , 9 , $6 	 
	blbs	$7 , 2f			 
	cmpeq	$6 , 0x18, $6 		 
	bne	$6 , 1f			 
	hw_mfpr 	$6 , (1<< 7 )  + 0x9 			 

	sll	     $6  , 63- 3 ,  $6  ;	bge	     $6  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $6  , 63- 3 ,  $6  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $6  , 0x0000 ($30 );	hw_stq/a     $7  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	bis	$31 , $4 , $16 		 
	and	$5 , 0x000E , $6 	 
	srl	$6 , 1, $6 		 
	and	$5 , (1<< 1 ) , $4 	 
	cmovne	$4 , 0x1 , $6 	 
	bis	$31 , $6 , $17 		 
	and	$5 , (1<< 0 ) , $18 	 
	hw_mfpr 	$7 , (1<< 7 )  + 0xD  		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_mtpr 	$7 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mfpr 	$7 , (1<< 7 )  + 0x6 			 
	hw_rei				 
 






	.align  3 , 0  

1:	addq	$7 , 4, $7 		 
	hw_mfpr 	$6 , (1<< 6 )  + 0x5 			 
	hw_mtpr 	$7 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_mfpr 	$7 , (1<< 7 )  + 0x6 
	hw_rei				 
 















	.align  3 , 0  

2:	xor	$6 , 0x1b, $6 		 
	bne	$6 , pal_mchk_ksp_not_valid  
	br	$31 , pal_mchk_pal	 

 





































	. =  0x03E0   

pal_itb_miss:
	hw_mtpr 	$4 , (1<< 7 )  + 0x3 			 
 	hw_mfpr 	$4 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$5 , (1<< 7 )  + 0x4 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x1D  		 
	hw_mtpr 	$6 , (1<< 7 )  + 0x5 			 
	sll	$4 , 64- 43 , $6 	 
	srl	$6 , 64- 43 + 13 -3, $6 	 
        blbs    $5 , 1f                   
	or	$6 , $5 , $6 		 
	bis	$31 , $31 , $5 		 
	hw_mtpr 	$7 , (1<< 7 )  + 0x6 			 
	hw_mfpr 	$7 , (1<< 5 )  + 0x4 		 
	hw_ldq/a 	$6 , 0($6 )		 
	blbc	$6 , pal_pte_invalid	 
	and	$6 , (1<< 3 ) , $5 	 
	bne	$5 , pal_itb_foe		 
	hw_mtpr 	$4 , (1<< 5 )  + 0x0 		 
	hw_mtpr 	$6 , (1<< 6 )  + 0x0 		 
	hw_mtpr 	$7 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$6 , (1<< 5 )  + 0x1 		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_mfpr 	$7 , (1<< 7 )  + 0x6 
	hw_rei				 
 


        .align  3 , 0          

1:	sll	$4 , 32 - 13 , $5   
	lda	$6 , 0x3371($31 )	 
	or	$6 , $5 , $6 		 
	hw_mtpr 	$4 , (1<< 5 )  + 0x0 		 
	hw_mtpr 	$6 , (1<< 6 )  + 0x0 		 
	hw_mtpr 	$4 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$6 , (1<< 5 )  + 0x1 		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_rei				 

 































	. =  0x07E0   

pal_itb_acv:
	hw_mtpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$4 , (1<< 7 )  + 0x9 			 
	hw_mtpr 	$5 , (1<< 7 )  + 0x4 			 
	hw_mfpr 	$5 , (1<< 5 )  + 0x4 		 
	bic	$5 , 3, $5 		 

	sll	     $4  , 63- 3 ,  $4  ;	bge	     $4  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $4  , 63- 3 ,  $4  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $4  , 0x0000 ($30 );	hw_stq/a      $5  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	bis	$31 , $5 , $16 		 
	lda	$17 , 0x1 ($31 )	 
	subq	$31 , 1, $18 		 
	hw_mfpr 	$5 , (1<< 7 )  + 0xD  		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mtpr 	$5 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 			 
	hw_rei				 

 

































 
	. =  0x08E0   

pal_ndtb_miss:
	hw_mtpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$4 , (1<< 6 )  + 0x5 			 
	hw_mtpr 	$5 , (1<< 7 )  + 0x4 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x1D  		 
	hw_mtpr 	$6 , (1<< 7 )  + 0x5 			 
	sll	$4 , 64- 43 , $6 	 
	srl	$6 , 64- 43 + 13 -3, $6   
        blbs    $5 , 1f        		 
	hw_mtpr 	$7 , (1<< 7 )  + 0x6 			 
	or	$6 , $5 , $6 		 
	hw_mfpr 	$5 , (1<< 6 )  + 0x4 		 
	hw_mfpr 	$7 , (1<< 5 )  + 0x4 		 
	hw_ldq/a 	$6 , 0($6 )		 
	blbc	$6 , pal_pte_invalid	 
	hw_mtpr 	$7 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$4 , (1<< 5 )  + 0x0 		 
	hw_mtpr 	$6 , (1<< 6 )  + 0x0 		 
	hw_mtpr 	$6 , (1<< 6 )  + 0x2 		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_mfpr 	$7 , (1<< 7 )  + 0x6 
	hw_rei				 
 


        .align  3 , 0  

1:	sll	$4 , 32 - 13 , $5   
	lda	$6 , 0x3371($31 )	 
	or	$6 , $5 , $6 		 
	hw_mtpr 	$4 , (1<< 5 )  + 0x0 		 
	hw_mtpr 	$6 , (1<< 6 )  + 0x0 		 
	hw_mtpr 	$6 , (1<< 6 )  + 0x2 		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_rei				 

 



















































	. =  0x09E0   

pal_pdtb_miss:
	hw_mtpr 	$8 , (1<< 7 )  + 0x17 		 
	hw_mfpr 	$8 , (1<< 6 )  + 0x5 			 
	hw_mtpr 	$22 , (1<< 7 )  + 0x8 			 
	hw_mfpr 	$22 , (1<< 7 )  + 0x1C  		 
	hw_mtpr 	$25 , (1<< 7 )  + 0x15 		 
	blbs	$22 , 3f			 
 















	sll	$8 , 64-(3* 10 + 13 ), $25   
	srl	$25 , 61- 10 , $25 	 
	addq	$25 , $22 , $22 		 
	hw_ldq/p 	$22 , 0($22 )		 
	blbc	$22 , 1f			 
 










	sll	$8 , 64-(2* 10 + 13 ), $25   
	srl	$25 , 61- 10 , $25 	 
	srl	$22 , 32 , $22 	 
	sll	$22 , 13 , $22 	 
	addq	$25 , $22 , $22 		 
	hw_ldq/p 	$22 , 0($22 )		 
	blbc	$22 , 2f			 
 









	sll	$8 , 64-(1* 10 + 13 ), $25   
	srl	$25 , 61- 10 , $25 	 
	srl	$22 , 32 , $22 	 
	sll	$22 , 13 , $22 	 
	addq	$25 , $22 , $22 		 
	hw_ldq/p 	$22 , 0($22 )		 
	blbc	$22 , 2f			 
 







	hw_mtpr 	$8 , (1<< 5 )  + 0x0 		 
	hw_mtpr 	$22 , (1<< 6 )  + 0x0 		 
	hw_mtpr 	$22 , (1<< 6 )  + 0x2 		 
	hw_mfpr 	$8 , (1<< 7 )  + 0x17 		 
	hw_mfpr 	$22 , (1<< 7 )  + 0x8 
	hw_mfpr 	$25 , (1<< 7 )  + 0x15 
	hw_rei				 
 







	.align  3 , 0  		 

1:	hw_mfpr 	$25 , (1<< 6 )  + 0x4 		 
	srl	$25 , 9 , $25 	 
	xor	$25 , 0x1b, $25 		 
	bne	$25 , pal_mchk_ksp_not_valid  
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 			 
	br	$31 , pal_mchk_pal	 
 












	.align  3 , 0  		 

2:	hw_mfpr 	$25 , (1<< 6 )  + 0x4 		 
	hw_mfpr 	$8 , (1<< 5 )  + 0x4 		 
	srl	$25 , 9 , $25 	 
	xor	$25 , 0x1b, $25 		 
	bne	$25 , pal_mchk_ksp_not_valid  
	addq	$8 , 4, $8 		 
	hw_mtpr 	$8 , (1<< 5 )  + 0x4 		 
	lda	$6 , 0x3300 ($31 )	 
	srl	$22 , 8 , $22 	 
	cmovlbc	$22 , $31 , $6 		 
	hw_mfpr 	$8 , (1<< 7 )  + 0x17 		 
	hw_mfpr 	$22 , (1<< 7 )  + 0x8 
	hw_mfpr 	$25 , (1<< 7 )  + 0x15 
	hw_rei				 
 


        .align  3 , 0  

3:	sll	$8 , 32 - 13 , $25   
	lda	$22 , 0x3371($31 )	 
	or	$22 , $25 , $22 		 
	hw_mtpr 	$8 , (1<< 5 )  + 0x0 		 
	hw_mtpr 	$22 , (1<< 6 )  + 0x0 		 
	hw_mtpr 	$22 , (1<< 6 )  + 0x2 		 
	hw_mfpr 	$8 , (1<< 7 )  + 0x17 		 
	hw_mfpr 	$22 , (1<< 7 )  + 0x4 
	hw_mfpr 	$25 , (1<< 7 )  + 0x15 
	hw_rei				 

 































	. =  0x11E0   

pal_unalign:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0                   
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$5 , (1<< 7 )  + 0x4                   
	hw_mfpr 	$5 , (1<< 6 )  + 0x4 		 
	hw_mtpr 	$4 , (1<< 7 )  + 0x3                   
	hw_mfpr 	$4 , (1<< 6 )  + 0x5 			 
	blbs	$2 , pal_mchk_pal	 
	addq	$2 , 4, $2 		 
	bic	$2 , 3, $2 		 

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $2  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	bis	$4 , $31 , $16 		 
	srl	$5 , 9 , $17 	 
	srl	$5 , 4 , $18  	 
	hw_mfpr 	$1 , (1<< 7 )  + 0XE  		 
	and	$18 , 0x1f, $18 		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 	                 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0                   
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 
	hw_rei				 

 
































	. =  0x13E0   

pal_opcdec:
	hw_mtpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 
	blbs	$2 , pal_mchk_pal	 
	addq	$2 , 4, $2 		 
	bic	$2 , 3, $2 		 

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $2  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	hw_mfpr 	$1 , (1<< 7 )  + 0x10  		 
	bis	$31 , 4, $16 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_rei				 

 
































	. =  0x17E0   

pal_fen:
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_mfpr 	$1 , (1<< 7 )  + 0x2 			 
	blbs	$2 , pal_mchk_pal	 
	hw_mtpr 	$4 , (1<< 7 )  + 0x3 			 
	bic	$2 , 3, $2 		 
	srl	$1 , 42 , $4 	 
	addq	$2 , 4, $1 		 
	cmovlbs	$4 , $1 , $2 		 
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $2  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	hw_mfpr 	$1 , (1<< 7 )  + 0x10  		 
	and	$4 , 1, $16 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	addq	$16 , 3, $16 		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_rei				 

 
 
 
 




























	.text	1
	. = 0x2000

 























	. = (0x2000 +( 0x0000  <<6)) 

pal_halt:
	hw_mtpr     $31 , 0 
	br	$31 , pal_halt_cont

 

























	. = (0x2000 +( 0x0001  <<6)) 

pal_cflush:
	hw_mtpr     $31 , 0 
	br	$31 , sys_cflush	 

 























	. = (0x2000 +( 0x0002  <<6)) 

pal_draina:
	hw_mtpr     $31 , 0 				 
        hw_rei				 

	. = (0x2000 +( 0x0003 <<6)) 

pal_opcdec03:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0004 <<6)) 

pal_opcdec04:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0005 <<6)) 

pal_opcdec05:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0006 <<6)) 

pal_opcdec06:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0007 <<6)) 

pal_opcdec07:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0008 <<6)) 

pal_opcdec08:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 
























	. = (0x2000 +( 0x0009  <<6)) 

pal_cserve:
	hw_mtpr     $31 , 0 
	br	$31 , sys_cserve	 

 

































































	. = (0x2000 +( 0x000A  <<6)) 

pal_swppal:
	cmpule	$16 , 255, $0 		 
	cmoveq	$16 , $16 , $0 		 
	blbc	$0 , pal_swppal_cont	 
	cmpeq	$16 , 2, $0 		 
	addq	$0 , 1, $0 		 
	hw_rei				 

        . = (0x2000 +( 0x000B <<6)) 

pal_opcdec0B:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

        . = (0x2000 +( 0x000C <<6)) 

pal_opcdec0C:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 




























	. = (0x2000 +( 0x000D  <<6)) 

pal_wripir:
	hw_mtpr     $31 , 0 				 
	hw_rei				 

	. = (0x2000 +( 0x000E <<6)) 

pal_opcdec0E:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x000F <<6)) 

pal_opcdec0F:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 
























	. = (0x2000 +( 0x0010  <<6)) 

pal_rdmces:
	hw_mfpr 	$0  , (1<< 7 )  + 0x19  			 
	srl	$0 , 0 , $0 		 
	and	$0 , 0x1F, $0 			 
	hw_rei					 

 



























	. = (0x2000 +( 0x0011  <<6)) 

pal_wrmces:
	hw_mfpr 	$23 , (1<< 7 )  + 0x19  		 
	and	$16 , 7, $22 		 
	bis	$22 , 3<<3, $22 		 
	sll	$22 , 0 , $22 	 
	bic	$23 , $22 , $23 		 
	and	$16 , 3<<3, $22 		 
	sll	$22 , 0 , $22 	 
	bis	$23 , $22 , $23 		 
	hw_mtpr 	$23 , (1<< 7 )  + 0x19  		 

 


	hw_mfpr 	$22 , (1<< 5 )  + 0x10 
	sll 	$23 , (4 - 3 ), $23   
	bic	$22 , $23 , $23 

	lda    $22  ,  0x12  ($31 ); sll    $22  , 28,  $22   

	and	$23 , (1<< 4 ) , $23 

	 

	br	$31 , pal_wrmces_cont

	. = (0x2000 +( 0x0012 <<6)) 

pal_opcdec12:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0013 <<6)) 

pal_opcdec13:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0014 <<6)) 

pal_opcdec14:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0015 <<6)) 

pal_opcdec15:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0016 <<6)) 

pal_opcdec16:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0017 <<6)) 

pal_opcdec17:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0018 <<6)) 

pal_opcdec18:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0019 <<6)) 

pal_opcdec19:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x001A <<6)) 

pal_opcdec1A:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x001B <<6)) 

pal_opcdec1B:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x001C <<6)) 

pal_opcdec1C:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x001D <<6)) 

pal_opcdec1D:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x001E <<6)) 

pal_opcdec1E:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x001F <<6)) 

pal_opcdec1F:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0020 <<6)) 

pal_opcdec20:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0021 <<6)) 

pal_opcdec21:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0022 <<6)) 

pal_opcdec22:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0023 <<6)) 

pal_opcdec23:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0024 <<6)) 

pal_opcdec24:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0025 <<6)) 

pal_opcdec25:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0026 <<6)) 

pal_opcdec26:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0027 <<6)) 

pal_opcdec27:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0028 <<6)) 

pal_opcdec28:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x0029 <<6)) 

pal_opcdec29:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x002A <<6)) 

pal_opcdec2A:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 


























	. = (0x2000 +( 0x002B  <<6)) 

pal_wrfen:
	hw_mfpr 	$22 , (1<< 7 )  + 0x1F  		 
	and	$16 , 1, $16 		 
	hw_mfpr 	$24 , (1<< 7 )  + 0x2 		 
	sll	$16 , 42 , $23 	 
	or	$31 , 1, $25 		 
	hw_stl/p 	$16 , 0x0028 ($22 )	 
	sll	$25 , 42 , $25 	 
	bic	$24 , $25 , $24 		 
	bis	$24 , $23 , $24 		 
	hw_mtpr 	$24 , (1<< 7 )  + (1<< 5 )  + 0x2 		 
	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	br	$31 , pal_wrfen_cont

	. = (0x2000 +( 0x002C <<6)) 

pal_opcdec2C:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 

























	. = (0x2000 +( 0x002D  <<6)) 

pal_wrvptptr:
	hw_mtpr 	$16 , (1<< 7 )  + 0x1D  
	hw_rei

	. = (0x2000 +( 0x002E <<6)) 

pal_opcdec2E:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x2000 +( 0x002F <<6)) 

pal_opcdec2F:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 




























	. = (0x2000 +( 0x0030  <<6)) 

pal_swpctx:
	hw_mfpr 	$0 , (1<< 7 )  + 0x1F  		 
	hw_mfpr 	$22 , (1<< 7 )  + 0x12  		 
	rpcc	$1 			 
	hw_stq/p 	$30 , 0x0000 ($0 )	 
	hw_stq/p 	$22 , 0x0008 ($0 )	 
	srl	$1 , 32, $23 		 
	addq	$1 , $23 , $23 		 
	hw_stl/p 	$23 , 0x0018 ($0 )	 
	hw_mtpr 	$16 , (1<< 7 )  + 0x1F  		 
	hw_ldq/p 	$30 , 0x0000 ($16 )	 
	hw_ldq/p 	$22 , 0x0008 ($16 )	 
	hw_ldq/p 	$23 , 0x0010 ($16 )	 
	hw_ldl/p 	$24 , 0x0018 ($16 )	 
	hw_ldq/p 	$25 , 0x0028 ($16 )	 
	hw_mtpr 	$22 , (1<< 7 )  + 0x12  		 
	br	$31 , pal_swpctx_cont

 


























	. = (0x2000 +( 0x0031  <<6)) 

pal_wrval:
	hw_mtpr 	$16 , (1<< 7 )  + 0x18  		 
	hw_rei				 

 

























	. = (0x2000 +( 0x0032  <<6)) 

pal_rdval:
	hw_mfpr 	$0 , (1<< 7 )  + 0x18  		 
	hw_rei				 

 



























	. = (0x2000 +( 0x0033  <<6)) 

pal_tbi:
	addq	$16 , 2, $16 		 
	br	$23 , 1f			 
1:	cmpult	$16 , 6, $22 		 
	blbc	$22 , 2f			 
	sll	$16 , 4, $16 		 
	lda	$23 , pal_tbi_table-1b($23 )  
	addq	$23 , $16 , $23 		 
pvc$osf0$3000:
	jmp	$31 , ($23 )		 

2:	hw_rei


 



























	. = (0x2000 +( 0x0034  <<6)) 

pal_wrent:




	cmpult	$17 , 6, $22 		 


	br	$23 , 1f			 
1:	bic	$16 , 3, $16 		 
	blbc	$22 , 2f			 
	lda	$23 , pal_wrent_table-1b($23 )  
	s8addq	$17 , $23 , $23 		 

pvc$osf20$3100:
	jmp	$31 , ($23 )		 

2:	hw_rei


 























	. = (0x2000 +( 0x0035  <<6)) 

pal_swpipl:
	hw_mfpr 	$0 , (1<< 7 )  + 0x16  		 
	and	$16 , 7, $16 		 
	extbl	$0 , $16 , $0 		 
	insbl	$0 , 1, $0 		 

	cmple   $16 , 6, $22 		 
	s4addq	$22 , 0, $22 		 
	bis	$0 , $22 , $0 		 

	hw_mtpr 	$0 , (1<< 5 )  + 0x10 		 
	br	$31 , pal_swpipl_cont

 























	. = (0x2000 +( 0x0036  <<6)) 

pal_rdps:
	hw_mfpr 	$0 , (1<< 7 )  + 0x9 			 
	hw_rei				 

 

























	. = (0x2000 +( 0x0037  <<6)) 

pal_wrkgp:
	hw_mtpr 	$16 , (1<< 7 )  + 0x14  		 
	hw_rei				 

 
























	. = (0x2000 +( 0x0038  <<6)) 

pal_wrusp:
	hw_mtpr 	$16 , (1<< 7 )  + 0x12  		 
	hw_rei				 

 



































	. = (0x2000 +( 0x0039  <<6)) 

pal_wrperfmon:
	hw_mtpr     $31 , 0 
	beq	$16 , pal_perf1_handler	 
	cmpeq	$16 , 1, $0 		 
	bne	$0 , pal_perf2_handler	 
	cmpeq	$16 , 3, $0 		 
	bne	$0 , pal_perf3_handler	 
	cmpeq	$16 , 2, $0 		 
	beq	$0 , 1f			 
	br	$31 , pal_wrperfmon_cont
1:	hw_rei


 
























	. = (0x2000 +( 0x003A  <<6)) 

pal_rdusp:
	hw_mfpr 	$0 , (1<< 7 )  + 0x12  		 
	hw_rei				 

	. = (0x2000 +( 0x003B <<6)) 

pal_opcdec3B:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 























	. = (0x2000 +( 0x003C  <<6)) 

pal_whami:
	hw_mfpr 	$0 , (1<< 7 )  + 0x1B  		 
	hw_mtpr     $31 , 0 
	hw_rei

 

























	. = (0x2000 +( 0x003D  <<6)) 

pal_retsys:
	hw_mfpr     $22 , (1<< 7 )  + 0x16  		 
	lda	$25 , 48 ($30 )	 
	ldq     $23 , 0x0008 ($30 )	 
	ldq	$29 , 0x0010 ($30 )	 
	hw_mtpr 	$25 , (1<< 7 )  + 0x13  		 
	insbl	$22 , 1, $22 		 
        stl_c   $25 , -4($30 )              
	bis	$31 , 8, $24 		 
	hw_mtpr 	$24 , (1<< 7 )  + (1<< 5 )  + 0x9               
	bis	$22 , (1<< 2 ) , $22 	 
	hw_mtpr 	$22 , (1<< 5 )  + 0x10 		 
	br	$31 , pal_retsys_cont

	. = (0x2000 +( 0x003E <<6)) 

pal_opcdec3E:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 


























	. = (0x2000 +( 0x003F  <<6)) 

pal_rti:
	stl_c	$18 , -4($30 )		 
	lda	$29 , 48 ($30 )	 
	ldq	$30 , -6*8($29 )		 
	rc	$17 			 
	hw_mfpr 	$16 , (1<< 7 )  + 0x16  		 
	hw_mtpr 	$29 , (1<< 7 )  + 0x13  		 

	and	$30 , (1<< 3 ) , $17 		 
	ldq	$18 , -1*8($29 )		 
	beq	$17 , pal_rtiToKern	 
 


	insbl	$16 , 1, $16 		 

	br	$31 , pal_rti_cont

 
 
 
 












	.text	2
	. = 0x3000

 





























 
	. = (0x3000 +(( 0x80  &0x3F)<<6)) 

pal_bpt:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0                   
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	bic	$2 , 3, $2 		 
	br	$31 , pal_bpt_cont

 






























	. = (0x3000 +(( 0x81  &0x3F)<<6)) 

pal_bugchk:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0                   
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	bic	$2 , 3, $2 		 
	br	$31 , pal_bugchk_cont

	. = (0x3000 +(( 0x0082 &0x3F)<<6)) 

pal_opcdec82:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 





























	. = (0x3000 +(( 0x83  &0x3F)<<6)) 

pal_callsys:
	hw_mfpr 	$22 , (1<< 7 )  + 0x9 			 
	and	$22 , (1<< 3 ) , $24 	 
	beq	$24 , pal_mchk_callsys	 
	hw_mfpr 	$23 , (1<< 5 )  + 0x4 		 
	bic	$23 , 3, $23 		 
	br	$31 , pal_callsys_cont

	. = (0x3000 +(( 0x0084 &0x3F)<<6)) 

pal_opcdec84:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0085 &0x3F)<<6)) 

pal_opcdec85:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 






















	. = (0x3000 +(( 0x86  &0x3F)<<6)) 

pal_imb:
	hw_mtpr 	$31 , (1<< 6 )  + 0x15 		 
        mb				 
	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	mb
        hw_rei				 

	. = (0x3000 +(( 0x0087 &0x3F)<<6)) 

pal_opcdec87:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0088 &0x3F)<<6)) 

pal_opcdec88:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0089 &0x3F)<<6)) 

pal_opcdec89:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x008A &0x3F)<<6)) 

pal_opcdec8A:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x008B &0x3F)<<6)) 

pal_opcdec8B:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x008C &0x3F)<<6)) 

pal_opcdec8C:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x008D &0x3F)<<6)) 

pal_opcdec8D:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x008E &0x3F)<<6)) 

pal_opcdec8E:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x008F &0x3F)<<6)) 

pal_opcdec8F:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0090 &0x3F)<<6)) 

pal_opcdec90:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0091 &0x3F)<<6)) 

pal_opcdec91:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0092 &0x3F)<<6)) 

pal_opcdec92:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0093 &0x3F)<<6)) 

pal_opcdec93:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0094 &0x3F)<<6)) 

pal_opcdec94:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0095 &0x3F)<<6)) 

pal_opcdec95:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0096 &0x3F)<<6)) 

pal_opcdec96:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0097 &0x3F)<<6)) 

pal_opcdec97:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0098 &0x3F)<<6)) 

pal_opcdec98:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x0099 &0x3F)<<6)) 

pal_opcdec99:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x009A &0x3F)<<6)) 

pal_opcdec9A:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x009B &0x3F)<<6)) 

pal_opcdec9B:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x009C &0x3F)<<6)) 

pal_opcdec9C:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x009D &0x3F)<<6)) 

pal_opcdec9D:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 

























	. = (0x3000 +(( 0x9E  &0x3F)<<6)) 

pal_rdunique:
	hw_mfpr 	$0 , (1<< 7 )  + 0x1F  		 
	hw_ldq/p 	$0 , 0x0020 ($0 )	 
	hw_rei				 

 






















	. = (0x3000 +(( 0x9F  &0x3F)<<6)) 

pal_wrunique:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_mfpr 	$1 , (1<< 7 )  + 0x1F  		 
	hw_stq/p 	$16 , 0x0020 ($1 )	 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_rei				 

	. = (0x3000 +(( 0x00A0 &0x3F)<<6)) 

pal_opcdecA0:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A1 &0x3F)<<6)) 

pal_opcdecA1:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A2 &0x3F)<<6)) 

pal_opcdecA2:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A3 &0x3F)<<6)) 

pal_opcdecA3:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A4 &0x3F)<<6)) 

pal_opcdecA4:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A5 &0x3F)<<6)) 

pal_opcdecA5:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A6 &0x3F)<<6)) 

pal_opcdecA6:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A7 &0x3F)<<6)) 

pal_opcdecA7:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A8 &0x3F)<<6)) 

pal_opcdecA8:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00A9 &0x3F)<<6)) 

pal_opcdecA9:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

 




























 
	. = (0x3000 +(( 0xAA  &0x3F)<<6)) 

pal_gentrap:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0                   
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	bic	$2 , 3, $2 		 
	br	$31 , pal_gentrap_cont

	. = (0x3000 +(( 0x00AB &0x3F)<<6)) 

pal_opcdecAB:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00AC &0x3F)<<6)) 

pal_opcdecAC:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

# 2978 "osfpal.S"

	. = (0x3000 +(( 0x00AD &0x3F)<<6)) 

pal_opcdecAD:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd



	. = (0x3000 +(( 0x00AE &0x3F)<<6)) 

pal_opcdecAE:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00AF &0x3F)<<6)) 

pal_opcdecAF:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B0 &0x3F)<<6)) 

pal_opcdecB0:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B1 &0x3F)<<6)) 

pal_opcdecB1:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B2 &0x3F)<<6)) 

pal_opcdecB2:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B3 &0x3F)<<6)) 

pal_opcdecB3:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B4 &0x3F)<<6)) 

pal_opcdecB4:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B5 &0x3F)<<6)) 

pal_opcdecB5:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B6 &0x3F)<<6)) 

pal_opcdecB6:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B7 &0x3F)<<6)) 

pal_opcdecB7:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B8 &0x3F)<<6)) 

pal_opcdecB8:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00B9 &0x3F)<<6)) 

pal_opcdecB9:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00BA &0x3F)<<6)) 

pal_opcdecBA:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00BB &0x3F)<<6)) 

pal_opcdecBB:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00BC &0x3F)<<6)) 

pal_opcdecBC:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00BD &0x3F)<<6)) 

pal_opcdecBD:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

	. = (0x3000 +(( 0x00BE &0x3F)<<6)) 

pal_opcdecBE:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd

# 3129 "osfpal.S"

	. = (0x3000 +(( 0x00BF &0x3F)<<6)) 

pal_opcdecBF:
	hw_mtpr     $31 , 0 
	br	$31 , pal_CallPalRsvd




 
 
 

	.text	3
	. = 0x4000

pal_reset_cont:

        hw_mtpr     $2 , (1<< 7 )  + 0x1                   
	hw_ldl/p 	$2 , 0x10($1 )		 
	bic	$1 , 0x1F, $1 		 
	addq	$2 , $1 , $2 		 
	hw_mtpr 	$2 , (1<< 7 )  + 0x11  		 
        lda	$2 , 0x100 ($2 )	 
        hw_stq/p    $0 ,  (0x0  + 0x00)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x0 ; hw_stq/p    $0 ,  (0x0  + 0x08)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1 ; hw_stq/p    $0 ,  (0x0  + 0x10)($2 ); hw_stq/p    $3 ,  (0x0  + 0x18)($2 ); hw_stq/p    $4 ,  (0x0  + 0x20)($2 ); hw_stq/p    $5 ,  (0x0  + 0x28)($2 ); hw_stq/p    $6 ,  (0x0  + 0x30)($2 ); hw_stq/p    $7 ,  (0x0  + 0x38)($2 ); hw_stq/p    $8 ,  (0x0  + 0x40)($2 ); hw_stq/p    $9 ,  (0x0  + 0x48)($2 ); hw_stq/p    $10 , (0x0  + 0x50)($2 ); hw_stq/p    $11 , (0x0  + 0x58)($2 ); hw_stq/p    $12 , (0x0  + 0x60)($2 ); hw_stq/p    $13 , (0x0  + 0x68)($2 ); hw_stq/p    $14 , (0x0  + 0x70)($2 ); hw_stq/p    $15 , (0x0  + 0x78)($2 ); hw_stq/p    $16 , (0x0  + 0x80)($2 ); hw_stq/p    $17 , (0x0  + 0x88)($2 ); hw_stq/p    $18 , (0x0  + 0x90)($2 ); hw_stq/p    $19 , (0x0  + 0x98)($2 ); hw_stq/p    $20 , (0x0  + 0xA0)($2 ); hw_stq/p    $21 , (0x0  + 0xA8)($2 ); hw_stq/p    $22 , (0x0  + 0xB0)($2 ); hw_stq/p    $23 , (0x0  + 0xB8)($2 ); hw_stq/p    $24 , (0x0  + 0xC0)($2 ); hw_stq/p    $25 , (0x0  + 0xC8)($2 ); hw_stq/p    $26 , (0x0  + 0xD0)($2 ); hw_stq/p    $27 , (0x0  + 0xD8)($2 ); hw_stq/p    $28 , (0x0  + 0xE0)($2 ); hw_stq/p    $29 , (0x0  + 0xE8)($2 ); hw_stq/p    $30 , (0x0  + 0xF0)($2 ); hw_stq/p    $31 , (0x0  + 0xF8)($2 ) 			 
	hw_mfpr     $0 , (1<< 5 )  + 0x4 		 
	hw_stq/p    $0 , 0x300 ($2 )
	hw_mfpr     $0 , (1<< 5 )  + 0x9 
	hw_stq/p    $0 , 0x308 ($2 )
	hw_mfpr     $0 , (1<< 5 )  + 0xB 
	hw_stq/p    $0 , 0x310 ($2 )
	hw_mfpr     $0 , (1<< 5 )  + 0x10 
	hw_stq/p    $0 , 0x318 ($2 )
	hw_mfpr     $0 , (1<< 5 )  + 0xD 
	hw_stq/p    $0 , 0x320 ($2 )
	hw_mfpr     $0 , (1<< 5 )  + 0x2 
	hw_stq/p    $0 , 0x328 ($2 )

	hw_mfpr 	$2 , (1<< 5 )  + 0xB 		 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1E  		 
	hw_mtpr 	$31 , (1<< 6 )  + 0xF 		 
	mb				 
	mb				 
	hw_mtpr 	$1 , (1<< 5 )  + 0xB 		 
	mb
	mb

	hw_mfpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
 


	lda	$8 , 0x7 ($31 )	 
	hw_mtpr 	$8 , (1<< 7 )  + (1<< 5 )  + 0x9 		 
 


	hw_mtpr 	$31 , (1<< 5 )  + 0xE 		 
	hw_mtpr 	$31 , (1<< 5 )  + 0x12 
	hw_mtpr 	$31 , (1<< 5 )  + 0xD 		 
	hw_mtpr 	$31 , (1<< 5 )  + 0x11 
	hw_mtpr 	$31 , (1<< 5 )  + 0xC 		 
	hw_mtpr 	$31 , (1<< 5 )  + 0x10 
	hw_mtpr 	$31 , (1<< 5 )  + 0x13 		 
 


	bis	$31 , 1, $8 		 
	sll	$8 , 3 , $8 	 
	hw_mtpr 	$8 , (1<< 7 )  + 0x19  		 

 

















	lda    $8  ,  0x12  ($31 ); sll    $8  , 28,  $8   

	lda	$7 , (1<< 1 )  | (1<< 2 )  | (1<< 7 )  | (1<< 12 )  | (1<< 9 )  | (1<< 10 )  | (1<< 11 )  ($31 )
	hw_stq/p 	$7 , 0x68 ($8 )
	mb
 




	lda    $8  ,  0x18  ($31 ); sll    $8  , 28,  $8   

	lda	$7 , ((1<< 5 )  | (1<< 4 ) ) ($31 )
	hw_stq/p 	$7 , 0x40 ($8 )
	mb
	hw_stq/p 	$31 , 0xc0 ($8 )
	mb

 


	hw_mfpr 	$25 , (1<< 7 )  + 0x11  		 
	lda	$25 , 0x100 ($25 )	 
	br	$22 , 1f			 

	.align	3 , 0 
	.quad	((1<<(42 -32))  | (1<<(41 -32))  | (1<<(39 -32)) 	 | (1<<(38 -32))  | (1<<(37 -32))  | (1<<(36 -32))  | (1<<(35 -32)) ) 
	.quad	((1<< 10 )  | (1<< 5 )  | (1<< 3 ) ) 

1:	addq	$22 , 4, $22 
	bic	$22 , 7, $22 
	hw_ldq/p 	$8 , 0($22 )		 
	sll	$8 , 32, $8 		 
	hw_mtpr 	$8 , (1<< 7 )  + (1<< 5 )  + 0x2 		 
	hw_ldq/p 	$8 , 8($22 )		 
	hw_mtpr 	$8 , (1<< 6 )  + 0xE 		 
	hw_stq/p 	$8 , 0x330 ($25 )  
 


















	srl	$19 , 16, $8 		 

	ldiq  $7  ,  0xDECA  			 

	cmpeq	$8 , $7 , $8 		 
	beq	$8 , 2f			 
 


	hw_mtpr 	$1 , (1<< 6 )  + 0xE 		 
	hw_stq/p 	$1 , 0x330 ($25 )	 

	hw_stq/p 	$2 , 0x338 ($25 )	 
        hw_stq/p    $3 , 0x340 ($25 )      
        hw_stq/p    $4 , 0x348 ($25 )      
        hw_stq/p    $5 , 0x350 ($25 )      
 


	hw_stq/p 	$15 , 0x358 ($25 )	  
	hw_stq/p 	$16 , 0x360 ($25 )	  
	hw_stq/p 	$17 , 0x368 ($25 )	  
	hw_stq/p 	$18 , 0x370 ($25 )  
	hw_stq/p 	$19 , 0x378 ($25 )  
	hw_stq/p 	$20 , 0x380 ($25 )  
	hw_stq/p 	$21 , 0x388 ($25 )	  

	bis	$31 , $31 , $19 		  
	hw_mtpr 	$31 , (1<< 7 )  + 0x1B  		  
 


pvc$osf60$5100:
2:	bsr	$1 , 3f			 
	br	$31 , 7f		 
pvc$osf61$5101:
3:	bsr	$2 , 4f			 
pvc$osf67$5100.1:
	ret	$31 , ($1 )		 
pvc$osf62$5102:
4:	bsr	$3 , 5f			 
pvc$osf66$5101.1:
	ret	$31 , ($2 )		 
pvc$osf63$5103:
5:	bsr	$4 , 6f			 
pvc$osf65$5102.1:
	ret	$31 , ($3 )		 
6:	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
pvc$osf64$5103.1:
	ret	$31 , ($4 )		 
 


7:	hw_mfpr 	$1 , (1<< 6 )  + 0x5 			 
	hw_mfpr 	$2 , (1<< 6 )  + 0xB 		 

 


	hw_mtpr 	$31 , (1<< 5 )  + 0xA 
	or	$31 , 64, $1 		 
	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
8:	hw_mfpr 	$31 , (1<< 5 )  + 0xA 		 
	hw_mfpr 	$31 , (1<< 5 )  + 0xA 		 
	hw_mfpr 	$31 , (1<< 5 )  + 0xA 		 
	hw_mfpr 	$31 , (1<< 5 )  + 0xA 		 
	subq	$1 , 4, $1 		 
	bne	$1 , 8b			 
 








	hw_mfpr 	$1 , (1<< 7 )  + 0x1B  		 
	srl	$1 , 32 , $2 	 
	zapnot	$1 , 0xF, $1 		 
	hw_mtpr 	$1 , (1<< 7 )  + 0x1B  		 

	ldiq  $22  ,  0x53574150   		 

	cmpeq	$2 , $22 , $2 		 
	beq	$2 , 9f			 

 


	rpcc	$2 			 
	hw_mtpr 	$18 , (1<< 7 )  + 0x1F  		 
	hw_ldq/p 	$30 , 0x0000 ($18 )	 
	hw_ldq/p 	$22 , 0x0008 ($18 )	 
	hw_ldq/p 	$23 , 0x0010 ($18 )	 
	hw_ldq/p 	$24 , 0x0018 ($18 )	 
	hw_ldq/p 	$25 , 0x0028 ($18 )	 
	hw_mtpr 	$22 , (1<< 7 )  + 0x12  		 

 



	srl	$23 , 63, $1 		 
	bis	$19 , $1 , $19 		 

	sll	$23 , 13 , $23 	 
	bis	$23 , $1 , $23 		 
	hw_mtpr 	$23 , (1<< 7 )  + 0x1C  		 

	subl	$24 , $2 , $2 		 
	sll	$2 , 32, $2 		 
	hw_mtpr 	$2 , (1<< 6 )  + 0x10 			 
 





	hw_mtpr     $31 , 0 
	srl	$25 , 63-4, $1 		 
	hw_mfpr 	$3 , (1<< 7 )  + 0x2 			 
	lda	$4 , 0x7F9($31 )		 
	sll	$4 , 42 , $4 	 
	and	$25 , 1, $25 		 
	bic	$3 , $4 , $3 		 
	or	$1 , $25 , $25 		 
	bic	$25 , 0x16, $25 		 
	srl	$24 , 32-5, $24 		 
	bic	$24 , 0x1F, $24 		 
	or	$24 , $25 , $24 		 
	sll	$24 , 42 , $24 	 
	or	$3 , $24 , $3 		 
	hw_mtpr 	$3 , (1<< 7 )  + (1<< 5 )  + 0x2 		 

	hw_mtpr 	$31 , (1<< 6 )  + 0x15 		 
	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr 	$31 , (1<< 6 )  + (1<< 5 )  + 0x6 		 
	bic	$17 , 3, $17 		 
	hw_mtpr 	$17 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$19 , (1<< 7 )  + 0x1D  		 

pvc$osf70$5020:
	bsr	$0 , sys_reset_swppal	 

	bis	$31 , $31 , $0 		 
	hw_mtpr     $31 , 0 
	hw_rei				 
 










9:      hw_mtpr     $31 , (1<< 7 )  + 0x1C               
	hw_mtpr 	$31 , (1<< 7 )  + 0x13  		 
	hw_mtpr 	$31 , (1<< 7 )  + 0x18  		 
 





	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mfpr 	$1 , (1<< 7 )  + 0x11  		 
	lda	$1 , 0xA0 ($1 )	 
	hw_mtpr 	$1 , (1<< 7 )  + 0x1F  		 

        lda     $1 , 2($31 )              
        sll     $1 , 32, $1                
	hw_mtpr 	$1 , (1<< 7 )  + 0x1D  		 
 



	or	$0 , $31 , $0 
	or	$1 , $31 , $1 
	or	$2 , $31 , $2 
	or	$3 , $31 , $3 
	or	$4 , $31 , $4 
	or	$5 , $31 , $5 
	or	$6 , $31 , $6 
	or	$7 , $31 , $7 
	or	$8 , $31 , $8 
	or	$9 , $31 , $9 
	or	$10 , $31 , $10 
	or	$11 , $31 , $11 
	or	$12 , $31 , $12 
	or	$13 , $31 , $13 
	or	$14 , $31 , $14 
	or	$15 , $31 , $15 
	or	$16 , $31 , $16 
	or	$17 , $31 , $17 
	or	$18 , $31 , $18 
	or	$19 , $31 , $19 
	or	$20 , $31 , $20 
	or	$21 , $31 , $21 
	or	$22 , $31 , $22 
	or	$23 , $31 , $23 
	or	$24 , $31 , $24 
	or	$25 , $31 , $25 
	or	$26 , $31 , $26 
	or	$27 , $31 , $27 
	or	$28 , $31 , $28 
	or	$29 , $31 , $29 
	or	$30 , $31 , $30 
 


	hw_mtpr 	$31 , (1<< 6 )  + 0x11 		 
	hw_mtpr 	$31 , (1<< 6 )  + 0x10 		 
	lda	$3 , 0x1($31 )		 
	sll	$3 , 32, $3 		 
	hw_mtpr 	$3 , (1<< 6 )  + 0x11 		 

	hw_mtpr 	$31 , (1<< 6 )  + (1<< 5 )  + 0x6 		 

pvc$osf68$5104:
	bsr	$26 , sys_reset		 
	rc	$31 			 

	hw_mfpr 	$2 , (1<< 7 )  + 0x11  		 
	lda	$2 , 0x100 ($2 )	 

	hw_ldq/p    $0 ,  (0x0  + 0x00)($2 ); hw_ldq/p    $1 ,  (0x0  + 0x08)($2 ); hw_ldq/p    $3 ,  (0x0  + 0x18)($2 ); hw_ldq/p    $4 ,  (0x0  + 0x20)($2 ); hw_ldq/p    $5 ,  (0x0  + 0x28)($2 ); hw_ldq/p    $6 ,  (0x0  + 0x30)($2 ); hw_ldq/p    $7 ,  (0x0  + 0x38)($2 ); hw_ldq/p    $8 ,  (0x0  + 0x40)($2 ); hw_ldq/p    $9 ,  (0x0  + 0x48)($2 ); hw_ldq/p    $10 , (0x0  + 0x50)($2 ); hw_ldq/p    $11 , (0x0  + 0x58)($2 ); hw_ldq/p    $12 , (0x0  + 0x60)($2 ); hw_ldq/p    $13 , (0x0  + 0x68)($2 ); hw_ldq/p    $14 , (0x0  + 0x70)($2 ); hw_ldq/p    $15 , (0x0  + 0x78)($2 ); hw_ldq/p    $16 , (0x0  + 0x80)($2 ); hw_ldq/p    $17 , (0x0  + 0x88)($2 ); hw_ldq/p    $18 , (0x0  + 0x90)($2 ); hw_ldq/p    $19 , (0x0  + 0x98)($2 ); hw_ldq/p    $20 , (0x0  + 0xA0)($2 ); hw_ldq/p    $21 , (0x0  + 0xA8)($2 ); hw_ldq/p    $22 , (0x0  + 0xB0)($2 ); hw_ldq/p    $23 , (0x0  + 0xB8)($2 ); hw_ldq/p    $24 , (0x0  + 0xC0)($2 ); hw_ldq/p    $25 , (0x0  + 0xC8)($2 ); hw_ldq/p    $26 , (0x0  + 0xD0)($2 ); hw_ldq/p    $27 , (0x0  + 0xD8)($2 ); hw_ldq/p    $28 , (0x0  + 0xE0)($2 ); hw_ldq/p    $29 , (0x0  + 0xE8)($2 ); hw_ldq/p    $30 , (0x0  + 0xF0)($2 ); hw_ldq/p    $31 , (0x0  + 0xF8)($2 ); hw_ldq/p    $2 ,  (0x0  + 0x10)($2 ) 			 

	hw_mtpr 	$1 , (1<< 7 )  + 0x0 			 
	lda	$1 , 0x0000 ($31 )	 
        br      $31 , sys_enter_console  

 
 
 

	.align  5 , 0  

pal_mchk_cont:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1                   
	hw_mtpr 	$4 , (1<< 7 )  + 0x3                   

	hw_mfpr 	$1 , (1<< 5 )  + 0x4 		 
	subq	$1 , 2, $1 		 
	bic	$1 , 2, $1 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 

	blbc	$1 , 1f			 
	lda	$1 , 0x0007 ($31 )	 
	br	$31 , sys_enter_console		 

	.align  3 , 0  
1:

 





	lda	$4 , 0x008A ($31 )  
 


	lda    $1  ,  0x12  ($31 ); sll    $1  , 28,  $1    

	hw_ldq/p 	$1 , 0x68 ($1 )		  
 


	and	$1 , (1<< 7 ) , $2 
	cmovne	$2 , 0x0080 , $4 
 



	and	$1 , (1<< 2 ) , $2 
	cmovne	$2 , 0x0088 , $4 
 




	lda	$2 , (1<< 12 ) ($31 )
	and	$1 , $2 , $2 
	cmovne	$2 , 0x0084 , $4 
 


	lda    $1  ,  0x18  ($31 ); sll    $1  , 28,  $1    

	hw_ldq/p 	$1 , 0x40 ($1 )	  
 


	and	$1 , (1<< 4 ) , $2 
	cmovne	$2 , 0x0084 , $4 

	cmpeq	$4 , 0x008A , $2 	  
	bne	$2 , sys_mchk 		  

	br	$31 , pal_mchk_logout 	  


 
 
 
 





 
	.align  3 , 0  

pal_mchk_pal:				   
	lda	$4 , 0x008E ($31 )
	br	$31 , pal_mchk_logout
	
	.align  3 , 0  

pal_mchk_callsys:			   
	lda	$4 , 0x0090 ($31 )
	br	$31 , pal_mchk_logout

	.align  3 , 0  

pal_mchk_ksp_not_valid:			   
	hw_mfpr 	$22 , (1<< 7 )  + 0x1F  		   
        hw_mfpr 	$23 , (1<< 7 )  + 0x9 			   
        and	$23 , (1<< 3 ) , $23 		   
        beq	$23 , 1f			   
        hw_mtpr 	$30 , (1<< 7 )  + 0x12  		   
        hw_stq/p    $30 , 0x0008 ($22 )	   
        br      $31 , 2f		   
1:	hw_stq/p    $30 , 0x0000 ($22 )	   
2:	rpcc	$23 			   
        srl	$23 , 32, $24 		   
        addl    $23 , $24 , $24 		   
        hw_stl/p    $24 , 0x0018 ($22 )	   
	lda	$1 , 0x0002 ($31 )  
	br	$31 , sys_enter_console    

 
 
 

        .align  3 , 0  

pal_mchk_logout:
 




	hw_mtpr 	$31 , (1<< 6 )  + 0xF 		 
	hw_mfpr 	$1 , (1<< 7 )  + 0x19  		 
	srl	$1 , 0 , $2 	 
	blbc	$2 , 1f          	 
	lda	$1 , 0x0006 ($31 ) 
	br	$31 , sys_enter_console	 

1:	lda	$2 , (1<< 0 ) ($31 )     
	bis	$1 , $2 , $1 		 
	hw_mtpr 	$1 , (1<< 7 )  + 0x19  		 
 


	hw_mfpr 	$2 , (1<< 7 )  + 0x11  		 
	lda	$2 , ((0x100 + 0x390 ) + 0x0040 ) ($2 )	 
	lda	$1 , 0x0110 ($31 ) 
	hw_stl/p 	$1 , 0x0008 ($2 ) 	 
	lda	$1 , 0x0198  ($31 )	 
	hw_stl/p 	$1 , 0x000C ($2 ) 	 

	lda	$1 , 0x0198 ($31 ) 	 
	hw_stl/p 	$1 , 0x0000 ($2 ) 	 

 



	zapnot	$4 , 0xF, $1 		 
	cmpeq	$1 , 0x0094 , $1 	 
	sll	$1 , 31, $1 		 
	hw_stl/p 	$1 , 0x0004 ($2 )	 
	srl	$4 , 32, $1 		 
				         
	hw_stq/p 	$1 , 0x0150 ($2 )	 
	zap	$4 , 0xF0, $4 		 

	lda	$1 , 0x0001 ($31 )	 
	sll	$1 , 32, $1 		 
	bis	$4 , $1 , $4 		 
	hw_stq/p 	$4 , 0x0010 ($2 )	 
 


	hw_mfpr 	$1 , (1<< 7 )  + 0x1 
	hw_stq/p 	$1 , 0x0018 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x2 
	hw_stq/p 	$1 , 0x0020 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x3 
	hw_stq/p 	$1 , 0x0028 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x4 
	hw_stq/p 	$1 , 0x0030 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x5 
	hw_stq/p 	$1 , 0x0038 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x6 
	hw_stq/p 	$1 , 0x0040 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x7 
	hw_stq/p 	$1 , 0x0048 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x8 
	hw_stq/p 	$1 , 0x0050 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x9 
	hw_stq/p 	$1 , 0x0058 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0xA 
	hw_stq/p 	$1 , 0x0060 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0xB 
	hw_stq/p 	$1 , 0x0068 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0xC 
	hw_stq/p 	$1 , 0x0070 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0xD 
	hw_stq/p 	$1 , 0x0078 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0XE 
	hw_stq/p 	$1 , 0x0080 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0xF 
	hw_stq/p 	$1 , 0x0088 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x10 
	hw_stq/p 	$1 , 0x0090 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x11 
	hw_stq/p 	$1 , 0x0098 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x12 
	hw_stq/p 	$1 , 0x00A0 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x13 
	hw_stq/p 	$1 , 0x00A8 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x14 
	hw_stq/p 	$1 , 0x00B0 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x15 
	hw_stq/p 	$1 , 0x00B8 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x16 
	hw_stq/p 	$1 , 0x00C0 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x17 
	hw_stq/p 	$1 , 0x00C8 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x18 
	hw_stq/p 	$1 , 0x00D0 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x19 
	hw_stq/p 	$1 , 0x00D8 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x1A 
	hw_stq/p 	$1 , 0x00E0 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x1B 
	hw_stq/p 	$1 , 0x00E8 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x1C 
	hw_stq/p 	$1 , 0x00F0 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x1D 
	hw_stq/p 	$1 , 0x00F8 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x1E 
	hw_stq/p 	$1 , 0x0100 ($2 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x1F 
	hw_stq/p 	$1 , 0x0108 ($2 )
 


	hw_mtpr 	$5 , (1<< 7 )  + 0x4                   
	hw_mtpr 	$2 , (1<< 7 )  + 0x5 			 

pvc$osf13$5000:
	bsr	$5 , pal_mchk_and_arith	 
	hw_mfpr 	$2 , (1<< 7 )  + 0x5 			 
 


	hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 
	hw_stq/p 	$1 , 0x0058 ($2 )
	hw_mfpr 	$1 , (1<< 5 )  + 0x4 
	hw_stq/p 	$1 , 0x0110 ($2 )
	hw_mfpr 	$1 , (1<< 5 )  + 0xB 
	hw_stq/p 	$1 , 0x0130 ($2 )
	hw_mfpr 	$1 , (1<< 5 )  + 0x10 
	hw_stq/p 	$1 , 0x0138 ($2 )
	hw_mfpr 	$1 , (1<< 5 )  + 0xC 
	hw_stq/p 	$1 , 0x0140 ($2 )
	hw_mfpr 	$1 , (1<< 6 )  + 0x4 
	hw_stq/p 	$1 , 0x0148 ($2 )

 


	hw_ldq/p 	$1 , 0x0150 ($2 )	 
	bne	$1 , 1f			 
	hw_mfpr 	$1 , (1<< 6 )  + 0xC 		 
	hw_stq/p 	$1 , 0x0150 ($2 )    
1:	hw_mfpr 	$1 , (1<< 6 )  + 0xB 
	hw_stq/p 	$1 , 0x0158 ($2 )
 


	hw_mfpr 	$4 , (1<< 7 )  + 0x11  
	lda	$4 , 0x100 ($4 )
	hw_ldq/p 	$1 , 0x330 ($4 )
	hw_stq/p 	$1 , 0x0160 ($2 )

 


	lda    $4  ,  0x12  ($31 ); sll    $4  , 28,  $4   

	hw_ldl/p 	$1 , 0x70 ($4 )
        hw_stq/p 	$1 , 0x0170 ($2 )
	hw_ldq/p 	$1 , 0x68 ($4 )
	hw_stq/p 	$1 , 0x0168 ($2 )
	hw_stq/p 	$1 , 0x68 ($4 )	
	hw_ldl/p 	$1 , 0x78 ($4 )
        hw_stq/p 	$1 , 0x0178 ($2 )
 


	lda    $4  ,  0x18  ($31 ); sll    $4  , 28,  $4   

	hw_ldq/p 	$1 , 0x60 ($4 )
	hw_stq/p 	$1 , 0x0188 ($2 )
	hw_ldq/p 	$1 , 0x40 ($4 )
	hw_stq/p 	$1 , 0x0180 ($2 )
	hw_stq/p 	$1 , 0x40 ($4 )

	mb
	mb				 

        br      $31 , sys_mchk_logout    

 







 
	.align  3 , 0  

pal_mchk_kernel_mode_trap:
        hw_mfpr 	$1 , (1<< 7 )  + 0x9 			 
        hw_mfpr 	$4 , (1<< 5 )  + 0x4               
	bic	$4 , 3, $4 		 

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $4  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

        or      $31 , 0x7 , $1 	 
        hw_mtpr 	$1 , (1<< 7 )  + (1<< 5 )  + 0x9                
 	hw_mfpr 	$1 , (1<< 7 )  + 0xA  		 
	subq	$31 , 1, $18 		 
	srl	$18 , 42, $18 		 
	sll	$18 , 42, $18 		 
	lda	$16 , 0x2 ($31 )	 

	hw_ldl/p 	$4 , 0x0010 ($2 )	 
	lda	$5 , 0x0200 ($31 )	 
	subq	$4 , $5 , $5 		 

	lda	$17 , 0x0670 ($31 ) 
	blt	$5 , 1f			 
	lda	$17 , 0x0660 ($31 )	 
1:
	hw_mfpr 	$5 , (1<< 7 )  + 0x16  		 
	bis	$18 , $2 , $18 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	extbl	$5 , 0x7 , $5 	 
	insbl	$5 , 1, $5 		 
	hw_mtpr 	$5 , (1<< 5 )  + 0x10 		 

	lda    $4  ,  0x12  ($31 ); sll    $4  , 28,  $4     

	hw_ldq/p    $2 , 0x68 ($4 )		 
	lda	$5 , (1<< 11 ) ($31 )	 
	bis	$2 , $5 , $2 		 
	hw_stq/p    $2 , 0x68 ($4 )		 

	mb
	mb				 

	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_rei				 

 










	.align  3 , 0  

pal_mchk_and_arith:
	hw_mfpr 	$1 , (1<< 5 )  + 0xA 		 
	hw_mtpr 	$31 , (1<< 5 )  + 0xA 		 
	srl	$1 , 2 , $1 	 
	bne	$1 , 1f			 
pvc$osf28$5000.1:
	ret	$31 , ($5 )		 

1:	hw_mfpr 	$2 , (1<< 7 )  + 0x9 			 
	hw_mfpr 	$4 , (1<< 5 )  + 0x4 		 
	bic	$4 , 3, $4 		 

	sll	     $2  , 63- 3 ,  $2  ;	bge	     $2  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $2  , 63- 3 ,  $2  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $2  , 0x0000 ($30 );	hw_stq/a     $4  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	bis	$1 , $31 , $16 		 
	bis	$31 , 63, $2 		 
	bis	$31 , $31 , $17 		 
	bis	$31 , $31 , $1 		 
 







2:	hw_mfpr 	$18 , (1<< 5 )  + 0xA 		 
	sll	$17 , 1, $17 		 
	cmplt	$31 , $1 , $1 		 
	bis	$17 , $1 , $17 		 
	sll	$17 , 1, $17 		 
	hw_mfpr 	$1 , (1<< 5 )  + 0xA 		 
	cmplt	$31 , $18 , $18 		 
	subq	$2 , 2, $2 		 
	bis	$17 , $18 , $17 		 
	bge	$2 , 2b			 

	hw_mfpr 	$1 , (1<< 7 )  + 0xC  		 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
pvc$osf29$5000.2:
	ret	$31 , ($5 )		 
					 

	.align  5 , 0  

pal_arith_cont:
 










	hw_mfpr 	$18 , (1<< 5 )  + 0xA 		 
	sll	$17 , 1, $17 		 
	cmplt	$31 , $1 , $1 		 
	bis	$17 , $1 , $17 		 
	sll	$17 , 1, $17 		 
	hw_mfpr 	$1 , (1<< 5 )  + 0xA 		 
	cmplt	$31 , $18 , $18 		 
	subq	$2 , 2, $2 		 
	bis	$17 , $18 , $17 		 
	bge	$2 , pal_arith_cont	 

	hw_mfpr 	$1 , (1<< 7 )  + 0xC  		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_rei				 

 
 
 

 


	.align  3 , 0  

pal_crd_handler:

 



	hw_mfpr 	$2 , (1<< 7 )  + 0x19  		 
	srl	$2 , 1 , $2 	 
	and	$2 , 3, $2 		 
	beq	$2 , pal_crd_logout	 

 





pal_crd_merge:

	lda    $2  ,  0x12  ($31 ); sll    $2  , 28,  $2    

	hw_ldl/p 	$4 , 0x70 ($2 )		  
	hw_ldq/p 	$1 , 0x68 ($2 )		  
	hw_stq/p 	$1 , 0x68 ($2 )		  

	sll	$4 , (63- 29 ), $4   
	srl	$4 , (63- 29 ), $4 

pvc$osf19$5004:
	bsr	$1 , sys_scrub_mem	  
 





	lda    $4  ,  0x12  ($31 ); sll    $4  , 28,  $4     

	hw_ldq/p 	$16 , 0x68 ($4 )		 
	lda	$1 , (1<< 2 )  | (1<< 7 )  | (1<< 12 )  | (1<< 10 )  ($31 )  
	bic	$16 , $1 , $16 		 
	hw_stq/p 	$16 , 0x68 ($4 )		 
 




	hw_mfpr 	$1 , (1<< 7 )  + 0x19  		 
	and 	$1 , ((1<< 1 )  | (1<< 4 ) ), $1   
	bne	$1 , 2f			 
 


	bis	$1 , ((1<< 1 )  | (1<< 0 ) ), $1   
	hw_mtpr 	$1 , (1<< 7 )  + 0x19  		 
 


	lda	$17 , 0x0630 ($31 )	 

	hw_mfpr 	$2 , (1<< 7 )  + 0x4 			 
	subq	$31 , 1, $18 		 
	srl	$18 , 42, $18 		 
	sll	$18 , 42, $18 		 
	bis	$18 , $2 , $18 		 
	lda	$16 , 0x2 ($31 )	 
	lda	$2 , 0x7 ($31 )	 

	br	$31 , pal_interrupt_post

	.align  3 , 0  

2:      ldq     $29 , 0x0010 ($30 )         
        ldq     $1 , 0x0000 ($30 )         
        ldq     $16 , 0x0018 ($30 )         
        ldq     $17 , 0x0020 ($30 )         
        ldq     $18 , 0x0028 ($30 )         
        lda     $30 , 48 ($30 )       
        and     $1 , (1<< 3 ) , $2           
        beq     $2 , 3f                   
        hw_mfpr     $30 , (1<< 7 )  + 0x12                  
3:	hw_mtpr 	$1 , (1<< 7 )  + (1<< 5 )  + 0x9 		 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
        hw_mfpr     $4 , (1<< 7 )  + 0x3                   
        hw_mfpr     $2 , (1<< 7 )  + 0x1 
        hw_mfpr     $1 , (1<< 7 )  + 0x0 
        hw_rei                           

 


        .align  3 , 0  

pal_pc_handler:
        lda     $17 , 1($31 )              
        subq    $31 , 1, $16               
        or      $31 , 8 , $18    
        srl     $4 , 9 , $2        
        and     $2 , 1, $2                 
        cmovlbc $2 , 15 , $18      
        sll     $17 , $18 , $17                
        bic     $16 , $17 , $16                
        hw_mtpr     $16 , (1<< 5 )  + 0x13                 
        bis     $31 , 0x4 , $16      
        lda     $17 , 0x650($31 )          
        cmpeq   $2 , $31 , $18              
        bis     $31 , 0x6 , $2      
	br	$31 , pal_interrupt_post

 














	.align  3 , 0  

pal_interrupt_post:

        hw_mfpr     $4 , (1<< 7 )  + 0x16              
        extbl   $4 , $2 , $4                
        insbl   $4 , 1, $4                 

	cmple   $2 , 6, $1 		 
	s4addq	$1 , 0, $1 		 
	bis	$4 , $1 , $4 		 

        hw_mfpr     $29 , (1<< 7 )  + 0x19                 
        sll     $29 , ((1<< 2 ) - 3 ), $29    
	bic	$1 , $29 , $1 		 

	lda    $29  ,  0x12  ($31 ); sll    $29  , 28,  $29     

	xor	$1 , (1<< 2 ) , $1 	 
        sll     $1 , (11 - 2 ), $1   
        hw_stq/p    $1 , 0x68 ($29 )              
	hw_mfpr 	$1 , (1<< 7 )  + 0xA  		 
	hw_mtpr 	$2 , (1<< 7 )  + (1<< 5 )  + 0x9 		 
	hw_mtpr 	$4 , (1<< 5 )  + 0x10 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mfpr     $29 , (1<< 7 )  + 0x14  		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 			
	hw_rei				 


 


        .align  3 , 0  

pal_err_handler:
        srl     $4 , 5 , $4       

	lda    $1  ,  0x12  ($31 ); sll    $1  , 28,  $1     

        hw_ldq/p    $2 , 0x68 ($1 )              
        lda     $1 , (1<< 2 )  | (1<< 7 )  | (1<< 12 )  | (1<< 10 )  ($31 )
        and     $1 , $2 , $1                
        cmovlbs $4 , $4 , $1                
        beq     $1 , pal_crd_handler      
 



        ldq     $29 , 0x0010 ($30 )         
        ldq     $1 , 0x0000 ($30 )         
        ldq     $16 , 0x0018 ($30 )         
        ldq     $17 , 0x0020 ($30 )         
        ldq     $18 , 0x0028 ($30 )         
        lda     $30 , 48 ($30 )       
        and     $1 , (1<< 3 ) , $2           
        beq     $2 , 1f                   
        hw_mfpr     $30 , (1<< 7 )  + 0x12                  
1:	hw_mtpr 	$1 , (1<< 7 )  + (1<< 5 )  + 0x9 		 
	hw_mfpr 	$1 , (1<< 5 )  + 0x4 		 
	addq	$1 , 4, $1 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 
        hw_mfpr     $4 , (1<< 7 )  + 0x3                   
        hw_mfpr     $2 , (1<< 7 )  + 0x1 
        hw_mfpr     $1 , (1<< 7 )  + 0x0 
        hw_mtpr     $31 , (1<< 6 )  + 0xF             
        br      $31 , pal_mchk_cont      


 
 
 

	.align  3 , 0  

pal_crd_logout:
	hw_mfpr 	$2 , (1<< 7 )  + 0x11  		 
	lda	$2 , (0x100 + 0x390 ) ($2 )	 

	lda	$1 , 0x0018 ($31 )	  
	hw_stl/p 	$1 , 0x0008 ($2 )	 
	lda	$1 , 0x0040 ($31 )	 
	hw_stl/p 	$1 , 0x0000 ($2 )	 
	bis	$31 , 1, $1 		 
	sll	$1 , 31, $1 		 
	hw_stl/p 	$1 , 0x0004 ($2 )	 
	lda	$4 , 0x0001 ($31 )	 
	sll	$4 , 32, $4 		 
	lda	$1 , 0x0086 ($4 )	 
	hw_stq/p 	$1 , 0x0010 ($2 )	 
 


	lda    $4  ,  0x12  ($31 ); sll    $4  , 28,  $4   

	hw_ldl/p 	$1 , 0x70 ($4 )
	hw_stq/p 	$1 , 0x0020 ($2 )
	hw_ldq/p 	$1 , 0x68 ($4 )
	hw_stq/p 	$1 , 0x0018 ($2 )

	lda    $4  ,  0x18  ($31 ); sll    $4  , 28,  $4   

	hw_ldq/p 	$1 , 0x60 ($4 )
	hw_stq/p 	$1 , 0x0038 ($2 )
	hw_ldq/p 	$1 , 0x40 ($4 )
	hw_stq/p 	$1 , 0x0030 ($2 )

 


	hw_mtpr 	$5 , (1<< 7 )  + 0x4 			 
pvc$osf17$5105:				 
	bsr	$5 , sys_crd_logout
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 			 

	hw_mtpr 	$2 , (1<< 7 )  + 0x4 			 
	br	$31 , pal_crd_merge
	

 
 
 

 




























 
	.align  3 , 0  

pal_pte_invalid:
	hw_mtpr 	$8 , (1<< 7 )  + 0x7 			 
	srl	$5 , 9 , $8 	 
	bic	$7 , 3, $7 		 
	cmpeq	$8 , 0x18, $8 		 
	blbs	$8 , 4f			 
	hw_mfpr 	$8 , (1<< 7 )  + 0x9 			 

	sll	     $8  , 63- 3 ,  $8  ;	bge	     $8  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $8  , 63- 3 ,  $8  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $8  , 0x0000 ($30 );	hw_stq/a     $7  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	sll	$8 , 63- 3 , $8 	 
	bge	$8 , 1f			 
	srl	$6 , 9 - 8 , $6   
1:	lda	$8 , 0x1 ($31 )	 
	srl	$6 , 8 , $6 	 
	blbc	$5 , 2f			 
	srl	$6 , 12 - 8 , $6   
2:	cmovlbs	$6 , 0x0 , $8 	 
	and	$5 , 1, $18 		 
	bne	$5 , 3f			 
	subq	$31 , 1, $18 		 
3:	bis	$31 , $8 , $17 		 
	bis	$31 , $4 , $16 		 
	hw_mfpr 	$8 , (1<< 7 )  + 0xD  		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_mfpr 	$7 , (1<< 7 )  + 0x6 
	hw_mtpr 	$8 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mfpr 	$8 , (1<< 7 )  + 0x7 			 
	hw_rei				 
 



	.align  3 , 0  

4:	addq	$7 , 4, $7 		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_mfpr 	$8 , (1<< 7 )  + 0x7 
	hw_mtpr 	$7 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$7 , (1<< 7 )  + 0x6 
	hw_rei				 

 





























 
	.align  3 , 0  

pal_itb_foe:
	hw_mfpr 	$5 , (1<< 7 )  + 0x9 			 
	bic	$7 , 3, $7 		 

	sll	     $5  , 63- 3 ,  $5  ;	bge	     $5  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $5  , 63- 3 ,  $5  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $5  , 0x0000 ($30 );	hw_stq/a     $7  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	sll	$5 , 63- 3 , $5 	 
	bge	$5 , 1f			 
	srl	$6 , 9 - 8 , $6   
1:	lda	$5 , 0x1 ($31 )	 
	srl	$6 , 8 , $6 	 
	cmovlbs	$6 , 0x3 , $5 	 
	subq	$31 , 1, $18 		 
	bis	$31 , $5 , $17 		 
	bis	$31 , $4 , $16 		 
	hw_mfpr 	$5 , (1<< 7 )  + 0xD  		 
	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	hw_mfpr 	$7 , (1<< 7 )  + 0x6 
	hw_mtpr 	$5 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 			 
	hw_rei				 

 
 
 

	.align  5 , 0  

pal_halt_cont:

	hw_mtpr 	$1 , (1<< 7 )  + 0x0 			 
	hw_mfpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mtpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$4 , (1<< 7 )  + 0x1F  		 
	hw_mtpr 	$5 , (1<< 7 )  + 0x4 			 
	hw_mtpr 	$6 , (1<< 7 )  + 0x5 			 

	hw_stq/p 	$30 , 0x0000 ($4 )	 
	rpcc	$5 			 
	srl	$5 , 32, $6 		 
	addl	$5 , $6 , $6 		 
	hw_stl/p 	$6 , 0x0018 ($4 )	 

	subq	$1 , 4, $1 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	lda	$1 , 0x0005 ($31 )	 

	hw_mfpr 	$4 , (1<< 7 )  + 0x3 			 
	hw_mfpr 	$5 , (1<< 7 )  + 0x4 
	hw_mfpr 	$6 , (1<< 7 )  + 0x5 
	br	$31 , sys_enter_console	 

	.align  5 , 0  

pal_swppal_cont:
	hw_mfpr 	$1 , (1<< 7 )  + 0x1B  		 
	zapnot	$1 , 0xF, $1 		 

	ldiq  $0  ,  0x53574150   		 

	sll	$0 , 32 , $0 	 
	bis	$1 , $0 , $1 		 
	hw_mtpr 	$1 , (1<< 7 )  + 0x1B  		 

pvc$osf47$1007:				 
	jmp	$31 , ($16 )		 

	.align  5 , 0  

pal_wrmces_cont:

	xor	$23 , (1<< 4 ) ,$23 
	sll	$23 , (11 - 4 ), $23 
	hw_stq/p 	$23 , 0x68 ($22 )
	hw_rei				 

	.align  5 , 0  

pal_wrfen_cont:
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_rei				 


	.align  5 , 0  

pal_swpctx_cont:
	subl	$24 , $1 , $1 		 
	sll	$1 , 32, $1 		 
	hw_mtpr 	$1 , (1<< 6 )  + 0x10 			 

 



	hw_mfpr 	$24 , (1<< 7 )  + 0x1D  		 
	hw_mfpr 	$22 , (1<< 7 )  + 0x1C  		 
	srl	$23 , 63, $1 		 
	bis	$24 , $1 , $24 		 
	hw_mtpr 	$24 , (1<< 7 )  + 0x1D  		 
	sll	$23 , 13 , $23 	 
	bis	$23 , $1 , $23 		 

 











 
	srl	$25 , 63-4, $1 		 
	hw_mfpr 	$24 , (1<< 7 )  + 0x2 		 
	lda	$16 , 0x7f9($31 )		 
	sll	$16 , 42 , $16 	 
	and	$25 , 1, $25 		 
	bic	$24 , $16 , $24 		 
	or	$1 , $25 , $25 		 
	bic	$25 , 0x16, $25 		 
	sll	$25 , 42 , $25 	 
	or	$24 , $25 , $25 		 
	hw_mtpr 	$25 , (1<< 7 )  + (1<< 5 )  + 0x2 		 

	xor	$22 , $23 , $22 		 
	beq	$22 , 1f			 
	hw_mtpr 	$31 , (1<< 6 )  + (1<< 5 )  + 0x7 		 
	hw_mtpr 	$23 , (1<< 7 )  + 0x1C  		 
1:	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_rei

	.align  5 , 0  

pal_tbi_table:
	
 


pvc$osf1$3000.1:
	hw_mtpr 	$31 , (1<< 6 )  + 0x15 		 
	bis	    $31 , $31 , $31  
	hw_mtpr 	$31 , (1<< 6 )  + (1<< 5 )  + 0x6 		 
	br	$31 , 1f	
 


pvc$osf2$3000.2:
	hw_mtpr 	$31 , (1<< 6 )  + 0x17 	 
	bis	    $31 , $31 , $31  
	hw_mtpr 	$31 , (1<< 6 )  + (1<< 5 )  + 0x7 		 
	br	$31 , 1f
 


pvc$osf3$3000.3:
	hw_rei				 
	.long	0			 
	.long	0
	.long	0
 


pvc$osf4$3000.4:
	hw_mtpr 	$31 , (1<< 6 )  + 0x15 		 
	bis	    $31 , $31 , $31  
	hw_mtpr 	$17 , (1<< 5 )  + 0x8 		 
	br	$31 , 1f
 


pvc$osf5$3000.5:
	hw_mtpr 	$17 , (1<< 6 )  + 0x8 		 
	hw_mtpr     $31 , 0 
	hw_rei
	.long	0
 


pvc$osf6$3000.6:
	hw_mtpr 	$31 , (1<< 6 )  + 0x15 		 
	hw_mtpr 	$17 , (1<< 6 )  + 0x8 		 
	hw_mtpr 	$17 , (1<< 5 )  + 0x8 		 
	br	$31 , 1f

	.align  3 , 0  
1:	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_rei

	.align  5 , 0  

pal_wrent_table:

pvc$osf21$3100.1:
	hw_mtpr 	$16 , (1<< 7 )  + 0xA  		 
	br	$31 , 1f

pvc$osf22$3100.2:
	hw_mtpr 	$16 , (1<< 7 )  + 0xC  		 
	br	$31 , 1f

pvc$osf23$3100.3:
	hw_mtpr 	$16 , (1<< 7 )  + 0xD  		 
	br	$31 , 1f

pvc$osf24$3100.4:
	hw_mtpr 	$16 , (1<< 7 )  + 0x10  		 
	br	$31 , 1f

pvc$osf25$3100.5:
	hw_mtpr 	$16 , (1<< 7 )  + 0XE  		 
	br	$31 , 1f

pvc$osf26$3100.6:
	hw_mtpr 	$16 , (1<< 7 )  + 0xF  		 










1:	hw_rei				 


	.align  5 , 0  

pal_swpipl_cont:

	hw_mfpr  	$0 , (1<< 7 )  + 0x19  		 
	srl	$0 , (3 - 2 ), $0   
	bic 	$22 , $0 , $22 

	lda    $0  ,  0x12  ($31 ); sll    $0  , 28,  $0     

	xor	$22 , (1<< 2 ) , $22 	 
	sll	$22 , (11 - 2 ), $22 
	hw_stq/p 	$22 , 0x68 ($0 )		 

	hw_mfpr 	$0 , (1<< 7 )  + 0x9 			 
	hw_mtpr 	$16 , (1<< 7 )  + (1<< 5 )  + 0x9 		 

	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 

        hw_rei                           

	.align  5 , 0  



pal_wrperfmon_cont:
 


	hw_mfpr 	$22 , (1<< 7 )  + 0x2 			 
	lda	$16 , ((0xF<< 8 )  | (1<< 3 )  | (1<< 0 ) ) ($31 )	 
	lda	$0 , (7<<(32 -32)) ($31 )	 
	sll	$0 , 32, $0 		 
	or	$0 , $16 , $16 		 
	and	$17 , $16 , $17 		 
	bic	$22 , $16 , $22 		 
	or	$22 , $17 , $22 		 
	hw_mtpr 	$22 , (1<< 7 )  + (1<< 5 )  + 0x2 		 
	or	$31 , 1, $0 		 
pvc$osf51$77:				 
	hw_rei				 
 



	.align  3 , 0  



pal_perf1_handler:
	hw_mfpr 	$0 , (1<< 7 )  + 0x16  		 
					 
	ldiq  $16  ,   0x8181   
	sll	$16 , 16, $17 		 
	or	$16 , $17 , $16 		 
	sll	$16 , 32, $17 		 
	zapnot	$17 , 0x3F, $17 		 
	bis	$16 , $17 , $16 		 

	bic	$0 , $16 , $0 		 
	hw_mtpr 	$0 , (1<< 7 )  + 0x16  		 
	or	$31 , 1, $0 		 
	hw_rei				 
 



	.align  3 , 0  

pal_perf2_handler:
	hw_mfpr 	$0 , (1<< 7 )  + 0x16  		 
	ldiq  $16  ,   0x8181   
	sll	$16 , 16, $17 		 
	or	$16 , $17 , $16 		 
	sll	$16 , 32, $17 		 
	zapnot	$17 , 0x3F, $17 		 
	bis	$16 , $17 , $16 		 

	bis	$0 , $16 , $0 		 
	hw_mtpr 	$0 , (1<< 7 )  + 0x16  		 
	or	$31 , 1, $0 		 
	hw_rei				 
 


	.align  3 , 0  

pal_perf3_handler:
	hw_mfpr 	$0 , (1<< 7 )  + 0x2 			 
	and	$17 , 3, $17 		 
	lda	$1 , 3($31 )		 
	sll	$1 , 44 , $1 	 
	bic	$0 , $1 , $0 		 
	sll	$17 , 44 , $17 	 
	or	$0 , $17 , $0 		 
	hw_mtpr 	$0 , (1<< 7 )  + (1<< 5 )  + 0x2 		 
	or	$31 , 1, $0 		 
pvc$osf52$77:				 
	hw_rei				 

	.align  5 , 0  

pal_retsys_cont:

	hw_mfpr 	$24 , (1<< 7 )  + 0x19  		 
	and 	$24 , (1<< 3 ) , $24 
	sll	$24 , (11 - 3 ), $24  

	lda    $22  ,  0x12  ($31 ); sll    $22  , 28,  $22     
 
	hw_stq/p    $24 , 0x68 ($22 )

	bic	$23 , 3, $23 		 
	hw_mtpr 	$23 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$30 , (1<< 7 )  + 0x12  		 
        rc      $25                       
	hw_rei

	.align  5 , 0  

pal_rti_cont:

	hw_mfpr  	$17 , (1<< 7 )  + 0x19  		 
	lda	$30 , (1<< 11 ) ($31 )	 
	sll	$17 , (11 - 3 ), $17 	 
	and	$17 , $30 , $17 

	lda    $30  ,  0x12  ($31 ); sll    $30  , 28,  $30     

	hw_stq/p    $17 , 0x68 ($30 )
	ldq	$30 , -5*8($29 )		 
	or	$16 , (1<< 2 ) , $16 	 
	hw_mtpr 	$16 , (1<< 5 )  + 0x10 		 
	bic	$30 , 3, $30 		 
	ldq	$17 , -2*8($29 )		 

	ldq	$16 , -3*8($29 )		 
	hw_mtpr 	$30 , (1<< 5 )  + 0x4 		 
	bis	$31 , 8, $30 		 
 





	ldq	$29 , -4*8($29 )		 
	hw_mtpr 	$30 , (1<< 7 )  + (1<< 5 )  + 0x9 		 
	hw_mfpr 	$30 , (1<< 7 )  + 0x12  
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 				 
	hw_rei

	.align  3 , 0  

pal_rtiToKern:
 


	and	$30 , 7, $30 		 
	extbl	$16 , $30 , $16 		 
	hw_mtpr 	$30 , (1<< 7 )  + (1<< 5 )  + 0x9 		 

	cmple	$30 , 6, $17 		 
pvc$osf45$0:				 
pvc$osf31$84:				 
pvc$osf50$16:				 
	ldq	$30 , -5*8($29 )		 
	insbl	$16 , 1, $16 		 
	s4addq  $17 , 0, $17 		 
	bis	$16 , $17 , $16 		 
	hw_mtpr 	$16 , (1<< 5 )  + 0x10 		 
					 
	hw_mfpr  	$16 , (1<< 7 )  + 0x19  		 
	srl	$16 , (3 - 2 ), $16   
	bic 	$17 , $16 , $17 

	lda    $16  ,  0x12  ($31 ); sll    $16  , 28,  $16     

	xor	$17 , (1<< 2 ) , $17 
	sll	$17 , (11 - 2 ), $17 	 
	hw_stq/p 	$17 , 0x68 ($16 )			 

	ldq	$17 , -2*8($29 )		 
	ldq	$16 , -3*8($29 )		 
	bic	$30 , 3, $30 		 

	hw_mtpr 	$30 , (1<< 5 )  + 0x4 		 
	bis	$29 , 0, $30 		 
 





	ldq	$29 , -4*8($29 )		 
	hw_rei

	.align  5 , 0  

pal_bpt_cont:

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $2  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	hw_mfpr 	$1 , (1<< 7 )  + 0x10  		 
	bis	$31 , $31 , $16 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_rei				 

	.align  3 , 0  

pal_bugchk_cont:

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $2  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	hw_mfpr 	$1 , (1<< 7 )  + 0x10  		 
	bis	$31 , 1, $16 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_rei				 

	.align  5 , 0  

pal_callsys_cont:

	sll	     $22  , 63- 3 ,  $22  ;	bge	     $22  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $22  , 63- 3 ,  $22  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $22  , 0x0000 ($30 );	hw_stq/a     $23  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	hw_mfpr 	$24 , (1<< 7 )  + 0xF  		 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_mtpr 	$24 , (1<< 5 )  + 0x4 		 
	hw_mtpr     $31 , 0 
	hw_rei				 

	.align  5 , 0  

pal_gentrap_cont:

	sll	     $1  , 63- 3 ,  $1  ;	bge	     $1  , 0f;	hw_mtpr     $30 , (1<< 7 )  + 0x12  ;	hw_mfpr     $30 , (1<< 7 )  + 0x13  ;	hw_mtpr     $31 , (1<< 7 )  + (1<< 5 )  + 0x9 ;	0:  srl	     $1  , 63- 3 ,  $1  ;	lda	    $30 , 0- 48 ($30 ); hw_stq/a     $1  , 0x0000 ($30 );	hw_stq/a     $2  , 0x0008 ($30 );	hw_stq/a    $29 , 0x0010 ($30 );	hw_stq/a    $16 , 0x0018 ($30 );	hw_stq/a    $17 , 0x0020 ($30 );	hw_stq/a    $18 ,	0x0028 ($30 ) 

	hw_mfpr 	$1 , (1<< 7 )  + 0x10  		 
	bis	$31 , 2, $16 		 
	hw_mtpr 	$1 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 
	hw_mfpr 	$29 , (1<< 7 )  + 0x14  		 
	hw_rei				 

# 4860 "osfpal.S"


	.align  3 , 0  

pal_CallPalRsvd:
	hw_mtpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mfpr 	$2 , (1<< 5 )  + 0x4 		 
	subq	$2 , 4, $2 		 
	hw_mtpr 	$2 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	br	$31 , pal_opcdec	 

	.align  13 , 0  

pal_osfpal_end:
