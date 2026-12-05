class Food{
  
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
  
  
  //constructor
  Food(float FoodX, float FoodY){
    Fpos= new PVector(FoodX, FoodY);
    speedr= new PVector(0.3,0.3);////////////change if needed
  }
  
  //images?
  void foodMenu(){
    eggfry=loadImage("eggfry.png");
    sausage= loadImage("sosej.png");
    steak=loadImage("steak.png");
    rice=loadImage("friedrice.png");
    tomato=loadImage("tomaters.png");
    salmon=loadImage("salmon.png");
    eels=loadImage("eels.png");
    
    
    
    
    
    
    
    
    
    
    
    
  }//close the menu
  //Import the sprites for the food
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}//close food class
