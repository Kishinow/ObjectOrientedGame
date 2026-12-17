Player player;
Goal goal;
ArrayList<Platform> platforms;
ArrayList<Spikes> fallingHazards;
ArrayList<PatrolEnemy> patrollers;

// Tracking states for movement
boolean jump = false;
boolean goLeft = false;
boolean goRight = false;
int currentLevel = 1;
int totalLevels = 4;
int spawnInterval = 90;
int hitsTaken = 0;
int score = 0;

int transitionTimer = 0;
boolean gameWon = false;

// Level color theme variables
color bgColor;
color staticPlatColor;
color movingPlatColor;

void setup() {
  size(800, 480);
  player = new Player(30, 380, 20, 20);
  platforms = new ArrayList<Platform>();
  fallingHazards = new ArrayList<Spikes>();
  patrollers = new ArrayList<PatrolEnemy>();

 levelLoad(currentLevel);
}

void spawnPatrollers() {
  patrollers.clear();
  // Patroller walking across the middle-right section of the ground (y = 460 - 28)
  patrollers.add(new PatrolEnemy(320, 460 - 28, 32, 28, 280, 620, 1.8));
}

void levelLoad(int lvl) {
  platforms.clear();
  patrollers.clear();
  
  if (lvl == 1) {
  // Level 1 color themes
   bgColor = color(135, 206, 235);
    staticPlatColor = color(63, 155, 11);
    movingPlatColor = color(240, 165, 75);

    spawnInterval = 110;
    player.setSpawn(60, 400);
    
    //Level 1 platforms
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
    patrollers.add(new PatrolEnemy(320, 460 - 28, 32, 28, 240, 620, 1.5));
    goal = new Goal(680, 8, 36, 52);

  } else if (lvl == 2) {
    // Level 2  color themes
    bgColor = color(92, 172, 206);
    staticPlatColor = color(31, 59, 77);
    movingPlatColor = color(65, 61, 69);

    spawnInterval = 90;
    player.setSpawn(50, 380);

    // Static platforms
    platforms.add(new Platform(0, 430, 260, 50));
    platforms.add(new Platform(540, 430, 260, 50));
    platforms.add(new Platform(110, 330, 130, 20));
    platforms.add(new Platform(400, 100, 130, 20));
    platforms.add(new Platform(100, 100, 130, 20));
    //moving platforms
    platforms.add(new Platform(280, 290, 120, 20, 450, 290, 2.0));
    platforms.add(new Platform(630, 360, 120, 20, 630, 170, 1.8));

    patrollers.add(new PatrolEnemy(120, 330 - 28, 28, 28, 110, 240, 1.2));
    patrollers.add(new PatrolEnemy(560, 430 - 28, 32, 28, 540, 780, 1.8));
    goal = new Goal(50, 12, 36, 52);

  } else if (lvl == 3) {
    // Level 3  color themes
    bgColor = color(46, 28, 48);
    staticPlatColor = color(140, 82, 95);
    movingPlatColor = color(250, 135, 90);

    spawnInterval = 75;
    player.setSpawn(60, 360);

    platforms.add(new Platform(0, 430, 800, 50));
    platforms.add(new Platform(140, 350, 120, 20));
    platforms.add(new Platform(340, 285, 110, 20, 500, 285, 2.2));
    platforms.add(new Platform(150, 215, 130, 20));
    platforms.add(new Platform(360, 145, 130, 20));
    platforms.add(new Platform(580, 110, 170, 20));

    patrollers.add(new PatrolEnemy(250, 430 - 28, 32, 28, 200, 650, 2.3));
    patrollers.add(new PatrolEnemy(160, 215 - 28, 28, 28, 150, 280, 1.4));
    goal = new Goal(680, 58, 36, 52);

  } else if (lvl == 4) {
    // Level 4 color themes
    bgColor = color(38, 20, 24);
    staticPlatColor = color(120, 48, 55);
    movingPlatColor = color(255, 160, 55);

    spawnInterval = 60;
    player.setSpawn(40, 360);

    platforms.add(new Platform(0, 430, 170, 50));
    platforms.add(new Platform(210, 370, 100, 20, 210, 230, 2.1));
    platforms.add(new Platform(350, 250, 150, 20));
    platforms.add(new Platform(530, 320, 100, 20, 620, 320, 2.4));
    platforms.add(new Platform(650, 190, 130, 20));

    patrollers.add(new PatrolEnemy(360, 250 - 28, 28, 28, 350, 500, 2.0));
    patrollers.add(new PatrolEnemy(660, 190 - 28, 28, 28, 650, 780, 1.6));
    goal = new Goal(710, 138, 36, 52);
  }

  player.respawn();
}

void draw() {
  background(bgColor);
  
  // Victory screen after clearing Level 4
  if (gameWon) {
    drawBanner("YOU BEAT ALL 4 LEVELS!", "Final Score: " + score + "   |   Hits: " + hitsTaken + "\nPress R to Play Again");
    return;
  }

  // Brief pause banner between levels
  if (transitionTimer > 0) {
    for (Platform p : platforms) p.display(staticPlatColor, movingPlatColor);
    goal.display();
    player.display();
    drawBanner("LEVEL " + currentLevel + " COMPLETE!", "Get ready for Level " + (currentLevel + 1) + "...");
    transitionTimer--;
    if (transitionTimer == 0) {
      currentLevel++;
      levelLoad(currentLevel);
    }
    return;
  }

  // Spawn falling hazards periodically
  if (frameCount % spawnInterval == 0) {
    float spawnX = random(20, width - 44);
    fallingHazards.add(new Spikes(spawnX, -24, 24, 24));
  }

  //Update and draw platforms
  for (Platform p : platforms) {
    p.update();
    p.display(staticPlatColor, movingPlatColor);
  }

// Goal portal display
  goal.display();


  // Track player's previous vertical position for stomp detection
  float prevPlayerBottom = player.location.y + player.size.y;

  // Update and draw player
  player.update(platforms);
  player.display();

 // Check if player fell into a bottomless pit
  if (player.location.y > height) {
    hitsTaken++;
    levelLoad(currentLevel);
    return;
  }

  // Check if player reached the level goal
  if (player.overlaps(goal.location, goal.size)) {
    score += 250;
    if (currentLevel < totalLevels) {
      transitionTimer = 75;
    } else {
      gameWon = true;
    }
    return;
  }

  // Update, draw, and check collisions for patrolling enemies
  for (int i = patrollers.size() - 1; i >= 0; i--) {
    PatrolEnemy pe = patrollers.get(i);
    pe.update();
    pe.display();

    if (player.overlaps(pe.location, pe.size)) {
      // Checks if player make contact
      if (player.velocity.y > 0 && prevPlayerBottom <= pe.location.y + pe.size.y * 0.55) {
        patrollers.remove(i);
        player.velocity.y = -9.5; // Bounce off Spikes
        score += 100;
      } else {
        // Side or bottom hit damages player
        hitsTaken++;
         levelLoad(currentLevel);
        break;
      }
    }
  }

  // 5. Update, draw, and check collisions for falling hazards
  for (int i = fallingHazards.size() - 1; i >= 0; i--) {
    Spikes e = fallingHazards.get(i);
    e.update();
    e.display();

    if (player.overlaps(e.location, e.size)) {
      hitsTaken++;
      levelLoad(currentLevel);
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

void drawBanner(String title, String subtitle) {
  fill(15, 18, 26, 200);
  rect(0, 0, width, height);

  textAlign(CENTER, CENTER);
  fill(90, 235, 165);
  textSize(32);
  text(title, width * 0.5, height * 0.44);

  fill(230);
  textSize(18);
  text(subtitle, width * 0.5, height * 0.56);
  textAlign(LEFT, BASELINE);
}

void keyPressed() {
  if (keyCode == LEFT || key == 'a' || key == 'A') goLeft = true;
  if (keyCode == RIGHT || key == 'd' || key == 'D') goRight = true;
  if (key == ' ' || keyCode == UP || key == 'w' || key == 'W') jump = true;
  if ((key == 'r' || key == 'R') && gameWon) {
    score = 0;
    hitsTaken = 0;
    currentLevel = 1;
    gameWon = false;
    fallingHazards.clear();
    levelLoad(currentLevel);
  }
}

void keyReleased() {
  if (keyCode == LEFT || key == 'a' || key == 'A') goLeft = false;
  if (keyCode == RIGHT || key == 'd' || key == 'D') goRight = false;
  if (key == ' ' || keyCode == UP || key == 'w' || key == 'W') jump = false;
}
