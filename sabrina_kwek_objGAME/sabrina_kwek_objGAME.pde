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
Meter mbar=new Meter();
Food food;
Fire fire=new Fire();

//make array for oil particles
Oil[]particles=new  Oil[int(random(5, 10))];//change the length if needed

//make Array list for the food
ArrayList<Food> menu=new ArrayList<Food>();


float Fx;
float Fy;


void setup() {
  size(1000, 1000);
  h = new HandyRenderer(this);// type h in front of primitive shapes to render

  imageMode(CENTER);

  //assign x and y values to the knob position PVectors
  k1= new PVector(100, 880);
  k2= new PVector(250, 880);
  k3= new PVector(750, 880);
  k4= new PVector(900, 880);
  food =new Food(0, 0);//position it relative to the pan position
}

void draw() {
  if (  mbar.isPlaying==true) {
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

    //constrain the food about the pan position
    Fx=mouseX;
    Fy=mouseY;
    Fx=constrain(Fx, 300, 700);
    Fy=constrain(Fy, 300, 700);
    //set food position to the constrained positions
    food.Fpos.x=Fx;
    food.Fpos.y=Fy;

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


    ///////////////////////// DRAWINGS////////////////////

    //Bars on the top of the screen
    mbar.MeterBar();//big black/gray bar
    mbar.GreenBar();//MOVING BAR
    mbar.MoveBar();//MKAE THE BAR MOVE
    //red bar should be on top
    mbar.RedBar();

    //draw the fire...uhm drawing more than 2 kills my laptop so this is all I have
    fire.flameOn((fryingpan.panpos.x+300), (fryingpan.panpos.y+0));
    fire.flameOn((fryingpan.panpos.x-300), (fryingpan.panpos.y+0));

    //draw the oil particles and make them splatter about the screen
    for (int i=0; i<particles.length; i=i+1) {
      particles[i]=new Oil(random(10, 990), random(100, 990));
      particles[i].oilParticle();
      particles[i].oilMove();
    }//close loop for drawing oil particles

    food.foodMenu();

    //button(400,800);
  }//close isPlaying=true
  else {
    if ((mbar.Bpos.x+40+mbar.xlength)>mbar.Mpos.x+405 && (mbar.Bpos.x+40)<mbar.Mpos.x+395) {
      WinScreen();

      if (isPlaying==false) {
        if (mousePressed) {

      
          mbar=new Meter();
          mbar.xlength= random(10, 80);
          println(mbar.xlength);//checking
          //WinScreen();
          isPlaying=!isPlaying;
        }//close first mousepressed
      }
    }//close hitbox

    else {
      isPlaying=false;
      LoseScreen();

      if (mousePressed) {
        isPlaying=!isPlaying;
      }
    }//close else
  }//close else for win screen
}//close draw block

///////////////////////////////////////////////////////////ALL THE DRAWINGS//////////////////////////////////
//draw the rotating knobs
void knobs(float X, float Y) {
  fill(50);
  ellipse(X, Y, 100, 100);
  rect(X-10, Y-70, 20, 30);
  fill(100);
  ellipse(X, Y, 80, 80);
  fill(255, 0, 0);
  rect(X-2, Y-70, 4, 10);
}//close knob drawing block

//win screen
void WinScreen() {
  fill(#70FF6F, 200);//translucent GREEN screen
  strokeWeight(1);//thinner lines to fill the screen

  //using h. for the following so that the shapes have cool effects from the handy renderer again
  h.setBackgroundColour(color(#5F905F, 200));//fills the color between the lines, else its white
  h.rect(0, 0, width, height);
}//close win screen display

//lose screen
void LoseScreen() {
  fill(230, 0, 0, 200);//translucent RED screen
  strokeWeight(1);//thinner lines to fill the screen

  //using h. for the following so that the shapes have cool effects from the handy renderer
  h.setBackgroundColour(color(#5F0601, 200));//fills the color between the lines, else its white
  h.rect(0, 0, width, height);
}//close lose screen display


//make the meter work
void mousePressed() {
  //if(mouseX>=400 && mouseX<=600 && mouseY>=800 && mouseY<=900){
  mbar.isPlaying=!mbar.isPlaying;
  //}//close if
}//close mouse pressed block
