class Player {
  PVector spawnPoint;
  PVector location;
  PVector velocity;
  PVector gravity;
  PVector size;
  
  float moveSpeed = 5;
  float jumpHeight = -11;
  float maxFallSpeed = 15;
  
  // Tracking for jumping only when player is on a platform
  boolean isOnGround = false;
  Platform standingPlatform = null;

  Player(float x, float y, float w, float h) {
    // Initialize spawnPoint so respawn() doesn't crash
    spawnPoint = new PVector(x, y);
    location = new PVector(x, y);
    velocity = new PVector(0, 0);
    gravity = new PVector(0, 0.6);
    size = new PVector(w, h);
  }
  
  void respawn() {
    location = spawnPoint.copy();
    velocity.set(0, 0);
    standingPlatform = null;
    isOnGround = false;
  }
 
  // Updating controls for player
  void update(ArrayList<Platform> platforms) {
    // Carry player along with moving platform
    if (standingPlatform != null) {
      location.add(standingPlatform.friction);
    }
    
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
      standingPlatform = null;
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
    standingPlatform = null;
    
    for (Platform p : platforms) {
      if (overlaps(p)) {
        if (velocity.y >= 0 && prevBottom <= p.location.y + 6) {
          location.y = p.location.y - size.y;
          velocity.y = 0;
          isOnGround = true;
          standingPlatform = p;
        } else if (velocity.y < 0) {
          location.y = p.location.y + p.size.y;
          velocity.y = 0;
        }
      }
    }
  }
  
  // Collision check for platforms
  boolean overlaps(Platform p) {
    return overlaps(p.location, p.size);
  }

  // Overloaded collision check for enemies (using location and size PVectors)
  boolean overlaps(PVector otherPos, PVector otherSize) {
    return location.x < otherPos.x + otherSize.x &&
           location.x + size.x > otherPos.x &&
           location.y < otherPos.y + otherSize.y &&
           location.y + size.y > otherPos.y;
  }
  
  // Displaying the player
  void display() {
    fill(220, 20, 60);
    rect(location.x, location.y, size.x, size.y);
  }
}
