//import handy renderer for the win/lose screen 
import org.gicentre.handy.*;
HandyRenderer h;//declaring

float X;
float Y;

//boolean for the game state
boolean isPlaying=true;




//call the constructors--> class//object name//new constructor()
Pan fryingpan= new Pan();
Lose lose= new Lose();
Win win= new Win();
Meter mbar=new Meter();
Food food=new Food(500,500);

//make array for oil particles
Oil[]particles=new  Oil[int(random(5,10))];//change the length if needed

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
  rect(0,800,1000,200);
  fill(150);
  rect(0,780,1000,20);
  
  //stove control panel
  fill(50);
  rect(0,0,1000,140);
  
  //draw the pan
  fryingpan.Fryingpan();
  
  
  /////////////////////////TEST DRAWINGS////////////////////
  
 //lose.LoseScreen();
  //win.WinScreen();
mbar.MeterBar();//move this to be beneath the pan after ur done testing
mbar.RedBar();
mbar.GreenBar();

//draw the oil particles
for(int i=0; i<particles.length;i=i+1){
  particles[i]=new Oil(random(10,990),random(100,990));
  particles[i].oilParticle();
  particles[i].oilMove();
  
  
  
  //draw the knobs
  knobs(100,880);
  knobs(250,880);
  knobs(750,880);
  knobs(900,880);
}





//food.foodMenu();

//button(400,800);

}//close draw block


//draw the replay button
void button(float X, float Y){
fill(100);
rect(X,Y, 200,100);
}//close button drawing block

//draw the rotating knobs
void knobs(float X, float Y){
  fill(0);
   h.setBackgroundColour(color(100));
  h.ellipse(X,Y,100,100);
  h.rect(X-10,Y-70,20,30);
  fill(255,0,0);
   h.setBackgroundColour(color(#D10F1C));
   h.rect(X-2,Y-70,4,10);
}//close knob drawing block


  
  
