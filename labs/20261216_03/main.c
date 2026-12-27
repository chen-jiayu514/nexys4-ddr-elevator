volatile unsigned *const io=(volatile unsigned *)65536;
void delay(unsigned n){unsigned t=io[1];while(io[1]-t<n){}}
unsigned codes[]={0xc0,0xf9,0xa4,0xb0,0x99,0x92,0x82,0xf8,0x80,0x90};
void show(unsigned an,unsigned digit){
 io[2]=255;
 io[3]=codes[digit];
 io[2]=an;
 delay(100000);
}
void run(void){
 for(;;) for(unsigned p=0;p<10;p++)
  for(unsigned units=0;units<10;units++) for(unsigned q=0;q<10;q++){
   show(0xfd,p);
   show(0xfe,units);
  }
}
