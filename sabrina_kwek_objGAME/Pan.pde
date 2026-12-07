class Pan{
  //make a pvector for the pan's position
 PVector panpos;
 
 //constructor for the pan
 Pan(){
 panpos= new PVector();
 
 }
 
 //draw the frying pan
void Fryingpan(){
  panpos.x= mouseX;
  panpos.y= mouseY;
  panpos.x= constrain(panpos.x,400,600);
  panpos.y= constrain(panpos.y,450,600);
  
  //pan handle
  fill(20);  
  rect(panpos.x-50,panpos.y+280,100,200);
  fill(#625951);
  rect(panpos.x-50,panpos.y+450,100,110);
  //pan surface
  fill(20);
 ellipse(panpos.x,panpos.y, 600,600);
  fill(30);
 ellipse(panpos.x,panpos.y, 540,540);
}//close the frying pan fucntion
 
 
}//close the class
