class Food {

  PVector Fpos;
  PVector speedr;//speed+direction


  //all my images!!!!
  PImage eggfry;
  PImage sausage;
  PImage steak;
  PImage tomato;
  PImage eels;
  PImage rice;
  PImage salmon;


  //declare array list
  ArrayList<PImage> FoodImage= new ArrayList<PImage>();

  //int value for the list
  int foodindex;
  
  float FoodX;
  float FoodY;

  //constructor
  Food( float FoodX, float FoodY) {
    //FoodX=mouseX;
    // FoodY=mouseY;
    Fpos= new PVector(FoodX,FoodY);
    speedr= new PVector(0.3, 0.3);////////////change if needed

    //loading images
    eggfry=loadImage("eggfry.png");
    sausage= loadImage("sosej.png");
    steak=loadImage("steak.png");
    rice=loadImage("friedrice.png");
    tomato=loadImage("tomaters.png");
    salmon=loadImage("salmon.png");
    eels=loadImage("eels.png");

    //making list
    FoodImage.add(eggfry);//0
    FoodImage.add(sausage);//1
    FoodImage.add(steak);//2
    FoodImage.add(tomato);//3
    FoodImage.add(rice);//4
    FoodImage.add(eels);//5
    FoodImage.add(salmon);//6

    foodindex=int(random(0, 6));//get only an int value
  }

  //images?
  void foodMenu() {
    image(FoodImage.get(foodindex), Fpos.x, Fpos.y);
  }//close the menu
}//close food class
