volatile unsigned *const io=(volatile unsigned *)65536;
void delay(unsigned n){unsigned t=io[1];while(io[1]-t<n){}}
void put(unsigned c){
 while(io[0]){}
 io[0]=c;
}
void print(unsigned *p){
 while(*p) put(*p++);
}
unsigned m0[]={66,84,78,67,32,104,97,115,32,112,114,101,115,115,101,100,13,10,0};
unsigned m1[]={66,84,78,85,32,104,97,115,32,112,114,101,115,115,101,100,13,10,0};
unsigned m2[]={66,84,78,76,32,104,97,115,32,112,114,101,115,115,101,100,13,10,0};
unsigned m3[]={66,84,78,82,32,104,97,115,32,112,114,101,115,115,101,100,13,10,0};
unsigned m4[]={66,84,78,68,32,104,97,115,32,112,114,101,115,115,101,100,13,10,0};
unsigned m5[]={109,117,108,116,105,112,108,101,32,98,117,116,116,111,110,115,32,112,114,101,115,115,101,100,13,10,0};
void status(unsigned value){
 put(83); put(87); put(61);
 for(int i=12;i>=0;i-=4){
  unsigned digit=(value>>i)&15;
  put(digit<10?48+digit:55+digit);
 }
 put(13); put(10);
}
void run(void){
 unsigned last=65536, count=0;
 for(;;){
  unsigned switches=io[2];
  io[2]=switches;
  if(last!=switches || count==0) status(switches);
  last=switches;
  if(++count==5) count=0;
  unsigned b=io[3];
  if(b) print(b==1?m0:b==2?m1:b==4?m2:b==8?m3:b==16?m4:m5);
  delay(20000000);
 }
}
