volatile unsigned *const io=(volatile unsigned *)65536;
void delay(unsigned n){unsigned t=io[1];while(io[1]-t<n){}}
void put(unsigned c){
 while(io[0]){}
 io[0]=c;
}
void print(unsigned *p){
 while(*p) put(*p++);
}
unsigned hello[]={72,101,108,108,111,32,87,111,114,108,100,33,13,10,0};
void run(void){for(;;){print(hello);delay(100000000);}}