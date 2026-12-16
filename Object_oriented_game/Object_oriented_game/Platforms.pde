class Platform {
  PVector location;
  PVector size;
    
    Platform(float x, float y, float w, float h){
    location = new PVector(x, y);
    size = new PVector(w, h);
    }
    
    void display() {
    fill(63, 155, 11);
    noStroke();
    rect(location.x, location.y, size.x, size.y);
    }
}
