/* Executed from local BRAM. Test the external 128 MiB in two passes. */
#define UART ((volatile unsigned *)0x40600000)
static void put(unsigned c){
 while(UART[2]&8){}
 UART[1]=c;
}
static void hex(unsigned v){
 for(int i=28;i>=0;i-=4){
  unsigned n=(v>>i)&15;
  put(n<10?'0'+n:'A'+n-10);
 }
}
void run(void){
 volatile unsigned *ram=(volatile unsigned *)0x80000000;
 put('D');put('D');put('R');put('2');put(13);put(10);
 for(unsigned pass=0;pass<2;pass++){
  unsigned pattern=pass?0x55555555:0xaaaaaaaa;
  for(unsigned i=0;i<0x2000000;i++) ram[i]=pattern^i;
  for(unsigned i=0;i<0x2000000;i++){
   unsigned got=ram[i];
   if(got!=(pattern^i)){
    put('F');put('A');put('I');put('L');put(' ');
    hex((unsigned)&ram[i]);put(' ');hex(pattern^i);put(' ');hex(got);
    put(13);put(10);
    for(;;){}
   }
  }
 }
 put('P');put('A');put('S');put('S');put(13);put(10);
 for(;;){}
}
