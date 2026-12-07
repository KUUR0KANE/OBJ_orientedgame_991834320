class Oil {

  PVector accel;
  PVector speedr;// speed+direction
  PVector Opos;


  //constructor
  Oil(float OilX, float OilY) {
    Opos= new PVector (OilX, OilY);

    //making the PVectors
    speedr= new PVector(0.2, 0.2);//based on my last assignment I found that this is a pretty good speed
    accel=new PVector (0.1, 0.1);//subject to change
  }//close constructor



  void oilParticle() {
    fill(#FCDE6E,100);
    h.setBackgroundColour(color(#F5B759,int(random(50,150))));
    h.ellipse(Opos.x, Opos.y, 20, 20);//ellipse because handy renderer doesnt know what a circle is
  }//close draw the oil particle

  //make the oil splash EVERYWHERE (hate when it does this btw)
  void oilMove() {
    //already assigned the PVector values for the speed and accel in the constructor
    speedr.x=speedr.x+accel.x; //speed increases
    speedr.y=speedr.y+accel.y;

    Opos.x= Opos.x+speedr.x;
    Opos.y= Opos.y+speedr.y;
  }//close oil movements
}//close oil class
