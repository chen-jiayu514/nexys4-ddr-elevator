/* Register 0 consumes latched calls, 1 reads ticks, 2 drives display. */
#define IO ((volatile unsigned *)0x10000)
void run(void){
 unsigned q=0,f=1,up=1,moving=0,start=0,delay=0;
 for(;;){
  q ^= IO[0];
  unsigned now=IO[1];
  if(now-start>=delay){
   if(moving) f+=up?1:-1;
   moving=0;
   unsigned bit=1u<<(f-1);
   start=now;
   if(q&bit){q &= ~bit; delay=IO[3];}
   else if(q){
    unsigned above=q&~(bit|(bit-1)),below=q&(bit-1);
    up=above && (up || !below);
    moving=1; delay=IO[3]*2;
   }else delay=0;
  }
  IO[2]=(f<<5)|q;
 }
}
