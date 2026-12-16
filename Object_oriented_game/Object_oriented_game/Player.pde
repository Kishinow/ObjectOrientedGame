class Player {
  PVector location;
  PVector velocity;
  PVector gravity;
  PVector size;
  
  float moveSpeed = 5;
  float jumpHeight = -11;
  float maxFallSpeed = 15;
  
  // Tracking for jumping only when player is on a platform
  boolean isOnGround = false;

  Player(float x, float y, float w, float h) {
    // Set initial location of player
    location = new PVector(x, y);
    velocity = new PVector(0, 0);
    gravity = new PVector(0, 0.6);
    size = new PVector(w, h);
  }
 
  // Updating controls for player
  void update(ArrayList<Platform> platforms) {
    // Character horizontal velocity
    velocity.x = 0;
    
    if (goLeft) {
      velocity.x -= moveSpeed;
    }
    if (goRight) {
      velocity.x += moveSpeed;
    }
      
    // Jump only when player is on the ground
    if (jump && isOnGround) {
      velocity.y = jumpHeight;
      isOnGround = false;
    }
   
    // Add gravity vector and cap maximum fall speed
    velocity.add(gravity);
    velocity.y = min(velocity.y, maxFallSpeed);
  
    // Horizontal velocity & collision
    location.x += velocity.x;
    location.x = constrain(location.x, 0, width - size.x);
    for (Platform p : platforms) {
      if (overlaps(p)) {
        if (velocity.x > 0) location.x = p.location.x - size.x;
        else if (velocity.x < 0) location.x = p.location.x + p.size.x;
      }
    }
    
    // Jump velocity and collision with platforms 
    float prevBottom = location.y + size.y;
    location.y += velocity.y;
    isOnGround = false;
    
    for (Platform p : platforms) {
      if (overlaps(p)) {
        if (velocity.y >= 0 && prevBottom <= p.location.y + 6) {
          location.y = p.location.y - size.y;
          velocity.y = 0;
          isOnGround = true;
        } else if (velocity.y < 0) {
          location.y = p.location.y + p.size.y;
          velocity.y = 0;
        }
      }
    }
  }
  
  boolean overlaps(Platform p) {
    return location.x < p.location.x + p.size.x &&
           location.x + size.x > p.location.x &&
           location.y < p.location.y + p.size.y &&
           location.y + size.y > p.location.y;
  }
  
  // Displaying the player
  void display() {
    fill(220, 20, 60);
    rect(location.x, location.y, size.x, size.y);
  }
}
