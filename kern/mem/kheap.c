#include "kheap.h"

#include <inc/memlayout.h>
#include <inc/dynamic_allocator.h>
#include "memory_manager.h"

//#define maxNumOfPages ((KERNEL_HEAP_MAX - KERNEL_HEAP_START) / PAGE_SIZE)
struct HeapPageElement freeHeapArr[NUM_OF_KHEAP_PAGES];

#define VAPage(index) kheap_limit + PAGE_SIZE + (index * PAGE_SIZE)
//#define indexPage(VAPage) (VAPage - kheap_limit - PAGE_SIZE) / PAGE_SIZE

int indexPage(void * VAPage){
	return ((int)VAPage - kheap_limit - PAGE_SIZE) / PAGE_SIZE;
}

void initializeFreeHeapArr() {
//	cprintf("NUM_OF_KHEAP_PAGES = %d      num of real bages= %d \n",NUM_OF_KHEAP_PAGES,(KERNEL_HEAP_MAX - kheap_limit - PAGE_SIZE)/ PAGE_SIZE);
	for (uint32 i = 0; i < NUM_OF_KHEAP_PAGES; i++) {
        freeHeapArr[i].freePage = 1;
        freeHeapArr[i].numOfNextFreePages = ((KERNEL_HEAP_MAX - kheap_limit - PAGE_SIZE)/ PAGE_SIZE) - i;
        freeHeapArr[i].numOfAllocatePages = 0;

    }
}


int findFreePages(int numOfPages){
    for (uint32 i = 0; i < NUM_OF_KHEAP_PAGES; i++) {
    	if(freeHeapArr[i].freePage && (int)freeHeapArr[i].numOfNextFreePages > 0){

    		if((int)freeHeapArr[i].numOfNextFreePages >= numOfPages){

    			return i;
    		}
    		else{
    			i = i + freeHeapArr[i].numOfNextFreePages -1 ;
    		}
    	}
    }
    return -1; //not found any free pages = numOfPages
}

void showFreeHeapArr(){

//	cprintf("%d \n",freeHeapArr[0].numOfNextFreePages);
//	for (uint32 i = 0; i < (KERNEL_HEAP_MAX - kheap_limit - PAGE_SIZE)/ PAGE_SIZE; i++) {
//		cprintf("%d.freePage: %d     numOfNextFreePages: %d     numOfAllocatePages: %d \n",i,freeHeapArr[i].freePage,freeHeapArr[i].numOfNextFreePages,freeHeapArr[i].numOfAllocatePages);
//	}

	for (uint32 i = 0; i < (KERNEL_HEAP_MAX - kheap_limit - PAGE_SIZE)/ PAGE_SIZE; i++) {
		cprintf("%x  freePage: %d     numOfNextFreePages: %d     numOfAllocatePages: %d \n",VAPage(i),freeHeapArr[i].freePage,freeHeapArr[i].numOfNextFreePages,freeHeapArr[i].numOfAllocatePages);

		if(freeHeapArr[i].freePage){
			i = i + freeHeapArr[i].numOfNextFreePages -1;
		}
		else{
			i = i + freeHeapArr[i].numOfAllocatePages -1;
		}
	}
}

//Initialize the dynamic allocator of kernel heap with the given start address, size & limit
//All pages in the given range should be allocated
//Remember: call the initialize_dynamic_allocator(..) to complete the initialization
//Return:
//	On success: 0
//	Otherwise (if no memory OR initial size exceed the given limit): PANIC
int initialize_kheap_dynamic_allocator(uint32 daStart, uint32 initSizeToAllocate, uint32 daLimit)
{
	//TODO: [PROJECT'24.MS2 - #01] [1] KERNEL HEAP - initialize_kheap_dynamic_allocator
	// Write your code here, remove the panic and write your code
	//panic("initialize_kheap_dynamic_allocator() is not implemented yet...!!");

	// Define and initialize start, break, and limit for kernel heap
	kheap_start = ROUNDDOWN(daStart,PAGE_SIZE);  // Start of the dynamic allocator for kernel heap
	kheap_break = ROUNDUP(daStart + initSizeToAllocate,PAGE_SIZE);  // Current end of allocated space
	kheap_limit = ROUNDUP(daLimit,PAGE_SIZE);  // Hard limit for allocations in kernel heap


    if (kheap_break > kheap_limit) {
        panic("Initial size exceeds the limit for kernel heap allocation!");
    }


    uint32 * ptr_page_table;
    for(uint32 i = kheap_start ; i < kheap_break; i += PAGE_SIZE){
        //[1] Check if the page exists or not?
    	struct FrameInfo* ptr_frame_infoo = get_frame_info(ptr_page_directory,i, &ptr_page_table);

    	if (ptr_frame_infoo == NULL){//not mapped
        	//[2] Allocate new frame
        	int retur = allocate_frame(&ptr_frame_infoo);
        	if (retur == E_NO_MEM)
        	{
                panic("No memory !");
        	}
        	//[3] Map the given i to the allocated frame
        	retur = map_frame(ptr_page_directory, ptr_frame_infoo, i, PERM_WRITEABLE);
        	if (retur == E_NO_MEM)
        	{
        		//free the allocated frame
        		free_frame(ptr_frame_infoo) ;
                panic("No memory !");
        	}
        	ptr_frame_infoo->virtualAddress = (i & 0xFFFFF000);

    	}

    }

    // Initialize dynamic allocator for the kernel heap
    initialize_dynamic_allocator(kheap_start, kheap_break - kheap_start);

    // Initialize kernal loak
	init_spinlock(&kernLock, "Kernal lock");

    // Initialize FreeHeapArray
    initializeFreeHeapArr();


    return 0; // Success
}


void* sbrk(int numOfPages)
{
	/* numOfPages > 0: move the segment break of the kernel to increase the size of its heap by the given numOfPages,
	 * 				you should allocate pages and map them into the kernel virtual address space,
	 * 				and returns the address of the previous break (i.e. the beginning of newly mapped memory).
	 * numOfPages = 0: just return the current position of the segment break
	 *
	 * NOTES:
	 * 	1) Allocating additional pages for a kernel dynamic allocator will fail if the free frames are exhausted
	 * 		or the break exceed the limit of the dynamic allocator. If sbrk fails, return -1
	 */

	//MS2: COMMENT THIS LINE BEFORE START CODING==========
	//return (void*)-1 ;
	//====================================================

	//TODO: [PROJECT'24.MS2 - #02] [1] KERNEL HEAP - sbrk
	// Write your code here, remove the panic and write your code
	//panic("sbrk() is not implemented yet...!!");

	if(numOfPages == 0){
		return (void*) kheap_break;
	}
	uint32 old_kheap_break = kheap_break;
	if( numOfPages > 0 ){
		if(kheap_break + numOfPages * PAGE_SIZE > kheap_limit){
			return (void*)-1 ;
		}

	    uint32 * ptr_page_tablee;
	    for(uint32 i = kheap_break ; i < kheap_break + numOfPages * PAGE_SIZE; i += PAGE_SIZE){
	        //[1] Check if the page exists or not?
	    	struct FrameInfo* ptr_frame_infoo = get_frame_info(ptr_page_directory,i, &ptr_page_tablee);

	    	if (ptr_frame_infoo == NULL){//not mapped

	        	//[2] Allocate new frame
	        	int retur = allocate_frame(&ptr_frame_infoo);
	        	if (retur == E_NO_MEM)
	        	{
	        		return (void*)-1 ;
	        	}
	        	//[3] Map the given i to the allocated frame
	        	retur = map_frame(ptr_page_directory, ptr_frame_infoo, i, PERM_WRITEABLE);
	        	if (retur == E_NO_MEM)
	        	{
	        		//free the allocated frame
	        		free_frame(ptr_frame_infoo) ;
	        		return (void*)-1 ;
	        	}
	        	ptr_frame_infoo->virtualAddress = (i & 0xFFFFF000);

	    	}
	    }
	    kheap_break += numOfPages * PAGE_SIZE;
	}
    return (void*)old_kheap_break;
}

//TODO: [PROJECT'24.MS2 - BONUS#2] [1] KERNEL HEAP - Fast Page Allocator

void* kmalloc(unsigned int size)
{
	//TODO: [PROJECT'24.MS2 - #03] [1] KERNEL HEAP - kmalloc
	// Write your code here, remove the panic and write your code
	//kpanic_into_prompt("kmalloc() is not implemented yet...!!");


	// use "isKHeapPlacementStrategyFIRSTFIT() ..." functions to check the current strategy
	 acquire_spinlock(&kernLock);

	if (size == 0) {
		 release_spinlock(&kernLock);
		 return NULL; // Cannot allocate zero bytes
	    }

	 int pageNumber = -(kheap_limit/PAGE_SIZE)-1;

//	 cprintf("----------> %d \n",VAPage(pageNumber) );
	 if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) {
		 void *addr = NULL;
		 if(isKHeapPlacementStrategyFIRSTFIT()){
		     addr = alloc_block(size, DA_FF);
		 }
		 else if(isKHeapPlacementStrategyBESTFIT()){
		     addr = alloc_block(size, DA_BF);
		 }
		 release_spinlock(&kernLock);
	     return addr;
	 }
	 else{
		 // Page allocation for larger sizes
	     unsigned int num_pages = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;

	     if(isKHeapPlacementStrategyFIRSTFIT()){// use strategy FIRSTFIT

	    	 pageNumber = findFreePages(num_pages);
		     if(pageNumber == -1){
		    	 release_spinlock(&kernLock);
		    	 return NULL; // not found space
		     }
		     uint32 * ptr_page_tablee;
		     for ( unsigned int i = pageNumber ; i < pageNumber+num_pages ; i++) {
	 			//[1] Check if the page exists or not?

		    	 struct FrameInfo* ptr_frame_infoo = get_frame_info(ptr_page_directory,VAPage(i), &ptr_page_tablee);

	 		    if (ptr_frame_infoo == NULL){//not mapped
	 		        //[2] Allocate new frame
	 		       	int retur = allocate_frame(&ptr_frame_infoo);
	 		       	if (retur == E_NO_MEM)
	 		       	{
	 		       		release_spinlock(&kernLock);
	 		       		return NULL; // Failed to allocate a frame
	 		       	}
	 		        //[3] Map the given i to the allocated frame
	 		       retur = map_frame(ptr_page_directory, ptr_frame_infoo, VAPage(i), PERM_WRITEABLE);
	 		       	if (retur == E_NO_MEM)
	 		       	{
	 		       		//free the allocated frame
	 		       		free_frame(ptr_frame_infoo) ;
	 		       		release_spinlock(&kernLock);
	 		       		return NULL; // Failed to allocate a frame
	 		        }
	 		       	int va = VAPage(i) ;
	 	        	ptr_frame_infoo->virtualAddress = va & 0xFFFFF000;

	 		    }
	 		    freeHeapArr[i].freePage=0;
	 		    freeHeapArr[i].numOfNextFreePages=0;
	 		    if(i == pageNumber){
	 		    	freeHeapArr[i].numOfAllocatePages = num_pages;
	 		    }
	 		    else{
	 		    	freeHeapArr[i].numOfAllocatePages=-1;
	 		    }
	 		}
	 	 }
	    }


//	 showFreeHeapArr();
	release_spinlock(&kernLock);

	return (void *)VAPage(pageNumber);

}

void kfree(void* virtual_address)
{
	//TODO: [PROJECT'24.MS2 - #04] [1] KERNEL HEAP - kfree
	// Write your code here, remove the panic and write your code
//	panic("kfree() is not implemented yet...!!");

	//you need to get the size of the given allocation using its address
	//refer to the project presentation and documentation for details

	if( ((uint32)virtual_address < kheap_break) && ((uint32)virtual_address >= kheap_start) ){
		free_block(virtual_address);
	 }
	 else if( ((uint32)virtual_address >= (kheap_limit + PAGE_SIZE)) && ((uint32)virtual_address <= KERNEL_HEAP_MAX)){


		 int start_vs = indexPage(virtual_address);
		 int numofpages = freeHeapArr[start_vs].numOfAllocatePages;
		 if(numofpages == -1){
			  panic("this address not allocated from here");
		 }
		 uint32 *ptr_page_tablee;
		 for(int i = start_vs ; i < start_vs + numofpages ; i++){

			 struct FrameInfo *ptr_frame_infoo = get_frame_info(ptr_page_directory, VAPage(i), &ptr_page_tablee);
	         if (ptr_frame_infoo != NULL) {
	        	 unmap_frame(ptr_page_directory,VAPage(i));
//	        	 free_frame(ptr_frame_infoo);
	        	 ptr_frame_infoo->virtualAddress = 0;
		         freeHeapArr[i].freePage=1;
		         freeHeapArr[i].numOfAllocatePages=0;

		         if(freeHeapArr[start_vs+numofpages].freePage){
		        	 freeHeapArr[i].numOfNextFreePages=freeHeapArr[start_vs+numofpages].numOfNextFreePages+numofpages-i + start_vs;
		         }
		         else{
		        	 freeHeapArr[i].numOfNextFreePages=numofpages - i + start_vs;
		         }
	         }
		 }

//		 cprintf("num of free pages[final] = %d     num of free pages[start] = %d\n",freeHeapArr[start_vs+numofpages-1].numOfNextFreePages,freeHeapArr[start_vs].numOfNextFreePages);
		 if(freeHeapArr[start_vs-1].freePage){
    			int j=0;
    			while(freeHeapArr[start_vs-j-1].freePage){
    				freeHeapArr[start_vs-j-1].numOfNextFreePages += freeHeapArr[start_vs].numOfNextFreePages;
    				j++;
    			}
    	 }

	 }
	 else
	  panic("invalid address");

}

unsigned int kheap_physical_address(unsigned int virtual_address)
{
	//TODO: [PROJECT'24.MS2 - #05] [1] KERNEL HEAP - kheap_physical_address
	// Write your code here, remove the panic and write your code
	//panic("kheap_physical_address() is not implemented yet...!!");

	//return the physical address corresponding to given virtual_address
	//refer to the project presentation and documentation for details

	//EFFICIENT IMPLEMENTATION ~O(1) IS REQUIRED ==================

    uint32 page_table_index = PTX(virtual_address);
    uint32 physical_address_offset = virtual_address % PAGE_SIZE;

    uint32 *ptr_page_table;
    uint32 page_table_existance = get_page_table(ptr_page_directory, virtual_address, &ptr_page_table);
    if(page_table_existance == TABLE_NOT_EXIST)
        return 0;

    uint32 page_table_entry = ptr_page_table[page_table_index];
    if(ptr_page_table[page_table_index ] == 0)
        return 0;

    uint32 frame_number = page_table_entry >> PGSHIFT;
    uint32 physical_address_first_part=frame_number * PAGE_SIZE ;
    uint32 physical_address_final_part=physical_address_first_part+physical_address_offset;
    //get_frame_info()
    return physical_address_final_part;
}

unsigned int kheap_virtual_address(unsigned int physical_address)
{
	//TODO: [PROJECT'24.MS2 - #06] [1] KERNEL HEAP - kheap_virtual_address
	// Write your code here, remove the panic and write your code
//	panic("kheap_virtual_address() is not implemented yet...!!");

	//return the virtual address corresponding to given physical_address
	//refer to the project presentation and documentation for details

	//EFFICIENT IMPLEMENTATION ~O(1) IS REQUIRED ==================
	struct FrameInfo *ptr_frame_infoo;
	ptr_frame_infoo = to_frame_info(physical_address);
	if (ptr_frame_infoo->references > 0)
	{
		int off = physical_address % PAGE_SIZE;

		return ptr_frame_infoo->virtualAddress + off ;
	}

	return 0;

}
//=================================================================================//
//============================== BONUS FUNCTION ===================================//
//=================================================================================//
// krealloc():

//	Attempts to resize the allocated space at "virtual_address" to "new_size" bytes,
//	possibly moving it in the heap.
//	If successful, returns the new virtual_address, if moved to another loc: the old virtual_address must no longer be accessed.
//	On failure, returns a null pointer, and the old virtual_address remains valid.

//	A call with virtual_address = null is equivalent to kmalloc().
//	A call with new_size = zero is equivalent to kfree().

void *krealloc(void *virtual_address, uint32 new_size)
{
	//TODO: [PROJECT'24.MS2 - BONUS#1] [1] KERNEL HEAP - krealloc
	// Write your code here, remove the panic and write your code

	if(new_size == 0){
//    	cprintf("-------------(1)------------------\n");

		if(virtual_address != NULL){
//	    	cprintf("-------------(2)------------------\n");

			kfree(virtual_address);
		}
//    	cprintf("-------------(3)------------------\n");

		return NULL;
	}
	if(virtual_address == NULL && new_size != 0){//realloc_block_FF(NULL, n)
		return kmalloc(new_size);
	}

	//void virtual_address_copy = *virtual_address;

	if( ((uint32)virtual_address < kheap_break) && ((uint32)virtual_address >kheap_start) ){ // from BLOCK ALLOCATOR
		 if (new_size <= DYN_ALLOC_MAX_BLOCK_SIZE) { // to BLOCK ALLOCATOR
//			 cprintf("--------------(1111)------------------\n");
			 return realloc_block_FF(virtual_address,new_size);
//			 cprintf("--------------(2222)------------------\n");

		 }
		 else{ // to PAGE ALLOCATOR
			 void *new_address = kmalloc(new_size);
//			 cprintf("--------------(1)------------------\n");
			 memcpy(new_address, virtual_address, get_block_size((struct BlockElement*)virtual_address));
//			 cprintf("--------------(2)------------------\n");
			 kfree(virtual_address);
			 return new_address;
		 }
	}
	else if( ((uint32)virtual_address >= (kheap_limit + PAGE_SIZE)) && ((uint32)virtual_address <= KERNEL_HEAP_MAX)){  // from PAGE ALLOCATOR
		 int start_vs = indexPage(virtual_address);
		 int numOfAllocatePagesInVA = freeHeapArr[start_vs].numOfAllocatePages;
		if (new_size <= DYN_ALLOC_MAX_BLOCK_SIZE) { // to BLOCK ALLOCATOR
			 void *new_address = kmalloc(new_size);
			 if (new_address == NULL) return NULL;
//			 cprintf("--------------(3)------------------\n");
	            uint32 copy_size = numOfAllocatePagesInVA * PAGE_SIZE;

//			 memcpy(new_address, virtual_address, copy_size);
//			 cprintf("--------------(4)------------------\n");

			 kfree(virtual_address);
			 return new_address;
		 }
		 else{ // to PAGE ALLOCATOR ---------------------------------------------------
			 int numOfPagesNewSize = (ROUNDUP(new_size,PAGE_SIZE)/PAGE_SIZE);

			 if(numOfPagesNewSize < numOfAllocatePagesInVA){
				 int deffrant = numOfAllocatePagesInVA - numOfPagesNewSize;

				 uint32 *ptr_page_tablee;
				 for(int i = start_vs + numOfPagesNewSize; i < start_vs + numOfAllocatePagesInVA ; i++){

					 struct FrameInfo *ptr_frame_infoo = get_frame_info(ptr_page_directory, VAPage(i), &ptr_page_tablee);
			         if (ptr_frame_infoo != NULL) {
			        	 unmap_frame(ptr_page_directory,VAPage(i));
			        	 ptr_frame_infoo->virtualAddress=0;

				         freeHeapArr[i].freePage=1;
				         freeHeapArr[i].numOfAllocatePages=0;

				         if(freeHeapArr[start_vs+numOfAllocatePagesInVA].freePage){
				        	 freeHeapArr[i].numOfNextFreePages=freeHeapArr[start_vs+numOfAllocatePagesInVA].numOfNextFreePages+deffrant-i + start_vs;
				         }
				         else{
				        	 freeHeapArr[i].numOfNextFreePages=deffrant - i + start_vs;
				         }
			         }
				 }
		    	 return virtual_address;
			 }
			 else if (numOfPagesNewSize > numOfAllocatePagesInVA){

				 if(freeHeapArr[indexPage(virtual_address)+numOfAllocatePagesInVA].freePage){
					 int requiredPages= numOfPagesNewSize - numOfAllocatePagesInVA;
					 if(requiredPages >= freeHeapArr[indexPage(virtual_address) + numOfAllocatePagesInVA].numOfNextFreePages){
					     uint32 * ptr_page_table;
					     for ( unsigned int i = indexPage(virtual_address) + numOfAllocatePagesInVA ; i < indexPage(virtual_address) + numOfAllocatePagesInVA + requiredPages ; i++) {
				 			//[1] Check if the page exists or not?
				 		    struct FrameInfo* ptr_frame_infoo = get_frame_info(ptr_page_directory,VAPage(i), &ptr_page_table);

				 		    if (ptr_frame_infoo == NULL){//not mapped

				 		        //[2] Allocate new frame
				 		       	int ret = allocate_frame(&ptr_frame_infoo);
				 		       	if (ret == E_NO_MEM)
				 		       	{
				 		       		return NULL; // Failed to allocate a frame
				 		       	}
				 		        //[3] Map the given i to the allocated frame
				 		       	ret = map_frame(ptr_page_directory, ptr_frame_infoo, VAPage(i), PERM_WRITEABLE);
				 		       	if (ret == E_NO_MEM)
				 		       	{
				 		       		//free the allocated frame
				 		       		free_frame(ptr_frame_infoo) ;
				 		       		return NULL; // Failed to allocate a frame
				 		        }
				 		       	int va = VAPage(i) ;
				 	        	ptr_frame_infoo->virtualAddress = va & 0xFFFFF000;
				 		    }
					 		   freeHeapArr[i].freePage=0;
					 		   freeHeapArr[i].numOfNextFreePages=0;
					 		   freeHeapArr[i].numOfAllocatePages=-1;
					     }
					     freeHeapArr[indexPage(virtual_address)].numOfAllocatePages = numOfPagesNewSize ;
					     return virtual_address;
					 }
				 }

				 void *new_addressss = kmalloc(new_size);
				 if (new_addressss == NULL) return NULL;

			     uint32 * ptr_page_table;
			     unsigned int i;
			     for ( i = indexPage(new_addressss); i < indexPage(new_addressss) + numOfAllocatePagesInVA; i++) {
		 		    struct FrameInfo* ptr_frame_infoo = get_frame_info(ptr_page_directory,VAPage(i), &ptr_page_table);

	 		       	int rete = map_frame(ptr_page_directory, ptr_frame_infoo, VAPage(i), PERM_WRITEABLE);
	 		       	if (rete == E_NO_MEM)
	 		       	{
	 		       		//free the allocated frame
	 		       		free_frame(ptr_frame_infoo) ;
	 		       		return NULL; // Failed to allocate a frame
	 		        }
	 		       int va = VAPage(i) ;
	 		       ptr_frame_infoo->virtualAddress = va & 0xFFFFF000;
		 		   freeHeapArr[i].freePage=0;
		 		   freeHeapArr[i].numOfNextFreePages=0;
		 		   freeHeapArr[i].numOfAllocatePages=-1;
			     }
			     for ( ; i <indexPage(new_addressss+ new_size) ; i++) {
		 			//[1] Check if the page exists or not?
		 		    struct FrameInfo* ptr_frame_infoo = get_frame_info(ptr_page_directory,VAPage(i), &ptr_page_table);

		 		    if (ptr_frame_infoo == NULL){//not mapped

		 		        //[2] Allocate new frame
		 		       	int ret = allocate_frame(&ptr_frame_infoo);
		 		       	if (ret == E_NO_MEM)
		 		       	{
		 		       		return NULL; // Failed to allocate a frame
		 		       	}
		 		        //[3] Map the given i to the allocated frame
		 		       	ret = map_frame(ptr_page_directory, ptr_frame_infoo, VAPage(i), PERM_WRITEABLE);
		 		       	if (ret == E_NO_MEM)
		 		       	{
		 		       		//free the allocated frame
		 		       		free_frame(ptr_frame_infoo) ;
		 		       		return NULL; // Failed to allocate a frame
		 		        }
		 		       	int va = VAPage(i) ;
		 	        	ptr_frame_infoo->virtualAddress = va & 0xFFFFF000;
		 		    }
			 		   freeHeapArr[i].freePage=0;
			 		   freeHeapArr[i].numOfNextFreePages=0;
			 		   freeHeapArr[i].numOfAllocatePages=-1;
			     }


//				 cprintf("--------------(6)------------------\n");
				 kfree(virtual_address);
				 return new_addressss;
			 }
			 else{
				 return virtual_address;
			 }
		 }
	}
	else{
		  panic("invalid address");
	}

	return NULL;
//	panic("krealloc() is not implemented yet...!!");
}
