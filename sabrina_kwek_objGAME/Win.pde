class Win{
//once again making this a class for the sake of organizing the main code

//constructor
Win(){}//close Win constructor


 void WinScreen(){
 fill(#70FF6F,200);//translucent GREEN screen
 strokeWeight(1);//thinner lines to fill the screen
 
 //using h. for the following so that the shapes have cool effects from the handy renderer again
 h.setBackgroundColour(color(#5F905F,200));//fills the color between the lines, else its white
 h.rect(0,0,width,height);
 }//close win screen display


}//close Win screen
