//import handy renderer for the win/lose screen
import org.gicentre.handy.*;
HandyRenderer h;//declaring

float X;
float Y;

//boolean for the game state
boolean isPlaying=true;

//knob position PVectors for easy rotating
PVector k1;//knob 1(left most)
PVector k2;//knob 2
PVector k3;//knob 3
PVector k4;//knob 4(right most)

//call the constructors--> class//object name//new constructor()
Pan fryingpan= new Pan();
Lose lose= new Lose();
Win win= new Win();
Meter mbar=new Meter();
Food food;
Fire fire=new Fire();

//make array for oil particles
Oil[]particles=new  Oil[int(random(5, 10))];//change the length if needed

void setup() {
  size(1000, 1000);
  h = new HandyRenderer(this);// type h in front of primitive shapes to render

  //assign x and y values to the knob position PVectors
  k1= new PVector(100, 880);
  k2= new PVector(250, 880);
  k3= new PVector(750, 880);
  k4= new PVector(900, 880);
 food =new Food(500, 500);
}

void draw() {
  if(isPlaying==true){
  background(120);
  noStroke();

  // BOTTOM metal part of stovetop
  fill(200);
  rectMode(CORNER);
  rect(0, 800, 1000, 200);
  fill(150);
  rect(0, 780, 1000, 20);

  //stove control panel
  fill(50);
  rect(0, 0, 1000, 140);

  //draw the pan
  fryingpan.Fryingpan();

  //////////////make the knobs MOVE!!

  //KNOB 1!
  pushMatrix();//push matrix to set the pivot about the new (0,0)-->k1.x,k1.y
  translate(k1.x, k1.y);
  rotate(frameCount/100.0);//clockwise rotation
  //draw knob1
  knobs(0, 0);
  popMatrix();//reset (0,0) to the real thing

  //KNOB 2!!
  pushMatrix();//push matrix to set the pivot about the new (0,0)-->k2.x,k2.y
  translate(k2.x, k2.y);
  rotate(frameCount/-500.0);//slow poke haha, anticlockwise
  //draw knob1
  knobs(0, 0);
  popMatrix();//reset (0,0) to the real thing

  //KNOB 3!!!
  pushMatrix();//push matrix to set the pivot about the new (0,0)-->k3.x,k3.y
  translate(k3.x, k3.y);
  rotate(frameCount/-50.0);//fast,anticlockwise
  //draw knob1
  knobs(0, 0);
  popMatrix();//reset (0,0) to the real thing

  //KNOB 4!!!!
  pushMatrix();//push matrix to set the pivot about the new (0,0)-->k3.x,k3.y
  translate(k4.x, k4.y);
  rotate(frameCount/800.0);//this ones a slow poke,clockwise
  //draw knob1
  knobs(0, 0);
  popMatrix();//reset (0,0) to the real thing


  /////////////////////////TEST DRAWINGS////////////////////

  //lose.LoseScreen();
  //win.WinScreen();
  mbar.MeterBar();//move this to be beneath the pan after ur done testing
  mbar.GreenBar();
  mbar.MoveBar();
  //red bar should be on top
  mbar.RedBar();

  fire.flameOn(750, 600);
  fire.flameOn(700, 700);
  fire.flameOn(700,400);
    //fire.flameOn(
   // fire.flameOn(
   // fire.flameOn(
   // fire.flameOn(
  //  fire.flameOn(
    //fire.flameOn(
   // fire.flameOn(



    //draw the oil particles and make them splatter about the screen
    for (int i=0; i<particles.length; i=i+1) {
    particles[i]=new Oil(random(10, 990), random(100, 990));
    particles[i].oilParticle();
    particles[i].oilMove();
  }//close loop for drawing oil particles





  food.foodMenu();

  //button(400,800);
  }//close isPlaying=true
  else{
  }//close isPlaying=false
}//close draw block


//draw the replay button
void button(float X, float Y) {
  fill(100);
  rect(X, Y, 200, 100);
}//close button drawing block

//draw the rotating knobs
void knobs(float X, float Y) {
  fill(0);
  h.setBackgroundColour(color(100));
  h.ellipse(X, Y, 100, 100);
  h.rect(X-10, Y-70, 20, 30);
  fill(255, 0, 0);
  h.setBackgroundColour(color(#D10F1C));
  h.rect(X-2, Y-70, 4, 10);
}//close knob drawing block



//make the meter work
void mousePressed() {
}//close mouse pressed block
