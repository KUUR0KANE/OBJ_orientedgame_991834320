class Fire {

 float fireX;
  float fireY;
  PVector Fsize;
 
  
  //constructor
  Fire() {
 Fsize= new PVector(int(random(30,60)),int(random(40,90)));//thats a lot of brackets
  }//close constructor


  //draw the flames
  void flameOn(float fireX, float fireY) {

    fill(#FFD734);
    h.setBackgroundColour(#FF8C1F);
    h.ellipse(fireX,fireY, Fsize.x,Fsize.y+10);
    fill(#FFD767);
     h.setBackgroundColour(#FFECBC);
    h.ellipse(fireX,fireY+5,Fsize.x-10,Fsize.y-20);
  }//close flame display
}//close fire class
