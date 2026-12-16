class Enemy{
  PVector location;
  PVector velocity;
  PVector size;
  float start;
  float finish;


    Enemy(float x, float y, float w, float h, float leftBound, float rightBound, float moveSpeed) {
    location = new PVector(x, y);
    velocity = new PVector(moveSpeed, 0);
    size = new PVector(w, h);
    start = leftBound;
    finish = rightBound;
  }
  
  void update() {
    location.add(velocity);
    
     if (location.x <= start) {
      location.x = start;
      velocity.x *= -1;
    } else if (location.x + size.x >= finish) {
      location.x = finish - size.x;
      velocity.x *= -1;
    }
  }

void display() {
    fill(185, 95, 245);
    noStroke();
    rect(location.x, location.y, size.x, size.y, 5);

    fill(255);
    float Eye = velocity.x >= 0 ? size.x * 0.65 : size.x * 0.2;
    rect(location.x + Eye, location.y + 6, 5, 5);
  }
}
