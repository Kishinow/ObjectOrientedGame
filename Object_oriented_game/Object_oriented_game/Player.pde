class Player {
  PVector position;
  PVector movement;
  PVector gravity;
  
  // Tracking states for movement
  boolean jump = false;
  boolean goLeft = false;
  boolean goRight = false;

  Player() {
    //Set inital position of player
  position = new PVector(30,360);
  movement = new PVector(0,0);
  gravity = new PVector(0,0.2);
  }
 
 //updating controls for players 
  void update() {
  // Jump controls 
  if (jump) {
  movement.y -= 0.5;
  } 
  else {
  movement.add(gravity);
  }
  }
  
  // Displaying the player
  void display() {
  rect(position.x, position.y, 20, 20);
  }
}
