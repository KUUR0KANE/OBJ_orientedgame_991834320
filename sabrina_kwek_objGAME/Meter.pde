class Meter{
  
  
  //make new PVectors
  PVector Bspeedr;//Bar speed+ direction
  PVector Bpos; //bar position
  PVector Mpos;// Meter position
  int xlength;
  
  boolean hitbox(){
  return((Bpos.x+40+xlength)>Mpos.x+405 && (Bpos.x+40)<Mpos.x+395);
}//close hitbox boolean

//game state
boolean isPlaying=true;


  //constructor
  Meter(){
  //Mpos= new PVector(MX,MY);
  Mpos= new PVector(100,20);
  Bpos=new PVector(90,20);
  xlength=int( random(10,80));
  Bspeedr= new PVector(random(1,10),0);//change x speed if needed
  
  }//close Meter constructor
  
  
  //drawing the meter
 void MeterBar(){
   //back bar
   fill(0);
   rect(Mpos.x,Mpos.y,800,100);
   fill(100);
   rect(Mpos.x+20, Mpos.y+10, 760,80);
 }//close meter display


//draw the green bar and make it move
void GreenBar(){
  fill(0,255,0);
  rect(Bpos.x+40,Bpos.y+12,xlength,76);//randomise the length each round
 
 //using the hitbox boolean
 if (hitbox()==true){
 if(mousePressed){
WinScreen();
isPlaying=false;
 }//close mouse pressed
 }//close if
 if(hitbox()==false){
   if(mousePressed)
   LoseScreen();
 isPlaying=false;  
}//close if

 if(mousePressed){
   isPlaying= !isPlaying;
 }//close mouse pressed
}//close green bar

void MoveBar(){
Bpos.add(Bspeedr);
//if the green bar is within the meter keep moving, if touching edges reverse direction
if(Bpos.x<80 || Bpos.x>780){
  Bspeedr.x *=-1;// reverse the speed
}//close if
}//make the bar move

void RedBar(){
  //red bar
   fill(255,0,0);
   rect(Mpos.x+395, Mpos.y-5, 10, 36); 
}//close red bar display

//win screen
 void WinScreen(){
 fill(#70FF6F,200);//translucent GREEN screen
 strokeWeight(1);//thinner lines to fill the screen
 
 //using h. for the following so that the shapes have cool effects from the handy renderer again
 h.setBackgroundColour(color(#5F905F,200));//fills the color between the lines, else its white
 h.rect(0,0,width,height);
 }//close win screen display

//lose screen
void LoseScreen(){
 fill(230,0,0,200);//translucent RED screen
 strokeWeight(1);//thinner lines to fill the screen
 
 //using h. for the following so that the shapes have cool effects from the handy renderer
 h.setBackgroundColour(color(#5F0601,200));//fills the color between the lines, else its white
 h.rect(0,0,width,height);
 
 }//close lose screen display

}//close Meter class
