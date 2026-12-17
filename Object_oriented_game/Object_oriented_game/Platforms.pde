class Platform {
  PVector location;
  PVector size;
  PVector startPos;
  PVector endPos;
  PVector friction;
  float speed;
  //tracking stats for platform movement
  boolean movingToEnd = true;
  boolean isMoving = false;
  
    //Static platforms constructor 
    Platform(float x, float y, float w, float h){
    location = new PVector(x, y);
    size = new PVector(w, h);
    friction = new PVector(0, 0);
    }
    
    //moving Platform constructor
    Platform(float x, float y, float w, float h, float end1, float end2, float moveSpeed) {
    location = new PVector(x, y);
    size = new PVector(w, h);
    friction = new PVector(0, 0);
    startPos = new PVector(x, y);
    endPos = new PVector(end1, end2);
    speed = moveSpeed;
    isMoving = true;
    }
    void update() {
      if (!isMoving) return;
    
    
    PVector prevPos = location.copy();
    PVector target = movingToEnd ? endPos : startPos;
    PVector dir = PVector.sub(target, location);

    if (dir.mag() <= speed) {
      location.set(target);
      movingToEnd = !movingToEnd;
    } else {
      dir.normalize();
      dir.mult(speed);
      location.add(dir);
    }
    // Make platforms ridable by player
    friction = PVector.sub(location, prevPos);
  }
    void display(color staticCol, color movingCol) {
     //change the color for moving platforms
    if (isMoving) {
      fill(movingCol); 
    } else {
      fill(staticCol);
    }
    noStroke();
    rect(location.x, location.y, size.x, size.y);
    }
}
