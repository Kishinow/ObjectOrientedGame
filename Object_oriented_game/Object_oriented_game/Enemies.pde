class PatrolEnemy {
  PVector location;
  PVector velocity;
  PVector size;
  float minX;
  float maxX;

  PatrolEnemy(float x, float y, float w, float h, float minX, float maxX, float speed) {
    location = new PVector(x, y);
    velocity = new PVector(speed, 0);
    size = new PVector(w, h);
    this.minX = minX;
    this.maxX = maxX;
  }

  void update() {
    location.add(velocity);

    // Reverse direction at patrol boundaries
    if (location.x <= minX) {
      location.x = minX;
      velocity.x *= -1;
    } else if (location.x + size.x >= maxX) {
      location.x = maxX - size.x;
      velocity.x *= -1;
    }
  }

  void display() {
    fill(185, 95, 245);
    noStroke();
    rect(location.x, location.y, size.x, size.y, 5);

    // Simple eyes showing patrol direction
    fill(255);
    float eyeOffsetX = velocity.x >= 0 ? size.x * 0.65 : size.x * 0.2;
    rect(location.x + eyeOffsetX, location.y + 6, 5, 5);
  }
}
