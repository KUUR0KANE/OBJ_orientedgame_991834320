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
}//close oil class
