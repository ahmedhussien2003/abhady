/*
 * dynamic_allocator.c
 *
 *  Created on: Sep 21, 2023
 *      Author: HP
 */
#include <inc/assert.h>
#include <inc/string.h>
#include "../inc/dynamic_allocator.h"


//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//

//=====================================================
// 1) GET BLOCK SIZE (including size of its meta data):
//=====================================================
__inline__ uint32 get_block_size(void* va)
{
	uint32 *curBlkMetaData = ((uint32 *)va - 1) ;
	return (*curBlkMetaData) & ~(0x1);
}

//===========================
// 2) GET BLOCK STATUS:
//===========================
__inline__ int8 is_free_block(void* va)
{
	uint32 *curBlkMetaData = ((uint32 *)va - 1) ;
	return (~(*curBlkMetaData) & 0x1) ;
}

//===========================
// 3) ALLOCATE BLOCK:
//===========================

void *alloc_block(uint32 size, int ALLOC_STRATEGY)
{
	void *va = NULL;
	switch (ALLOC_STRATEGY)
	{
	case DA_FF:
		va = alloc_block_FF(size);
		break;
	case DA_NF:
		va = alloc_block_NF(size);
		break;
	case DA_BF:
		va = alloc_block_BF(size);
		break;
	case DA_WF:
		va = alloc_block_WF(size);
		break;
	default:
		cprintf("Invalid allocation strategy\n");
		break;
	}
	return va;
}

//===========================
// 4) PRINT BLOCKS LIST:
//===========================

void print_blocks_list(struct MemBlock_LIST list)
{
	cprintf("=========================================\n");
	struct BlockElement* blk ;
	cprintf("\nDynAlloc Blocks List:\n");
	LIST_FOREACH(blk, &list)
	{
		cprintf("(%x  size: %d, isFree: %d)\n",(void *)blk, get_block_size(blk), is_free_block(blk)) ;
	}
	cprintf("=========================================\n");

}
//
////********************************************************************************//
////********************************************************************************//

//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//

bool is_initialized = 0;
//==================================
// [1] INITIALIZE DYNAMIC ALLOCATOR:
//==================================
void initialize_dynamic_allocator(uint32 daStart, uint32 initSizeOfAllocatedSpace)
{
 //==================================================================================
 //DON'T CHANGE THESE LINES==========================================================
 //==================================================================================
 {
  if (initSizeOfAllocatedSpace % 2 != 0) initSizeOfAllocatedSpace++; //ensure it's multiple of 2
  if (initSizeOfAllocatedSpace == 0)
   return ;
  is_initialized = 1;
 }
 //==================================================================================
 //==================================================================================

 //TODO: [PROJECT'24.MS1 - #04] [3] DYNAMIC ALLOCATOR - initialize_dynamic_allocator
 //COMMENT THE FOLLOWING LINE BEFORE START CODING
 //panic("initialize_dynamic_allocator is not implemented yet");
 //Your Code is Here...

 LIST_INIT(&freeBlocksList);

 uint32* initialize_Beg=((uint32*)(daStart));
 *initialize_Beg=1;
 uint32* initialize_End=((uint32*)(daStart+initSizeOfAllocatedSpace-sizeof(int)));
 *initialize_End=1;

 uint32* initialize_Header=((uint32*)(daStart+sizeof(int)));
 *initialize_Header=initSizeOfAllocatedSpace-(2*sizeof(int));
 uint32* initialize_Footer=((uint32*)(daStart+initSizeOfAllocatedSpace-(2*sizeof(int))));
 *initialize_Footer=initSizeOfAllocatedSpace-(2*sizeof(int));

 struct BlockElement* initialize_First_Block=((struct BlockElement*)(daStart+(2*sizeof(int))));

 LIST_INSERT_HEAD(&freeBlocksList,initialize_First_Block);

}
//==================================
// [2] SET BLOCK HEADER & FOOTER:
//==================================
void set_block_data(void* va, uint32 totalSize, bool isAllocated)
{
	//TODO: [PROJECT'24.MS1 - #05] [3] DYNAMIC ALLOCATOR - set_block_data
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("set_block_data is not implemented yet");
	//Your Code is Here...
	uint32 set_Header_Footer_Data = totalSize | isAllocated;

	uint32* set_Footer = (uint32*)((char*) va + totalSize - 2*sizeof(uint32));
	*set_Footer = set_Header_Footer_Data;

	uint32* set_Header = (uint32*)((char*) va - sizeof(uint32));
	*set_Header = set_Header_Footer_Data;
//	cprintf("0.1 Header: %d \n",*set_Header);
//	cprintf("0.2 Footer: %d \n",*set_Footer);

}


//=========================================
// [3] ALLOCATE BLOCK BY FIRST FIT:
//=========================================
void *alloc_block_FF(uint32 size)
{
	//==================================================================================
	//DON'T CHANGE THESE LINES==========================================================
	//==================================================================================
	{
		if (size % 2 != 0) size++;	//ensure that the size is even (to use LSB as allocation flag)
		if (size < DYN_ALLOC_MIN_BLOCK_SIZE)
			size = DYN_ALLOC_MIN_BLOCK_SIZE ;
		if (!is_initialized)
		{
			uint32 required_size = size + 2*sizeof(int) /*header & footer*/ + 2*sizeof(int) /*da begin & end*/ ;
			uint32 da_start = (uint32)sbrk(ROUNDUP(required_size, PAGE_SIZE)/PAGE_SIZE);
			uint32 da_break = (uint32)sbrk(0);
			initialize_dynamic_allocator(da_start, da_break - da_start);
		}
	}
	//==================================================================================
	//==================================================================================

	//TODO: [PROJECT'24.MS1 - #06] [3] DYNAMIC ALLOCATOR - alloc_block_FF
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("alloc_block_FF is not implemented yet");
	//Your Code is Here...
	if(size==0){
		return NULL;
	}
	uint32 total_size_with_H_F = size + 2 * sizeof(uint32);
	bool isAllocate=0;
	struct BlockElement* blk ;

	LIST_FOREACH(blk, &freeBlocksList)
	{
		uint32 blk_size = get_block_size(blk);

		if ((blk_size >= total_size_with_H_F) && is_free_block(blk)) {

			if (blk_size > total_size_with_H_F + 16) {
			    uint32 remaining_size = blk_size-total_size_with_H_F;

			    struct BlockElement* new_block = (struct BlockElement*)((char*)blk + total_size_with_H_F);
			    set_block_data(new_block, remaining_size, 0);
			    LIST_INSERT_AFTER(&freeBlocksList, blk, new_block);
			    LIST_REMOVE(&freeBlocksList,blk);
			    set_block_data(blk, total_size_with_H_F, 1);
			}//Second if
			else{
				LIST_REMOVE(&freeBlocksList,blk);
				set_block_data(blk, blk_size, 1);
			}
			isAllocate=1;
			break;
		}//First if

	}//LIST_FOREACH
	if(!isAllocate)
	{
		blk = sbrk(total_size_with_H_F);

		if (blk == (void *)-1) {
			return NULL;
		}
		set_block_data(blk, total_size_with_H_F, 1);
	}

//	cprintf("free list is \n");
//	print_blocks_list(freeBlocksList);

	return blk;

}
//=========================================
// [4] ALLOCATE BLOCK BY BEST FIT:
//=========================================
void *alloc_block_BF(uint32 size)
{
	//TODO: [PROJECT'24.MS1 - BONUS] [3] DYNAMIC ALLOCATOR - alloc_block_BF
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("alloc_block_BF is not implemented yet");
	//Your Code is Here...

//	struct MemBlock_LIST copyFreeBlocksList;
//	LIST_INIT(&copyFreeBlocksList);
//	struct BlockElement *tmp;
//	LIST_FOREACH(tmp,&freeBlocksList){
//	     struct BlockElement newElem = *tmp;
//
//		LIST_INSERT_TAIL(&copyFreeBlocksList, newElem);
//	}


	struct MemBlock_LIST sortedFreeBlocksList;
	LIST_INIT(&sortedFreeBlocksList);

	    // Traverse the original list, removing elements and inserting them into sortedList
	    while (!LIST_EMPTY(&freeBlocksList)) {
	    	struct BlockElement *elem = LIST_FIRST(&freeBlocksList);
	        LIST_REMOVE(&freeBlocksList, elem);

	        // Find correct position in sortedList
	        struct BlockElement *current = LIST_FIRST(&sortedFreeBlocksList);
	        while (current != NULL && get_block_size(elem) >= get_block_size(current)) {
	            current = LIST_NEXT(current);
	        }

	        // Insert element into sortedList at found position
	        if (current == NULL) {
	            // Insert at the end if no larger element is found
	            LIST_INSERT_TAIL(&sortedFreeBlocksList, elem);
	        } else {
	            // Insert before the found element
	            LIST_INSERT_BEFORE(&sortedFreeBlocksList, current, elem);
	        }
	    }
//	    cprintf("free list is \n");
//	    print_blocks_list(freeBlocksList);
//
//	    cprintf("\n \n \n sorted List is \n");
//	    print_blocks_list(sortedFreeBlocksList);
	    //return NULL;
	    if(size==0){
	    	return NULL;
	    }
	    if (size % 2 != 0) size++;
	    uint32 total_size_with_H_F = size + 2 * sizeof(uint32);
	    	bool isAllocate=0;
	    	struct BlockElement* blk ;

	    	LIST_FOREACH(blk, &sortedFreeBlocksList)
	    	{
	    		uint32 blk_size = get_block_size(blk);

	    		if ((blk_size >= total_size_with_H_F)) {

	    			if (blk_size > total_size_with_H_F + 16) {
	    			    uint32 remaining_size = blk_size-total_size_with_H_F;

	    			    struct BlockElement* new_block = (struct BlockElement*)((char*)blk + total_size_with_H_F);
	    			    set_block_data(new_block, remaining_size, 0);
	    			    LIST_REMOVE(&sortedFreeBlocksList,blk);
	    			    //LIST_INSERT_TAIL(&freeBlocksList, new_block);
	    			    LIST_INSERT_TAIL(&sortedFreeBlocksList, new_block);

	    			    set_block_data(blk, total_size_with_H_F, 1);
	    			}//Second if
	    			else{
	    				LIST_REMOVE(&sortedFreeBlocksList,blk);
//	    			    LIST_REMOVE(&freeBlocksList,blk);

	    				set_block_data(blk, blk_size, 1);
	    			}
	    			isAllocate=1;
	    			break;
	    		}//First if

	    	}//LIST_FOREACH

	    	while (!LIST_EMPTY(&sortedFreeBlocksList)) {
	    		struct BlockElement *elem = LIST_FIRST(&sortedFreeBlocksList);
	    		LIST_REMOVE(&sortedFreeBlocksList, elem);

	    		if(LIST_EMPTY(&freeBlocksList)){
	    			LIST_INSERT_TAIL(&freeBlocksList, elem);
	    		}
	    		else{
	    			bool is_insert=0;
	    			struct BlockElement* blk1 ;
	    			LIST_FOREACH(blk1, &freeBlocksList)
	    			{
	    				if((char*) elem<(char*) blk1){
	    					LIST_INSERT_BEFORE(&freeBlocksList, blk1, elem);
	    					is_insert=1;
	    					break;
	    				}
	    			}//LIST_FOREACH
	    			if(!is_insert){
	    				LIST_INSERT_TAIL(&freeBlocksList,elem);
	    			}
	    		}//else

	    	}
	    	if(!isAllocate)
	    	{
	    		blk = sbrk(total_size_with_H_F);

	    		if (blk == (void *)-1) {
	    			return NULL;
	    		}
	    		set_block_data(blk, total_size_with_H_F, 1);
	    	}

	    	return blk;

}

//===================================================
// [5] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
	//TODO: [PROJECT'24.MS1 - #07] [3] DYNAMIC ALLOCATOR - free_block
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("free_block is not implemented yet");
	//Your Code is Here...
	if(va==NULL){
		return;
	}
	uint32 va_size = get_block_size((struct BlockElement*) va);
	uint32 *the_next_block_after_va= (uint32*)((char*) va +va_size);

	uint32 *the_footer_of_last_block_before_va=(uint32*)((char*) va -2*sizeof(uint32));
	uint32 *the_last_block_before_va= (uint32*)((char*) va -(*the_footer_of_last_block_before_va& ~1));

	struct BlockElement* the_brev_block = (struct BlockElement*)the_last_block_before_va;
	struct BlockElement* the_next_block = (struct BlockElement*)the_next_block_after_va;

//	cprintf("size of last block is: %d \n",(*the_footer_of_last_block_before_va& ~1));
//	cprintf("(the_last_block_before_free \n size: %d, isFree: %d)\n", get_block_size((struct BlockElement*)the_last_block_before_va), is_free_block((struct BlockElement*)the_last_block_before_va)) ;
//	cprintf("(the_next_block_after_free \n size: %d, isFree: %d)\n", get_block_size((struct BlockElement*)the_next_block_after_va), is_free_block((struct BlockElement*)the_next_block_after_va)) ;


	if(is_free_block(the_brev_block)&&is_free_block(the_next_block)){
		uint32 last_block_size = get_block_size(the_brev_block);
		uint32 next_block_size = get_block_size(the_next_block);
		uint32 total_blocks_size = last_block_size+va_size+next_block_size;
		LIST_REMOVE(&freeBlocksList,the_brev_block);
		LIST_REMOVE(&freeBlocksList,the_next_block);
		set_block_data(the_brev_block, total_blocks_size, 0);
		if(LIST_EMPTY(&freeBlocksList)){
			LIST_INSERT_TAIL(&freeBlocksList, the_brev_block);
		}
		else{
			bool is_insert=0;
			struct BlockElement* blk ;
			LIST_FOREACH(blk, &freeBlocksList){
				if((char*) the_brev_block<(char*) blk){
					LIST_INSERT_BEFORE(&freeBlocksList, blk, the_brev_block);
					is_insert=1;
					break;
				}
			}//LIST_FOREACH
			if(!is_insert){
				LIST_INSERT_TAIL(&freeBlocksList,the_brev_block);
			}
		}//else
	}
	else if(is_free_block(the_brev_block)){
		uint32 last_block_size = get_block_size(the_brev_block);
		uint32 total_blocks_size = last_block_size+va_size;
		LIST_REMOVE(&freeBlocksList,the_brev_block);
		set_block_data(the_brev_block, total_blocks_size, 0);

		if(LIST_EMPTY(&freeBlocksList)){
			LIST_INSERT_TAIL(&freeBlocksList, the_brev_block);
		}
		else{
			bool is_insert=0;
			struct BlockElement* blk ;
			LIST_FOREACH(blk, &freeBlocksList){
				if((char*) the_brev_block<(char*) blk){
					LIST_INSERT_BEFORE(&freeBlocksList, blk, the_brev_block);
					is_insert=1;
					break;
				}
			}//LIST_FOREACH
			if(!is_insert){
				LIST_INSERT_TAIL(&freeBlocksList,the_brev_block);
			}
		}//else
	}
	else if(is_free_block(the_next_block)){
		uint32 next_block_size = get_block_size(the_next_block);
		uint32 total_blocks_size = va_size+next_block_size;
		LIST_REMOVE(&freeBlocksList,the_next_block);
		set_block_data((struct BlockElement*)va, total_blocks_size, 0);
		if(LIST_EMPTY(&freeBlocksList)){
			LIST_INSERT_TAIL(&freeBlocksList, (struct BlockElement*)va);
		}
		else{
			bool is_insert=0;
			struct BlockElement* blk ;
			LIST_FOREACH(blk, &freeBlocksList){
				if((char*)va<(char*) blk){
					LIST_INSERT_BEFORE(&freeBlocksList, blk, (struct BlockElement*)va);
					is_insert=1;
					break;
				}
			}//LIST_FOREACH
			if(!is_insert){
				LIST_INSERT_TAIL(&freeBlocksList,(struct BlockElement*)va);
			}
		}//else
	}
	else{
		set_block_data((struct BlockElement*)va,va_size , 0);

		if(LIST_EMPTY(&freeBlocksList)){
			LIST_INSERT_TAIL(&freeBlocksList, (struct BlockElement*)va);
		}
		else{
			bool is_insert=0;
			struct BlockElement* blk ;
			LIST_FOREACH(blk, &freeBlocksList)
			{
				if((char*) va<(char*) blk){
					LIST_INSERT_BEFORE(&freeBlocksList, blk, (struct BlockElement*)va);
					is_insert=1;
					break;
				}
			}//LIST_FOREACH
			if(!is_insert){
				LIST_INSERT_TAIL(&freeBlocksList,(struct BlockElement*)va);
			}
		}//else

	}
	return;


}

//=========================================
// [6] REALLOCATE BLOCK BY FIRST FIT:
//=========================================
void *realloc_block_FF(void* va, uint32 new_size)
{
	//TODO: [PROJECT'24.MS1 - #08] [3] DYNAMIC ALLOCATOR - realloc_block_FF
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("realloc_block_FF is not implemented yet");
	//Your Code is Here...
	if(new_size == 0){//realloc_block_FF(va, 0) & realloc_block_FF(NULL, 0)
		//cprintf("--------------------(0.1)-------------------\n");
		if(va!=NULL){
			free_block(va);
		}
		return NULL;
	}
	if(va == NULL && new_size != 0){//realloc_block_FF(NULL, n)
		// //cprintf("--------------------(0.2)-------------------\n");

		return alloc_block_FF(new_size);
	}
    if (new_size % 2 != 0) new_size++;
	new_size+=2*sizeof(uint32);

	uint32 va_size = get_block_size((struct BlockElement*) va);

	struct BlockElement va_block = *(struct BlockElement*)va;

	uint32 *the_next_block_after_va= (uint32*)((char*) va +va_size);

	uint32 *the_footer_of_last_block_before_va=(uint32*)((char*) va -2*sizeof(uint32));
	uint32 *the_last_block_before_va= (uint32*)((char*) va -(*the_footer_of_last_block_before_va& ~1));

	struct BlockElement* the_brev_block = (struct BlockElement*)the_last_block_before_va;
	struct BlockElement* the_next_block = (struct BlockElement*)the_next_block_after_va;

	if(va_size > new_size){
		//cprintf("--------------------(1)-------------------\n");
		if(va_size-new_size>=16 || is_free_block(the_next_block)){
			//cprintf("--------------------(1.1)-------------------\n");
			uint32 remaining_size = va_size-new_size;

			struct BlockElement* new_block = (struct BlockElement*)((char*)va + new_size);
			if(is_free_block(the_next_block)){
				LIST_REMOVE(&freeBlocksList, the_next_block);
			}
			set_block_data(new_block, remaining_size, 0);
			if(LIST_EMPTY(&freeBlocksList)){
				LIST_INSERT_TAIL(&freeBlocksList, (struct BlockElement*)new_block);
				}
			else{
				bool is_insert=0;
				struct BlockElement* blk ;
				LIST_FOREACH(blk, &freeBlocksList)
				{
					if((char*) new_block<(char*) blk){
						LIST_INSERT_BEFORE(&freeBlocksList, blk, (struct BlockElement*)new_block);
						is_insert=1;
						break;
					}
				}//LIST_FOREACH
				if(!is_insert){
					LIST_INSERT_TAIL(&freeBlocksList,(struct BlockElement*)new_block);
				}
			}//else
			set_block_data(va, new_size, 1);
			return va;
		}
		else{
			//cprintf("--------------------(1.2)-------------------\n");
			return va;
		}
	}
	else if(va_size < new_size){
		//cprintf("--------------------(2)-------------------\n");
		if(is_free_block(the_next_block)&&is_free_block(the_brev_block)){
			//cprintf("--------------------(2.1)-------------------\n");
			uint32 last_block_size = get_block_size(the_brev_block);
			uint32 next_block_size = get_block_size(the_next_block);
			uint32 total_blocks_size = last_block_size+va_size+next_block_size;
			if(total_blocks_size >= new_size){
				free_block(va);
				LIST_REMOVE(&freeBlocksList, (struct BlockElement*)the_brev_block);
				if(total_blocks_size - new_size>=16){
					uint32 remaining_size =total_blocks_size - new_size;
					struct BlockElement* new_block = (struct BlockElement*)((char*)the_brev_block + new_size);

					set_block_data(new_block, remaining_size, 0);
					if(LIST_EMPTY(&freeBlocksList)){
						LIST_INSERT_TAIL(&freeBlocksList, (struct BlockElement*)new_block);
					}
					else{
						bool is_insert=0;
						struct BlockElement* blk ;
						LIST_FOREACH(blk, &freeBlocksList){
							if((char*) new_block<(char*) blk){
								LIST_INSERT_BEFORE(&freeBlocksList, blk, (struct BlockElement*)new_block);
								is_insert=1;
								break;
							}
						}//LIST_FOREACH
						if(!is_insert){
							LIST_INSERT_TAIL(&freeBlocksList,(struct BlockElement*)new_block);
						}
					}//else
					set_block_data(the_brev_block, new_size, 1);
				}
				else{
					set_block_data(the_brev_block, total_blocks_size, 1);
				}
				*the_brev_block =va_block;
				return the_brev_block ;
			}
		}

		else if(is_free_block(the_next_block)){
			//cprintf("--------------------(2.2)-------------------\n");
			uint32 next_block_size = get_block_size(the_next_block);
			uint32 total_blocks_size = va_size+next_block_size;
			if(total_blocks_size >= new_size){
				free_block(va);
				LIST_REMOVE(&freeBlocksList, (struct BlockElement*)va);
				if(total_blocks_size - new_size>=16){
					uint32 remaining_size =total_blocks_size - new_size;
					struct BlockElement* new_block = (struct BlockElement*)((char*)va + new_size);

					set_block_data(new_block, remaining_size, 0);
					if(LIST_EMPTY(&freeBlocksList)){
						LIST_INSERT_TAIL(&freeBlocksList, (struct BlockElement*)new_block);
					}
					else{
						bool is_insert=0;
						struct BlockElement* blk ;
						LIST_FOREACH(blk, &freeBlocksList){
							if((char*) new_block<(char*) blk){
								LIST_INSERT_BEFORE(&freeBlocksList, blk, (struct BlockElement*)new_block);
								is_insert=1;
								break;
							}
						}//LIST_FOREACH
						if(!is_insert){
							LIST_INSERT_TAIL(&freeBlocksList,(struct BlockElement*)new_block);
						}
					}//else
					set_block_data(va, new_size, 1);
				}
				else{
					set_block_data(va, total_blocks_size, 1);
				}
				*(struct BlockElement*)va =va_block;
				return va;
			}
		}
		else if(is_free_block(the_brev_block)){
			//cprintf("--------------------(2.3)-------------------\n");
			uint32 last_block_size = get_block_size(the_brev_block);
			uint32 total_blocks_size = last_block_size+va_size;
			if(total_blocks_size >= new_size){
				free_block(va);
				LIST_REMOVE(&freeBlocksList, (struct BlockElement*)the_brev_block);
				if(total_blocks_size - new_size>=16){
					uint32 remaining_size =total_blocks_size - new_size;
					struct BlockElement* new_block = (struct BlockElement*)((char*)the_brev_block + new_size);

					set_block_data(new_block, remaining_size, 0);
					if(LIST_EMPTY(&freeBlocksList)){
						LIST_INSERT_TAIL(&freeBlocksList, (struct BlockElement*)new_block);
					}
					else{
						bool is_insert=0;
						struct BlockElement* blk ;
						LIST_FOREACH(blk, &freeBlocksList){
							if((char*) new_block<(char*) blk){
								LIST_INSERT_BEFORE(&freeBlocksList, blk, (struct BlockElement*)new_block);
								is_insert=1;
								break;
							}
						}//LIST_FOREACH
						if(!is_insert){
							LIST_INSERT_TAIL(&freeBlocksList,(struct BlockElement*)new_block);
						}
					}//else
					set_block_data(the_brev_block, new_size, 1);
				}
				else{
					set_block_data(the_brev_block, total_blocks_size, 1);
				}
				*the_brev_block =va_block;
				return the_brev_block ;
			}
		}
		else{
			//cprintf("--------------------(2.4)-------------------\n");
			free_block(va);
			va =alloc_block_FF(new_size-2*sizeof(uint32));
			*(struct BlockElement*)va =va_block;
			return va;
		}
	}
	else{
		//cprintf("--------------------(3)-------------------\n");
		return va;
	}
	va = sbrk(new_size);

	if (va == (void *)-1) {
		return NULL;
	}
	set_block_data(va, new_size, 1);
	*(struct BlockElement*)va =va_block;
	return va;
}

/*********************************************************************************************/
/*********************************************************************************************/
/*********************************************************************************************/
//=========================================
// [7] ALLOCATE BLOCK BY WORST FIT:
//=========================================
void *alloc_block_WF(uint32 size)
{
	panic("alloc_block_WF is not implemented yet");
	return NULL;
}

//=========================================
// [8] ALLOCATE BLOCK BY NEXT FIT:
//=========================================
void *alloc_block_NF(uint32 size)
{
	panic("alloc_block_NF is not implemented yet");
	return NULL;
}
