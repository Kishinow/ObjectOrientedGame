class Spikes {
  PVector location;
  PVector velocity;
  PVector gravity;
  PVector size;
  float maxFallSpeed = 9;

  Spikes(float x, float y, float w, float h) {
    location = new PVector(x, y);
    velocity = new PVector(0, 1.5);
    gravity = new PVector(0, 0.25);
    size = new PVector(w, h);
  }

  void update() {
    velocity.add(gravity);
    velocity.y = min(velocity.y, maxFallSpeed);
    location.add(velocity);
  }

  boolean hitsPlatform(ArrayList<Platform> platforms) {
    for (Platform p : platforms) {
      if (location.x < p.location.x + p.size.x &&
          location.x + size.x > p.location.x &&
          location.y < p.location.y + p.size.y &&
          location.y + size.y > p.location.y) {
        return true;
      }
    }
    return false;
  }

  void display() {
    fill(235, 75, 95);
    noStroke();
    triangle(
      location.x, location.y,
      location.x + size.x, location.y,
      location.x + size.x * 0.5, location.y + size.y
    );
  }
}
