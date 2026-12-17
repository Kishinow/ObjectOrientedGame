class Player {
  PVector spawnPoint;
  PVector location;
  PVector velocity;
  PVector gravity;
  PVector size;

  float moveSpeed = 4.5;
  float jumpForce = -12.5;
  float maxFallSpeed = 16;
  boolean onGround = false;
  Platform standingPlatform = null;

  Player(float x, float y, float w, float h) {
    spawnPoint = new PVector(x, y);
    location = spawnPoint.copy();
    velocity = new PVector(0, 0);
    gravity = new PVector(0, 0.6);
    size = new PVector(w, h);
  }

  void setSpawn(float x, float y) {
    spawnPoint.set(x, y);
  }

  void respawn() {
    location = spawnPoint.copy();
    velocity.set(0, 0);
    standingPlatform = null;
    onGround = false;
  }

 void update(ArrayList<Platform> platforms) {
    if (standingPlatform != null) {
      location.add(standingPlatform.friction);
    }

    velocity.x = 0;
    if (goLeft) velocity.x -= moveSpeed;
    if (goRight) velocity.x += moveSpeed;

    if (jump && onGround) {
      velocity.y = jumpForce;
      onGround = false;
      standingPlatform = null;
    }

    velocity.add(gravity);
    velocity.y = min(velocity.y, maxFallSpeed);

    // Horizontal movement & collision
    location.x += velocity.x;
    location.x = constrain(location.x, 0, width - size.x);
    for (Platform p : platforms) {
      if (overlaps(p.location, p.size)) {
        if (velocity.x > 0) location.x = p.location.x - size.x;
        else if (velocity.x < 0) location.x = p.location.x + p.size.x;
      }
    }

    // Vertical movement & collision
    float prevBottom = location.y + size.y;
    location.y += velocity.y;
    onGround = false;
    standingPlatform = null;

    for (Platform p : platforms) {
      if (overlaps(p.location, p.size)) {
        float landingTolerance = 8 + abs(p.friction.y);
        if (velocity.y >= 0 && prevBottom <= p.location.y + landingTolerance) {
          location.y = p.location.y - size.y;
          velocity.y = 0;
          onGround = true;
          standingPlatform = p;
        } else if (velocity.y < 0) {
          location.y = p.location.y + p.size.y;
          velocity.y = 0;
        }
      }
    }
  }

  boolean overlaps(PVector otherLoc, PVector otherSize) {
    return location.x < otherLoc.x + otherSize.x &&
           location.x + size.x > otherLoc.x &&
           location.y < otherLoc.y + otherSize.y &&
           location.y + size.y > otherLoc.y;
  }
  
  // Displaying the player
  void display() {
    fill(220, 20, 60);
    rect(location.x, location.y, size.x, size.y);
  }
}
