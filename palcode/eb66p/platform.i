# 1 "platform.S"
 



 




































































































































































        .data
        .asciz "$Id: platform.S,v 1.1.1.1 1995/08/01 17:33:56 paradis Exp $"


# 1 "dc21064.h" 1
 




 





















































































 
 
 










 
























 

















































 































 











































 




















 















 


























 



























 














































 
 
 

 




 





 





 























 



























 









 





































 





































 










 







 












 






 





 

















 


























               
 







 











 










 
 
 


































 
 
 


































 
 
 


































 
 
 

 

































 
















 









 





































# 174 "platform.S" 2

# 1 "osf.h" 1
 




 

























































































 



















 








 















































 









 









 









 













 





























 




















# 281 "osf.h"

 












 

















 






 








 






















 









					 
					 
					 



 









































 






























 























































# 175 "platform.S" 2

# 1 "macros.h" 1
 




 





















































































 





 





 





 





 





 






 






# 176 "platform.S" 2

# 1 "platform.h" 1
 




 











































































































 




 
 
 
 















 










 



































 









 



















 






 






 

































 






 































































 






 









 









 









 































# 177 "platform.S" 2

# 1 "cserve.h" 1
 




 
































































 
















# 178 "platform.S" 2

# 1 "impure.h" 1
 




 































































































 





 







 




































 



















 
































































 










# 283 "impure.h"

 











# 340 "impure.h"

 








# 414 "impure.h"

 










# 444 "impure.h"

 








# 486 "impure.h"

# 179 "platform.S" 2



 
 
 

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


 
 
 

	.text	3

	.align  5 

sys_mchk:
 






	lda	$4 , 0x008A ($31 )  
 


        br      $31 , pal_mchk_logout     

        .align  5 

sys_mchk_logout:
 








 



	br	$31 , pal_mchk_kernel_mode_trap


	.align  5 

sys_crd_logout:
 








 



	subq	$31 , 1, $1 		 
	hw_stl/p 	$1 , 0x000C ($2 ) 	 
pvc$osf18$5105.1:
	ret	$31 , ($5 )		 


	.align  5 

sys_interrupt:

 
















































































	srl	$4 , 11 , $2 
	blbs	$2 , sys_irq1_handler

	srl	$4 , 12 , $2 
	blbs	$2 , sys_irq2_handler

	srl	$4 , 10 , $2 
	blbs	$2 , sys_irq0_handler

	br	$31 , sys_dismiss_interrupt

 





	.align  3 

sys_irq0_handler:

 




	lda	$17 , 0x800($31 )		 
	or	$31 , 0x3 , $16 	 
	or	$31 , 0x3 , $2 	 

	br	$31 , pal_interrupt_post


 





sys_irq1_handler:

	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x0C )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; hw_ldl/p 	 $1  , 0x00( $1  ); srl	 $1  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))   >>(5 -4))&3)),  $1  ; zap	 $1  , 0xfe,  $1   		 

	or	$31 , 0x1 , $16 	 
	or	$31 , 0x5 , $2 	 

	br	$31 , pal_interrupt_post

 





	.align  3 

sys_irq2_handler:

	ldah	   $29   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	   $29   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))    &0xffff)(   $29   ) ; sll	  $29  , 4,   $29  ; hw_ldl/p 	  $29  , 0x00(  $29  ); srl	  $29  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))   >>(5 -4))&3)),   $29  ; zap	  $29  , 0xfe,   $29   	  

        srl     $29 , 7 , $17   
        blbc    $17 , 3f			  

        srl     $29 , 2 , $17   
        blbs    $17 , 3f  		     

        bis     $29 , (1<< 2 ) , $17   
        and     $17 , 0x0F, $17            	     

	ldah	   $18   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	   $18   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))    &0xffff)(   $18   ) ; sll	  $18  , 4,   $18  ; and	  $17  , 0xFF,   $17  ; insbl	  $17  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))   >>(5 -4))&3),   $17  ; hw_stl/p 	  $17  , 0x00(  $18  ); mb   

        bis     $31 , $29 , $17            	  
        and     $17 , 0x0F, $17          	  
        sll     $17 , 8, $17             	  
        hw_stl/p    $17 , 0($18 )              	  
	lda	$18 , 0x204 ($31 )
					  
        br      $31 , 4f

	.align  3 

3:      srl     $29 , 6 , $17   
        blbc    $17 , sys_dismiss_interrupt  

        srl     $29 , 3 , $17   
        blbs    $17 , sys_dismiss_interrupt     

        bis     $29 , (1<< 3 ) , $17   
        and     $17 , 0x0F, $17          	      

	ldah	   $18   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	   $18   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))    &0xffff)(   $18   ) ; sll	  $18  , 4,   $18  ; and	  $17  , 0xFF,   $17  ; insbl	  $17  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF &  0x61  ) << (5 -4)))   >>(5 -4))&3),   $17  ; hw_stl/p 	  $17  , 0x00(  $18  ); mb   

        bis     $31 , $29 , $17            	  
        and     $17 , 0x0F, $17          	  
        hw_stl/p    $17 , 0($18 )              	  
	lda	$18 , 0x206 ($31 )
					  
 


4:	bis	$31 , $18 , $4 		 

	ldq	$29 , 0x0010 ($30 ) 	 
	ldq	$1 , 0x0000 ($30 ) 	 
	ldq	$16 , 0x0018 ($30 ) 	 
	ldq	$17 , 0x0020 ($30 )	 
	ldq	$18 , 0x0028 ($30 ) 	 
	lda	$30 , 48 ($30 )	 

	and	$1 , (1<< 3 ) , $2 		 
	beq	$2 , 3f			 
	hw_mfpr 	$30 , (1<< 7 )  + 0x12  		 
3:	hw_mtpr 	$1 , (1<< 7 )  + (1<< 5 )  + 0x9 		 
	br	$31 , pal_mchk_logout

 





	.align  3 

sys_dismiss_interrupt:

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
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
        hw_mfpr     $4 , (1<< 7 )  + 0x3                   
        hw_mfpr     $2 , (1<< 7 )  + 0x1 
        hw_mfpr     $1 , (1<< 7 )  + 0x0 
        hw_rei                           

 
























	.align  5 
 








sys_cflush:
	hw_mtpr 	$2 , (1<< 7 )  + 0x1 			 

 




	sll	$16 , (13 +(63- 20 )), $2 
	ldah	$1 , ((1<< 20 )>>16)($31 )

	srl	$2 , 63- 20 , $2 	 
	xor	$1 , $2 , $2 		 

 







	bis	$31 , 8192 /(32*8), $1 

1:	subq	$1 , 1, $1 		 

	hw_ldq/p 	$22 ,  32*0($2 )		 
	hw_ldq/p 	$23 ,  32*1($2 )		 
	hw_ldq/p 	$24 , 32*2($2 )		 
	hw_ldq/p 	$25 , 32*3($2 )		 
	hw_ldq/p 	$22 ,  32*4($2 )		 
	hw_ldq/p 	$23 ,  32*5($2 )		 
	hw_ldq/p 	$24 , 32*6($2 )		 
	hw_ldq/p 	$25 , 32*7($2 )		 

	hw_mfpr 	$22 , (1<< 5 )  + 0xC 		 
	and	$22 , (1<< 1 ) , $22 	 
	lda	$2 , 32*8($2 )		 
	bne	$22 , 2f			 
	bne	$1 , 1b			 

	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_rei				 
 



2:	hw_mfpr 	$22 , (1<< 5 )  + 0x4 		 
	subq	$22 , 4, $22 		 
	hw_mtpr 	$22 , (1<< 5 )  + 0x4 		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_rei

 























	.align  5 

sys_cserve:
	cmpeq	$18 , 0x01 , $0 
	bne	$0 , sys_cserve_ldqp

	cmpeq	$18 , 0x02 , $0 
	bne	$0 , sys_cserve_stqp

	cmpeq	$18 , 0x03 , $0 
	bne	$0 , sys_cserve_rd_abox

        cmpeq   $18 , 0x04 , $0 
	bne	$0 , sys_cserve_rd_esr
	cmpeq	$18 , 0x05 , $0 
	bne	$0 , sys_cserve_rd_iccsr

	cmpeq	$18 , 0x06 , $0 
	bne	$0 , sys_cserve_wr_abox

        cmpeq   $18 , 0x07 , $0 
	bne	$0 , sys_cserve_wr_esr
	cmpeq	$18 , 0x08 , $0 
	bne	$0 , sys_cserve_wr_iccsr

	cmpeq	$18 , 0x09 , $0 
	bne	$0 , sys_cserve_jtopal

	cmpeq	$18 , 0x0A , $0 
	bne	$0 , sys_cserve_wr_int

	cmpeq	$18 , 0x0B , $0 
	bne	$0 , sys_cserve_rd_impure

	cmpeq	$18 , 0x0F , $0 
	bne	$0 , sys_cserve_putc

	hw_rei                           

 
















	.align  3 

sys_cserve_ldqp:
	hw_ldq/p 	$0 , 0($16 )
	hw_rei

 

















	.align  3 

sys_cserve_stqp:
	hw_stq/p 	$17 , 0($16 )
	hw_rei

 

















	.align  3 

sys_cserve_rd_abox:
	hw_mfpr 	$1 , (1<< 7 )  + 0x11               
	lda	$1 , 0x100 ($1 )       
        hw_ldq/p    $0 , 0x330 ($1 )   
	hw_rei


 

















	.align  3 

sys_cserve_rd_esr:
	lda    $1  ,  0x12  ($31 ); sll    $1  , 28,  $1      
	hw_ldq/p 	$0 , 0x68 ($1 )                 
	hw_rei

 

















	.align  3 

sys_cserve_rd_iccsr:
        hw_mfpr 	$0 , (1<< 7 )  + 0x2 			 
	hw_rei

 
















	.align  3 

sys_cserve_wr_abox:
	hw_mfpr 	$1 , (1<< 7 )  + 0x11  		 
	lda	$1 , 0x100 ($1 )       
        hw_stq/p    $16 , 0x330 ($1 )   
	hw_mtpr 	$16 , (1<< 6 )  + 0xE 		 
        hw_mtpr     $31 , 0                             
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_rei


 
















	.align  3 

sys_cserve_wr_esr:
	lda    $1  ,  0x12  ($31 ); sll    $1  , 28,  $1      
	hw_stq/p 	$16 , 0x68 ($1 )                 
	hw_rei

 
















	.align  3 

sys_cserve_wr_iccsr:
	hw_mtpr 	$16 , (1<< 7 )  + (1<< 5 )  + 0x2 		 
	hw_mtpr     $31 , 0                             
        hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_rei

 




































	.align  3 

sys_cserve_jtopal:
	bic	$16 , 3, $22 		 
	bis	$22 , 1, $22 		 

	hw_mfpr 	$25 , (1<< 7 )  + 0x11  		 
        lda     $25 , 0x100 ($25 )     
        hw_ldq/p    $19 , 0x378 ($25 ) 
        srl     $19 , 16, $1                

	ldah	 $2  , (( 0xDECB +0x8000) >> 16)($31 ); lda	 $2  , ( 0xDECB &0xffff)( $2  ) 			 

        cmpeq   $1 , $2 , $1                
        blbc    $1 , 1f                   
 


	hw_ldq/p 	$1 , 0x330 ($25 )

	hw_ldq/p 	$2 , 0x338 ($25 )
	hw_ldq/p 	$3 , 0x340 ($25 )
	hw_ldq/p 	$4 , 0x348 ($25 )
	hw_ldq/p 	$5 , 0x350 ($25 )
 


	hw_ldq/p 	$15 , 0x358 ($25 )
	hw_ldq/p 	$16 , 0x360 ($25 )
	hw_ldq/p 	$17 , 0x368 ($25 )
	hw_ldq/p 	$18 , 0x370 ($25 )
	hw_ldq/p 	$20 , 0x380 ($25 )
	hw_ldq/p 	$21 , 0x388 ($25 )

1:	hw_mtpr 	$31 , (1<< 7 )  + 0x1B  		 
	hw_mtpr 	$22 , (1<< 5 )  + 0x4 		 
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
	hw_rei				 

 
















	.align  3 

sys_cserve_wr_int:
	hw_mtpr 	$16 , (1<< 7 )  + 0x16  		 
        hw_mtpr     $31 , 0                             
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_rei

 

















	.align  3 

sys_cserve_rd_impure:
	hw_mfpr 	$0 , (1<< 7 )  + 0x11  		 
	hw_rei

 
















	.align  3 

sys_cserve_putc:
	hw_mtpr 	$1 , (1<< 7 )  + 0x0 

1:	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x5  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x5  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; hw_ldl/p 	 $1  , 0x00( $1  ); srl	 $1  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x5  ) << (5 -4)))   >>(5 -4))&3)),  $1  ; zap	 $1  , 0xfe,  $1   

	srl     $1 , 5 ,$1 
	blbc    $1 , 1b

	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; and	 $16  , 0xFF,  $0  ; insbl	 $0  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))   >>(5 -4))&3),  $0  ; hw_stl/p 	 $0  , 0x00( $1  ); mb 

	lda     $0 , 1($31 )
	hw_mfpr 	$1 , (1<< 7 )  + 0x0 
	hw_rei


 

























	.align  5 

sys_enter_console:
	hw_mtpr 	$1 , (1<< 7 )  + 0x3 			 
					 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mfpr 	$2 , (1<< 7 )  + 0x11  		 

	lda	$2 , 0x100 ($2 ); hw_stq/p    $0 ,  (0x0  + 0x00)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x0 ; hw_stq/p    $0 ,  (0x0  + 0x08)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1 ; hw_stq/p    $0 ,  (0x0  + 0x10)($2 ); hw_stq/p    $3 ,  (0x0  + 0x18)($2 ); hw_stq/p    $4 ,  (0x0  + 0x20)($2 ); hw_stq/p    $5 ,  (0x0  + 0x28)($2 ); hw_stq/p    $6 ,  (0x0  + 0x30)($2 ); hw_stq/p    $7 ,  (0x0  + 0x38)($2 ); hw_stq/p    $8 ,  (0x0  + 0x40)($2 ); hw_stq/p    $9 ,  (0x0  + 0x48)($2 ); hw_stq/p    $10 , (0x0  + 0x50)($2 ); hw_stq/p    $11 , (0x0  + 0x58)($2 ); hw_stq/p    $12 , (0x0  + 0x60)($2 ); hw_stq/p    $13 , (0x0  + 0x68)($2 ); hw_stq/p    $14 , (0x0  + 0x70)($2 ); hw_stq/p    $15 , (0x0  + 0x78)($2 ); hw_stq/p    $16 , (0x0  + 0x80)($2 ); hw_stq/p    $17 , (0x0  + 0x88)($2 ); hw_stq/p    $18 , (0x0  + 0x90)($2 ); hw_stq/p    $19 , (0x0  + 0x98)($2 ); hw_stq/p    $20 , (0x0  + 0xA0)($2 ); hw_stq/p    $21 , (0x0  + 0xA8)($2 ); hw_stq/p    $22 , (0x0  + 0xB0)($2 ); hw_stq/p    $23 , (0x0  + 0xB8)($2 ); hw_stq/p    $24 , (0x0  + 0xC0)($2 ); hw_stq/p    $25 , (0x0  + 0xC8)($2 ); hw_stq/p    $26 , (0x0  + 0xD0)($2 ); hw_stq/p    $27 , (0x0  + 0xD8)($2 ); hw_stq/p    $28 , (0x0  + 0xE0)($2 ); hw_stq/p    $29 , (0x0  + 0xE8)($2 ); hw_stq/p    $30 , (0x0  + 0xF0)($2 ); hw_stq/p    $31 , (0x0  + 0xF8)($2 ) ; hw_mfpr     $0 , (1<< 7 )  + 0x0 ; hw_stq/p    $0 , (0x200  + 0x00)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1 ; hw_stq/p    $0 , (0x200  + 0x08)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x2 ; hw_stq/p    $0 , (0x200  + 0x10)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x3 ; hw_stq/p    $0 , (0x200  + 0x18)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x4 ; hw_stq/p    $0 , (0x200  + 0x20)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x5 ; hw_stq/p    $0 , (0x200  + 0x28)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x6 ; hw_stq/p    $0 , (0x200  + 0x30)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x7 ; hw_stq/p    $0 , (0x200  + 0x38)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x8 ; hw_stq/p    $0 , (0x200  + 0x40)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x9 ; hw_stq/p    $0 , (0x200  + 0x48)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0xA ; hw_stq/p    $0 , (0x200  + 0x50)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0xB ; hw_stq/p    $0 , (0x200  + 0x58)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0xC ; hw_stq/p    $0 , (0x200  + 0x60)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0xD ; hw_stq/p    $0 , (0x200  + 0x68)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0XE ; hw_stq/p    $0 , (0x200  + 0x70)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0xF ; hw_stq/p    $0 , (0x200  + 0x78)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x10 ; hw_stq/p    $0 , (0x200  + 0x80)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x11 ; hw_stq/p    $0 , (0x200  + 0x88)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x12 ; hw_stq/p    $0 , (0x200  + 0x90)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x13 ; hw_stq/p    $0 , (0x200  + 0x98)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x14 ; hw_stq/p    $0 , (0x200  + 0xA0)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x15 ; hw_stq/p    $0 , (0x200  + 0xA8)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x16 ; hw_stq/p    $0 , (0x200  + 0xB0)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x17 ; hw_stq/p    $0 , (0x200  + 0xB8)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x18 ; hw_stq/p    $0 , (0x200  + 0xC0)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x19 ; hw_stq/p    $0 , (0x200  + 0xC8)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1A ; hw_stq/p    $0 , (0x200  + 0xD0)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1B ; hw_stq/p    $0 , (0x200  + 0xD8)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1C ; hw_stq/p    $0 , (0x200  + 0xE0)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1D ; hw_stq/p    $0 , (0x200  + 0xE8)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1E ; hw_stq/p    $0 , (0x200  + 0xF0)($2 ); hw_mfpr     $0 , (1<< 7 )  + 0x1F ; hw_stq/p    $0 , (0x200  + 0xF8)($2 ) ; hw_mfpr     $0 , (1<< 5 )  + 0x4 ; hw_stq/p    $0 , 0x300 ($2 ); hw_mfpr     $0 , (1<< 5 )  + 0x9 ; hw_stq/p    $0 , 0x308 ($2 ); hw_mfpr     $0 , (1<< 5 )  + 0xB ; hw_stq/p    $0 , 0x310 ($2 ); hw_mfpr     $0 , (1<< 5 )  + 0x10 ; hw_stq/p    $0 , 0x318 ($2 ); hw_mfpr     $0 , (1<< 5 )  + 0xD ; hw_stq/p    $0 , 0x320 ($2 ); hw_mfpr     $0 , (1<< 5 )  + 0x2 ; hw_stq/p    $0 , 0x328 ($2 ); hw_mtpr 	$31 , (1<< 6 )  + 0x6 ; hw_mfpr 	$1 , (1<< 7 )  + 0x2 ; bis	$31 , 1, $4 ; sll	$4 , 42 , $4 ; bis	$1 , $4 , $4 ; hw_mtpr 	$4 , (1<< 7 )  + (1<< 5 )  + 0x2 ; hw_mfpr 	$3 , (1<< 7 )  + 0x1C  ; bis	$3 , 1, $4 ; hw_mtpr 	$4 , (1<< 7 )  + 0x1C  ; stt     $f0 ,  (0x100  + 0x00)($2 ); stt     $f1 ,  (0x100  + 0x08)($2 ); stt     $f2 ,  (0x100  + 0x10)($2 ); stt     $f3 ,  (0x100  + 0x18)($2 ); stt     $f4 ,  (0x100  + 0x20)($2 ); stt     $f5 ,  (0x100  + 0x28)($2 ); stt     $f6 ,  (0x100  + 0x30)($2 ); stt     $f7 ,  (0x100  + 0x38)($2 ); stt     $f8 ,  (0x100  + 0x40)($2 ); stt     $f9 ,  (0x100  + 0x48)($2 ); stt     $f10 , (0x100  + 0x50)($2 ); stt     $f11 , (0x100  + 0x58)($2 ); stt     $f12 , (0x100  + 0x60)($2 ); stt     $f13 , (0x100  + 0x68)($2 ); stt     $f14 , (0x100  + 0x70)($2 ); stt     $f15 , (0x100  + 0x78)($2 ); stt     $f16 , (0x100  + 0x80)($2 ); stt     $f17 , (0x100  + 0x88)($2 ); stt     $f18 , (0x100  + 0x90)($2 ); stt     $f19 , (0x100  + 0x98)($2 ); stt     $f20 , (0x100  + 0xA0)($2 ); stt     $f21 , (0x100  + 0xA8)($2 ); stt     $f22 , (0x100  + 0xB0)($2 ); stt     $f23 , (0x100  + 0xB8)($2 ); stt     $f24 , (0x100  + 0xC0)($2 ); stt     $f25 , (0x100  + 0xC8)($2 ); stt     $f26 , (0x100  + 0xD0)($2 ); stt     $f27 , (0x100  + 0xD8)($2 ); stt     $f28 , (0x100  + 0xE0)($2 ); stt     $f29 , (0x100  + 0xE8)($2 ); stt     $f30 , (0x100  + 0xF0)($2 ); stt     $f31 , (0x100  + 0xF8)($2 ); hw_mtpr 	$31 , (1<< 6 )  + 0x6 ; hw_mtpr 	$3 , (1<< 7 )  + 0x1C  ; hw_mtpr 	$1 , (1<< 7 )  + (1<< 5 )  + 0x2  ; hw_mtpr     $31 , 0 ; hw_mtpr     $31 , 0  			 
					 

	hw_mfpr 	$1 , (1<< 7 )  + 0x1D  		 
	hw_mfpr 	$2 , (1<< 7 )  + 0x1C  		 
	bis	$1 , 1, $1 		 
	bis	$2 , 1, $2 
	hw_mtpr 	$1 , (1<< 7 )  + 0x1D  		 
	hw_mtpr 	$2 , (1<< 7 )  + 0x1C  

	ldah	 $30  , (( 0x00FFE000 +0x8000) >> 16)($31 ); lda	 $30  , ( 0x00FFE000 &0xffff)( $30  ) 		 

	hw_mtpr 	$30 , (1<< 7 )  + 0x13                  
	hw_mtpr 	$31 , (1<< 5 )  + 0x9                  
	hw_mtpr 	$31 , (1<< 6 )  + 0x6              
	hw_mtpr 	$31 , (1<< 5 )  + 0x6 	         
	hw_mtpr 	$31 , (1<< 5 )  + 0x10                
	hw_mtpr 	$31 , (1<< 5 )  + 0x11 
	hw_mtpr 	$31 , (1<< 5 )  + 0x12 
	hw_mtpr 	$31 , (1<< 5 )  + 0xD 
	hw_mtpr 	$31 , (1<< 5 )  + 0xE 

	hw_mtpr     $31 , 0 				 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 

	br	$1 , 1f                   
	.long	0x210000 
1:	hw_ldl/p 	$2 , 0($1 )                
	hw_mtpr 	$2 , (1<< 5 )  + 0x4               
	hw_mfpr 	$1 , (1<< 7 )  + 0x3                   
	hw_mfpr 	$2 , (1<< 7 )  + 0x1 			 
	hw_rei                           

 

























	.align  5 
 





































	.align  3 
sys_scrub_mem:
	hw_mfpr 	$2 , (1<< 7 )  + 0x11  
	lda	$2 , 0x100 ($2 )
	hw_ldq/p 	$17 , 0x330 ($2 )	      
	lda	$16 , (1<< 1 ) ($31 )      
	bic	$17 , $16 , $16 		      
	bic     $4 , 31, $4                     

 











 



	br	$31 , sys_scrub_mem_fetch_00  

 








	.align  5 
sys_scrub_mem_fetch_00:
	br	$31 , sys_scrub_mem_fetch_10  
sys_scrub_mem_exec_00:
	hw_mtpr 	$16 , (1<< 6 )  + 0xE                    
	hw_mtpr     $31 , 0 				      
	hw_mtpr     $31 , 0 				      
	hw_mtpr     $31 , 0 				      
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	br	$31 , sys_scrub_mem_exec_10   

	.align  5 
sys_scrub_mem_fetch_10:
	br	$31 , sys_scrub_mem_fetch_20  
sys_scrub_mem_exec_10:
	hw_mtpr     $31 , 0 
sys_scrub_mem_load:
	hw_ldq/pa 	$16 , 0($4 )                     
	or	$16 , $31 , $16                   
	lda    $29  ,   0x12  ($31 ); sll    $29  , 28,  $29       
	hw_ldq/p 	$18 , 0x68 ($29 )                   
	br	$31 , sys_scrub_mem_exec_20   

	.align  5 
sys_scrub_mem_fetch_20:
	br	$31 , sys_scrub_mem_fetch_30   
sys_scrub_mem_exec_20:
	hw_stq/p 	$18 , 0x68 ($29 )                   
	lda	$29 , (1<< 7 )  | (1<< 2 )  | (1<< 12 ) ($31 )
	and	$18 , $29 , $29                     
	bne	$29 , sys_scrub_mem_leave
	br	$31 , sys_scrub_mem_exec_30   

 







	.align  5 
sys_scrub_mem_fetch_30:
	br	$31 , sys_scrub_mem_fetch_40  
sys_scrub_mem_exec_30:
sys_scrub_mem_store:
	hw_stq/pa 	$16 , 0($4 )                     
	hw_mtpr     $31 , 0 
	blbc	$16 , sys_scrub_mem_load        
	br	$31 , sys_scrub_mem_exec_40   

 







	.align  5 
sys_scrub_mem_fetch_40:
	br	$31 , sys_scrub_mem_fetch_50  
sys_scrub_mem_exec_40:
	addq	$4 , 9, $4                      
	and	$4 , 4, $16                      
	beq	$16 , sys_scrub_mem_load        
sys_scrub_mem_leave:
	hw_mtpr 	$17 , (1<< 6 )  + 0xE                    
	lda    $29  ,   0x12  ($31 ); sll    $29  , 28,  $29       
	br	$31 , sys_scrub_mem_exec_50   

 










	.align  5 
sys_scrub_mem_fetch_50:
	br	$31 , sys_scrub_mem_exec_00   
sys_scrub_mem_exec_50:
	hw_ldq/p 	$18 , 0x68 ($29 )                   
	hw_stq/p 	$18 , 0x68 ($29 )                   
	br	$31 , sys_scrub_mem_exec_60   
 








	.align  5 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
	hw_mtpr     $31 , 0 
 

      
	.align  5 

sys_scrub_mem_exec_60:
	br	$17 , 1f
	.long	pal_lockCell
1:      hw_ldl/p 	$17 , 0($17 )                
	hw_mfpr 	$16 , (1<< 5 )  + 0xB               
	addq	$16 , $17 , $16                
	hw_stl/pa 	$16 , 0($16 )                
pvc$osf30$5004.1:
	ret	$31 , ($1 )


	.align  5 
 



sys_reset_swppal:
	hw_mtpr     $31 , 0 
	br	$1 , sys_patch1		 
	.quad	0x0038383C3C3E3E3E 
sys_patch1:
	hw_ldq/p 	$2 , 0($1 )		 
	hw_mtpr 	$2 , (1<< 7 )  + 0x16  		 
pvc$osf71$5020.1:
	ret	$31 , ($0 )		 


	.align  5 

sys_reset:
	hw_mtpr     $31 , 0 
	br	$1 , sys_patch0		 
	.quad	0x0038383C3C3E3E3E 
sys_patch0:
	hw_ldq/p 	$2 , 0($1 )		 
	hw_mtpr 	$2 , (1<< 7 )  + 0x16  		 

 









 


	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x3  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x3  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 128  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x3  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 12  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x3  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x3  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( (3  | 4 )  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x3  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x4  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x4  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( (1   | 2   | 4  | 8 )  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x4  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x0F )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
 



	lda	$2 , 16($31 )			 
sys_reset_flush_com1:
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x5  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x5  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; hw_ldl/p 	 $1  , 0x00( $1  ); srl	 $1  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0x5  ) << (5 -4)))   >>(5 -4))&3)),  $1  ; zap	 $1  , 0xfe,  $1   			 
	blbc	$1 , sys_reset_com1_done		 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; hw_ldl/p 	 $1  , 0x00( $1  ); srl	 $1  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x3F8 + 0  ) << (5 -4)))   >>(5 -4))&3)),  $1  ; zap	 $1  , 0xfe,  $1   			 
	subq	$2 , 1, $2 			 
	bgt	$2 , sys_reset_flush_com1	 

sys_reset_com1_done:
	mb
 


	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x3  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x3  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 128  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x3  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 12  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x3  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x3  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( (3  | 4 )  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x3  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x4  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x4  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( (1   | 2   | 4  | 8 )  )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x4  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x0F )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 	 
 



	lda	$2 , 16($31 )			 
sys_reset_flush_com2:
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x5  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x5  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; hw_ldl/p 	 $1  , 0x00( $1  ); srl	 $1  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0x5  ) << (5 -4)))   >>(5 -4))&3)),  $1  ; zap	 $1  , 0xfe,  $1   			 
	blbc	$1 , sys_reset_com2_done		 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; hw_ldl/p 	 $1  , 0x00( $1  ); srl	 $1  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x2F8 + 0  ) << (5 -4)))   >>(5 -4))&3)),  $1  ; zap	 $1  , 0xfe,  $1   			 
	subq	$2 , 1, $2 			 
	bgt	$2 , sys_reset_flush_com2	 

sys_reset_com2_done:
	mb

 

















































































































































 


	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x11 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 0  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x08 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x02 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x01 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 

	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0xFF )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 

	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x11 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 0  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x00 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x04 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x01 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 

	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0xFF )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 1  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 

 


	ldah	   $1    , ((   (( 0x1A  <<(28-4)) | ((0x7FFFFFF & 0 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	   $1    , (   (( 0x1A  <<(28-4)) | ((0x7FFFFFF & 0 ) << (5 -4)))    &0xffff)(   $1    ) ; sll	  $1   , 4,   $1   ; hw_ldl/p 	  $1   , 0x00(  $1   ); srl	  $1   , (8*(( (( 0x1A  <<(28-4)) | ((0x7FFFFFF & 0 ) << (5 -4)))   >>(5 -4))&3)),   $1   ; zap	  $1   , 0xfe,   $1     

 


	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x20 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0xA0 + 0  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 0  ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 0  ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x20 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x20 + 0  ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 

 






	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x0A )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x26 )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 

 



	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x0B )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $3   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $3   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    &0xffff)(  $3   ) ; sll	 $3  , 4,  $3  ; hw_ldl/p 	 $3  , 0x00( $3  ); srl	 $3  , (8*(( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))   >>(5 -4))&3)),  $3  ; zap	 $3  , 0xfe,  $3   
	lda	$1 , 0x40($31 )		 
	bis	$3 , $1 , $3 		 

	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; lda	 $2  , ( 0x0B )($31 ); insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x70 ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 
	ldah	  $1   , ((   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    +0x8000) >> 16)($31 ); lda	  $1   , (   (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))    &0xffff)(  $1   ) ; sll	 $1  , 4,  $1  ; and	 $3  , 0xFF,  $2  ; insbl	 $2  , (( (( 0x1C  <<(28-4)) | ((0x7FFFFFF & 0x71 ) << (5 -4)))   >>(5 -4))&3),  $2  ; hw_stl/p 	 $2  , 0x00( $1  ); mb 

pvc$osf69$5104.1:
	ret	$31 , ($26 )		 

	.align  13 

pal_impure:

