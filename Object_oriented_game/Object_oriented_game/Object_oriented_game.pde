Player player;
ArrayList<Platform> platforms;
ArrayList<Enemy> fallingHazards;
ArrayList<PatrolEnemy> patrollers;

// Tracking states for movement
boolean jump = false;
boolean goLeft = false;
boolean goRight = false;

int spawnInterval = 90;
int hitsTaken = 0;
int score = 0;

void setup() {
  size(800, 480);
  player = new Player(30, 380, 20, 20);
  platforms = new ArrayList<Platform>();
  fallingHazards = new ArrayList<Enemy>();
  patrollers = new ArrayList<PatrolEnemy>();

  // Ground and floating platforms
  // Ground
  platforms.add(new Platform(0, 460, 800, 20));
  // Static platforms
  platforms.add(new Platform(0, 375, 700, 20));
  platforms.add(new Platform(260, 280, 80, 20));
  platforms.add(new Platform(130, 210, 80, 20));
  platforms.add(new Platform(0, 210, 80, 20));
  platforms.add(new Platform(80, 115, 80, 20));
  platforms.add(new Platform(180, 60, 80, 20));
  platforms.add(new Platform(330, 60, 80, 20));
  platforms.add(new Platform(480, 60, 80, 20));
  platforms.add(new Platform(630, 60, 170, 20));
  // Horizontally moving platform (x: 390 to 590)
  platforms.add(new Platform(390, 290, 80, 20, 590, 290, 2.0));

  // Spawn in ground enemies
  spawnPatrollers();
}

void spawnPatrollers() {
  patrollers.clear();
  // Patroller walking across the middle-right section of the ground (y = 460 - 28)
  patrollers.add(new PatrolEnemy(320, 460 - 28, 32, 28, 280, 620, 1.8));
}

void draw() {
  background(135, 206, 235);

  // Spawn falling hazards periodically
  if (frameCount % spawnInterval == 0) {
    float spawnX = random(20, width - 44);
    fallingHazards.add(new Enemy(spawnX, -24, 24, 24));
  }

  //Update and draw platforms
  for (Platform p : platforms) {
    p.update();
    p.display();
  }

  // Track player's previous vertical position for stomp detection
  float prevPlayerBottom = player.location.y + player.size.y;

  // Update and draw player
  player.update(platforms);
  player.display();

  // Update, draw, and check collisions for patrolling enemies
  for (int i = patrollers.size() - 1; i >= 0; i--) {
    PatrolEnemy pe = patrollers.get(i);
    pe.update();
    pe.display();

    if (player.overlaps(pe.location, pe.size)) {
      // Checks if player is falling onto the top of the enemy
      if (player.velocity.y > 0 && prevPlayerBottom <= pe.location.y + pe.size.y * 0.55) {
        patrollers.remove(i);
        player.velocity.y = -9.5; // Bounce off enemy
        score += 100;
      } else {
        // Side or bottom hit damages player
        hitsTaken++;
        player.respawn();
        fallingHazards.clear();
        spawnPatrollers();
        break;
      }
    }
  }

  // 5. Update, draw, and check collisions for falling hazards
  for (int i = fallingHazards.size() - 1; i >= 0; i--) {
    Enemy e = fallingHazards.get(i);
    e.update();
    e.display();

    if (player.overlaps(e.location, e.size)) {
      hitsTaken++;
      player.respawn();
      fallingHazards.clear();
      spawnPatrollers();
      break;
    }

    if (e.location.y > height || e.hitsPlatform(platforms)) {
      fallingHazards.remove(i);
    }
  }

  // Simple HUD
  fill(230);
  textSize(16);
  text("Score: " + score + "   Deaths: " + hitsTaken, 16, 28);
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
