Player p;
ArrayList<Platform> platforms;
// Tracking states for movement
  boolean jump = false;
  boolean goLeft = false;
  boolean goRight = false;

void setup() {
size(800,480);
p = new Player(30, 380, 20, 20);
platforms = new ArrayList<Platform>();

  // Ground and floating platforms
    //ground
  platforms.add(new Platform(0, 460, 800, 20));
  //platforms
  platforms.add(new Platform(0, 375, 700, 20));
  platforms.add(new Platform(260, 280, 80, 20));
  platforms.add(new Platform(130, 210, 80, 20));
  platforms.add(new Platform(0, 210, 80, 20));
  platforms.add(new Platform(80, 115, 80, 20));
  platforms.add(new Platform(180, 60, 80, 20));
  platforms.add(new Platform(330, 60, 80, 20));
  platforms.add(new Platform(480, 60, 80, 20));
   platforms.add(new Platform(630, 60, 170, 20));
}

void draw() {
  background(135, 206, 235);
  
  for (Platform p : platforms) {
    p.display();
  }

  //displays the player and updates player position
  p.update(platforms);
  p.display();
}

void keyPressed() {
  if (keyCode == LEFT || key == 'a' || key == 'A') goLeft = true;
  if (keyCode == RIGHT || key == 'd' || key == 'D') goRight = true;
  if (key == ' ' || keyCode == UP || key == 'w' || key == 'W') jump = true;
}


void keyReleased() {
  if (keyCode == LEFT || key == 'a' || key == 'A') goLeft = false;
  if (keyCode == RIGHT || key == 'd' || key == 'D') goRight = false;
  if (key == ' ' || keyCode == UP || key == 'w' || key == 'W') jump = false;
}
