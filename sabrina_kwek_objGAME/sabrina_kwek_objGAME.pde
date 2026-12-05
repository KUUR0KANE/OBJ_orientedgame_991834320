//import handy renderer for the win/lose screen 
import org.gicentre.handy.*;
HandyRenderer h;//declaring




//call the constructors--> class//object name//new constructor()
Pan fryingpan= new Pan();
Lose lose= new Lose();
Win win= new Win();
Meter mbar=new Meter();

void setup(){
  size(1000,1000);
   h = new HandyRenderer(this);// type h in front of primitive shapes to render
}

void draw(){
  background(120);
  noStroke();
  
  // BOTTOM metal part of stovetop
  fill(200);
  rectMode(CORNER);
  rect(0,900,1000,110);
  fill(150);
  rect(0,880,1000,20);
  
  //stove control panel
  fill(50);
  rect(0,0,1000,140);
  
  //draw the pan
  fryingpan.Fryingpan();
  
  
  /////////////////////////TEST DRAWINGS////////////////////
  
  //lose.LoseScreen();
  //win.WinScreen();
mbar.MeterBar();//move this to be beneath the pan after ur done testing
}




  
  
