class Meter{
  
  
  //make new PVectors
  PVector Bspeedr;//Bar speed+ direction
  PVector Bpos; //bar position
  PVector Mpos;// Meter position
  int xlength;
  
  //constructor
  Meter(){
  //Mpos= new PVector(MX,MY);
  Mpos= new PVector(100,20);
  xlength=int( random(26,80));
  Bspeedr= new PVector(random(0.1,0.3),0);//change x speed if needed
  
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
  rect(Mpos.x+40,Mpos.y+12,xlength,76);//randomise the length each round
  
  //if((Mpox.x-25)<120; Mpos.x+25>800; Mpos.x)
}//close green bar


//drawing the red bar
void RedBar(){
  //red bar
   fill(255,0,0);
   rect(Mpos.x+395, Mpos.y-5, 10, 36); 
}//close red bar display



}//close Meter class
