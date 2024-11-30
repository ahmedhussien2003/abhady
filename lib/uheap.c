#include <inc/lib.h>


struct UserHeapPageElement pages_status[NUM_OF_UHEAP_PAGES];

//int findFreePagesOfPagesStatusArr(int numOfPages){
//    for (uint32 i = 0; i < NUM_OF_UHEAP_PAGES; i++) {
//    	if(pages_status[i].freePage && (int)pages_status[i].numOfNextFreePages > 0){
//
//    		if((int)pages_status[i].numOfNextFreePages >= numOfPages){
//
//    			return i;
//    		}
//    		else{
//    			i = i + pages_status[i].numOfNextFreePages -1 ;
//    		}
//    	}
//    }
//    return -1; //not found any free pages = numOfPages
//}

void showPagesStatusArr(){
	int lastPage=0;
	for (uint32 i = 0; i < (USER_HEAP_MAX - myEnv->uheap_limit - PAGE_SIZE)/ PAGE_SIZE; i++) {
		int r = myEnv->uheap_limit + PAGE_SIZE + (i * PAGE_SIZE);

		if(pages_status[i].isAllocatePage && lastPage==0){
			cprintf("%d - %x  isAllocatePage: %d      numOfAllocatePages: %d \n",i,r,pages_status[i].isAllocatePage,pages_status[i].numOfAllocatePages);
		}
		else if(!pages_status[i].isAllocatePage && lastPage==1){
			cprintf("%d - %x  isAllocatePage: %d      numOfAllocatePages: %d \n",i,r,pages_status[i].isAllocatePage,pages_status[i].numOfAllocatePages);
		}
		lastPage=pages_status[i].isAllocatePage;

	}
}

//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//

//=============================================
// [1] CHANGE THE BREAK LIMIT OF THE USER HEAP:
//=============================================
/*2023*/
void* sbrk(int increment)
{
	return (void*) sys_sbrk(increment);
}

//=================================
// [2] ALLOCATE SPACE IN USER HEAP:
//=================================
void* malloc(uint32 size)
{
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	if (size == 0) return NULL ;
	//==============================================================
	//TODO: [PROJECT'24.MS2 - #12] [3] USER HEAP [USER SIDE] - malloc()
	// Write your code here, remove the panic and write your code
	//panic("malloc() is not implemented yet...!!");
	//return NULL;
	//Use sys_isUHeapPlacementStrategyFIRSTFIT() and	sys_isUHeapPlacementStrategyBESTFIT()
	//to check the current strategy

//	 // Initialize dynamic array
//	if(!isInitialize){
//		for (uint32 i = 0; i < NUM_OF_UHEAP_PAGES; i++) {
//			pages_status[i].freePage = 1;
//			pages_status[i].numOfNextFreePages = ((NUM_OF_UHEAP_PAGES - sys_get_user_limit() - PAGE_SIZE)/ PAGE_SIZE) - i;
//			pages_status[i].numOfAllocatePages = 0;
//
//		}
//		isInitialize=1;
//	}

	 if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) {
//		 cprintf("----------------(1)------------------\n");
	 		 void *addr = NULL;
	 		 if(sys_isUHeapPlacementStrategyFIRSTFIT()){
//	 			 cprintf("----------------(1.1)------------------\n");
	 		     addr = alloc_block(size, DA_FF);
	 		 }
	 		 else if(sys_isUHeapPlacementStrategyBESTFIT()){
//	 			 cprintf("----------------(1.2)------------------\n");
	 		     addr = alloc_block(size, DA_BF);
	 		 }

// 			 cprintf("----------------(1.3)------------------\n");
	 	     return addr;
	 	 }
	 else{
//		 cprintf("----------------(2)------------------\n");

	     unsigned int wanted_size = ROUNDUP(size, PAGE_SIZE);
	     uint32 start = myEnv->uheap_limit + PAGE_SIZE;

	     if(sys_isUHeapPlacementStrategyFIRSTFIT()){// use strategy FIRSTFIT
//			 cprintf("----------------(2....)------------------\n");


    		 uint32 num_of_pages = 0;
    		 int start_page ;
    		 for(start_page = start ; start_page < USER_HEAP_MAX ; start_page += PAGE_SIZE){
    			 if(pages_status[(start_page - start)/PAGE_SIZE].isAllocatePage == 0){
//    				 cprintf("----------------(2.1)------------------\n");
    				 num_of_pages++;
        			 if(num_of_pages >= wanted_size/PAGE_SIZE){
//        				 cprintf("----------------(2.3)------------------\n");
//        				 cprintf("wanted_size = %d \n",wanted_size/PAGE_SIZE);
//        				 cprintf("wanted_size = %x \n",wanted_size);
//
//        				 cprintf("num_of_pages = %d \n",num_of_pages);
//        				 cprintf("num_of_pages = %x \n",num_of_pages*PAGE_SIZE);

        				 break;
        			 }
//        			 if(pages_status[(start_page - start)/PAGE_SIZE+1].isAllocatePage == 1){
//         				cprintf("num_of_pages = %d \n",num_of_pages);
//        			 }
    			 }
    			 else{
//    				 cprintf("----------------(2.2)------------------\n");
    				 num_of_pages = 0;
    			 }
    		 }
    		 if(num_of_pages == 0 || ((int)(wanted_size/PAGE_SIZE) > (int)num_of_pages) )
    			 return NULL;//not found any space

    		 uint32 startAddressToAllocate = start_page - (num_of_pages * PAGE_SIZE) + PAGE_SIZE;

//			cprintf("---------------------------------------------------\n");
//			cprintf("wanted_size = %d \n",wanted_size/PAGE_SIZE);
//			cprintf("start_vs = %d \n",(startAddressToAllocate-start)/PAGE_SIZE);
//			cprintf("numofpages allocated = %d \n",num_of_pages);
//			cprintf("---------------------------------------------------\n");

		     // mark in array
		     for ( unsigned int i = (startAddressToAllocate-start)/PAGE_SIZE ; i < ((startAddressToAllocate-start)/PAGE_SIZE) + num_of_pages ; i++) {

//				 cprintf("----------------(2.5)------------------\n");

		    	 pages_status[i].isAllocatePage=1;
		    	 if(i == (startAddressToAllocate-start)/PAGE_SIZE){
		    		 pages_status[i].numOfAllocatePages = num_of_pages;
		    	 }
		    	 else{
		    		 pages_status[i].numOfAllocatePages=-1;
		    	 }

		     }
//			 cprintf("----------------(2.6)------------------\n");

//			 cprintf("USER_HEAP_START = %x \n",USER_HEAP_START);
//			 cprintf("start = %x \n",start);
//			 cprintf("start_page = %x \n",start_page);
//			 cprintf("startAddressToAllocate = %x \n",startAddressToAllocate);
//			 cprintf("USER_HEAP_MAX = %x \n",USER_HEAP_MAX);

    		 sys_allocate_user_mem(startAddressToAllocate,wanted_size);
//			 cprintf("----------------(2.7)------------------\n");

    		 return (void*) startAddressToAllocate;
	     }
	 }
	 return NULL;
}

//=================================
// [3] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
	//TODO: [PROJECT'24.MS2 - #14] [3] USER HEAP [USER SIDE] - free()
	// Write your code here, remove the panic and write your code
//	panic("free() is not implemented yet...!!");

	if((uint32)virtual_address >= USER_HEAP_MAX || (uint32)virtual_address < USER_HEAP_START)
		panic("This address isn't accessed in free()");

	if( (myEnv->uheap_start <= (uint32)virtual_address) && ((uint32)virtual_address < myEnv->uheap_break) )
	{
		return free_block(virtual_address);
	}
	else if(((uint32)virtual_address >= (myEnv->uheap_limit + PAGE_SIZE)) && ((uint32)virtual_address <= KERNEL_HEAP_MAX)){

		int start_vs = ((int)virtual_address - myEnv->uheap_limit - PAGE_SIZE) / PAGE_SIZE;
		int numofpages = pages_status[start_vs].numOfAllocatePages;
		if(numofpages == -1){
			panic("this address not allocated from here");
		}

//		cprintf("---------------------------------------------------\n");
//
//		cprintf("start_vs = %d \n",start_vs);
//		cprintf("numofpages will free = %d \n",numofpages);
//		cprintf("---------------------------------------------------\n");


	     // mark in array
	     for ( unsigned int i = start_vs ; i < start_vs + numofpages ; i++) {
	    	 pages_status[i].isAllocatePage = 0;
    		 pages_status[i].numOfAllocatePages = 0;
	     }

		sys_free_user_mem((uint32)virtual_address,numofpages*PAGE_SIZE);
		return;
	}
	else
	  panic("invalid address");
}


//=================================
// [4] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{

	if (size == 0) return NULL ;
	//==============================================================
	//TODO: [PROJECT'24.MS2 - #18] [4] SHARED MEMORY [USER SIDE] - smalloc()
	// Write your code here, remove the panic and write your code
	//panic("smalloc() is not implemented yet...!!");
	//return NULL;
    unsigned int wanted_size = ROUNDUP(size, PAGE_SIZE);
    uint32 start = myEnv->uheap_limit + PAGE_SIZE;
	uint32 num_of_pages = 0;
	int start_page ;
	for(start_page = start ; start_page < USER_HEAP_MAX ; start_page += PAGE_SIZE){
	 if(pages_status[(start_page - start)/PAGE_SIZE].isAllocatePage == 0){
		 num_of_pages++;
		 if(num_of_pages >= wanted_size/PAGE_SIZE){
			 break;
		 }
	 }
	 else{
		 num_of_pages = 0;
	 }
	}
	if(num_of_pages == 0 || ((int)(wanted_size/PAGE_SIZE) > (int)num_of_pages) )
	 return NULL;//not found any space

	uint32 startAddressToAllocate = start_page - (num_of_pages * PAGE_SIZE) + PAGE_SIZE;

	// mark in array
	for ( unsigned int i = (startAddressToAllocate-start)/PAGE_SIZE ; i < ((startAddressToAllocate-start)/PAGE_SIZE) + num_of_pages ; i++) {

	pages_status[i].isAllocatePage=1;
	if(i == (startAddressToAllocate-start)/PAGE_SIZE){
	 pages_status[i].numOfAllocatePages = num_of_pages;
	}
	else{
	 pages_status[i].numOfAllocatePages=-1;
	}
	}
//	cprintf("----------------(1 smalloc)----------------\n");

	 int ret = sys_createSharedObject(sharedVarName,wanted_size,isWritable,(void*)startAddressToAllocate);

	 if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE )
		 return NULL;
//	cprintf("----------------(2 smalloc)----------------\n");

	 return (void*) startAddressToAllocate;
}


//========================================
// [5] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
	//TODO: [PROJECT'24.MS2 - #20] [4] SHARED MEMORY [USER SIDE] - sget()
	// Write your code here, remove the panic and write your code
	//panic("sget() is not implemented yet...!!");
	int shsize=	sys_getSizeOfSharedObject(ownerEnvID, sharedVarName);
	if(shsize<=0){
		return NULL;
	}

    unsigned int wanted_size = ROUNDUP(shsize, PAGE_SIZE);
    uint32 start = myEnv->uheap_limit + PAGE_SIZE;
	uint32 num_of_pages = 0;
	int start_page ;
	for(start_page = start ; start_page < USER_HEAP_MAX ; start_page += PAGE_SIZE){
	 if(pages_status[(start_page - start)/PAGE_SIZE].isAllocatePage == 0){
		 num_of_pages++;
		 if(num_of_pages >= wanted_size/PAGE_SIZE){
			 break;
		 }
	 }
	 else{
		 num_of_pages = 0;
	 }
	}
	if(num_of_pages == 0 || ((int)(wanted_size/PAGE_SIZE) > (int)num_of_pages) )
	 return NULL;//not found any space

	uint32 startAddressToAllocate = start_page - (num_of_pages * PAGE_SIZE) + PAGE_SIZE;

	// mark in array
	for ( unsigned int i = (startAddressToAllocate-start)/PAGE_SIZE ; i < ((startAddressToAllocate-start)/PAGE_SIZE) + num_of_pages ; i++) {

	pages_status[i].isAllocatePage=1;
	if(i == (startAddressToAllocate-start)/PAGE_SIZE){
	 pages_status[i].numOfAllocatePages = num_of_pages;
	}
	else{
	 pages_status[i].numOfAllocatePages=-1;
	}
	}
//	cprintf("----------------(1 sget)----------------\n");

	int ret = sys_getSharedObject(  ownerEnvID, sharedVarName, (void*) startAddressToAllocate);
//	cprintf("----------------(2 sget)----------------\n");

	if(ret == E_SHARED_MEM_NOT_EXISTS )
		return NULL;
//	cprintf("----------------(3 sget)----------------\n");

	return (void*) startAddressToAllocate;
}


//==================================================================================//
//============================== BONUS FUNCTIONS ===================================//
//==================================================================================//

//=================================
// FREE SHARED VARIABLE:
//=================================
//	This function frees the shared variable at the given virtual_address
//	To do this, we need to switch to the kernel, free the pages AND "EMPTY" PAGE TABLES
//	from main memory then switch back to the user again.
//
//	use sys_freeSharedObject(...); which switches to the kernel mode,
//	calls freeSharedObject(...) in "shared_memory_manager.c", then switch back to the user mode here
//	the freeSharedObject() function is empty, make sure to implement it.

void sfree(void* virtual_address)
{
	//TODO: [PROJECT'24.MS2 - BONUS#4] [4] SHARED MEMORY [USER SIDE] - sfree()
	// Write your code here, remove the panic and write your code
	panic("sfree() is not implemented yet...!!");
}


//=================================
// REALLOC USER SPACE:
//=================================
//	Attempts to resize the allocated space at "virtual_address" to "new_size" bytes,
//	possibly moving it in the heap.
//	If successful, returns the new virtual_address, in which case the old virtual_address must no longer be accessed.
//	On failure, returns a null pointer, and the old virtual_address remains valid.

//	A call with virtual_address = null is equivalent to malloc().
//	A call with new_size = zero is equivalent to free().

//  Hint: you may need to use the sys_move_user_mem(...)
//		which switches to the kernel mode, calls move_user_mem(...)
//		in "kern/mem/chunk_operations.c", then switch back to the user mode here
//	the move_user_mem() function is empty, make sure to implement it.
void *realloc(void *virtual_address, uint32 new_size)
{
	//[PROJECT]
	// Write your code here, remove the panic and write your code
	panic("realloc() is not implemented yet...!!");
	return NULL;

}


//==================================================================================//
//========================== MODIFICATION FUNCTIONS ================================//
//==================================================================================//

void expand(uint32 newSize)
{
	panic("Not Implemented");

}
void shrink(uint32 newSize)
{
	panic("Not Implemented");

}
void freeHeap(void* virtual_address)
{
	panic("Not Implemented");

}
