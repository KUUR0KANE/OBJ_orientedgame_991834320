class Lose{
//making it a class so the main code is less cluttered for my own sake 
 
 //constructor
 Lose(){
 }//close Lose constructor
 
 
 
 void LoseScreen(){
 fill(230,0,0,200);//translucent RED screen
 strokeWeight(1);//thinner lines to fill the screen
 
 //using h. for the following so that the shapes have cool effects from the handy renderer
 h.setBackgroundColour(color(#5F0601,200));//fills the color between the lines, else its white
 h.rect(0,0,width,height);
  
 }//close lose screen display
   
}//close Lose class BOOHOO
