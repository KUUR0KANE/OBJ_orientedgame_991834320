class Meter{
  
  
  //make new PVectors
  PVector Bspeedr;//Bar speed+ direction
  PVector Bpos; //bar position
  PVector Mpos;// Meter positio
  
  //constructor
  Meter(){
  //Mpos= new PVector(MX,MY);
  Mpos= new PVector(100,10);
  
  
  }//close Meter constructor
  
  
  //drawing the meter+bar
 void MeterBar(){
   //back bar
   fill(0);
   rect(Mpos.x,Mpos.y,800,100);
   
   
   
   
   
   
   
   
   
   
   
   
 }//close meter display

}//close Meter class
