class Goal {
  PVector location;
  PVector size;

  Goal(float x, float y, float w, float h) {
    location = new PVector(x, y);
    size = new PVector(w, h);
  }

  void display() {
    float pulse = sin(frameCount * 0.1) * 3;
    noStroke();
    fill(80, 235, 155, 90);
    rect(location.x - pulse, location.y - pulse, size.x + pulse * 2, size.y + pulse * 2, 8);

    fill(80, 235, 155);
    rect(location.x, location.y, size.x, size.y, 6);
  }
}
