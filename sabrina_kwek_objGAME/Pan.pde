class Pan{
  //make a pvector for the pan's position
 PVector panpos;
 
 //constructor for the pan
 Pan(){
 panpos= new PVector();
 
 }
 
 //draw the frying pan
void fryingpan(){
  panpos.x= mouseX;
  panpos.y= mouseY;
  panpos.x= constrain(panpos.x,300,700);
  panpos.y= constrain(panpos.y,300,600);
  
  
  fill(20);
  circle(panpos.x,panpos.y, 600);
  circle(panpos.x,panpos.y, 500);
}//close the frying pan fucntion
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
}//close the class
