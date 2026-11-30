//test file for github repo
void setup(){
  size(1000,1000);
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
  fryingpan();
  
}



void fryingpan(){
  fill(20);
  circle(mouseX,mouseY, 500);
  
  
}
