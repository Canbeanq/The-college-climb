// ============================================================
// THE COLLEGE CLIMB  -  combined sketch
// Plan your 168 hours each week, then climb to the next camp
// in a platforming level (2 levels, stored in arrays).
//
// Put these files in a folder named "data" next to this sketch:
//   mountain.png, player.png, platform_.png, coin_.png
// (Assets: https://drive.google.com/drive/folders/1zcIXtAC27vk4cGV0bXtSXd6EhIhnXZ3G)
// If an image is missing the game draws simple shapes instead.
//
// Save this file in a folder called College_Climb.
// ============================================================

/** Devs: Jason Porter(jporter4@umbc.edu), Jesse Cook(jcook9@umbc.edu), Malachi Evans(mevans6@umbc.edu), Moses Nelson(ox07490@umbc.edu), Yonatan Negatu(yonatan1@umbc.edu)

**date 12/07/26

**class: COMP101 4101

** input wasd and arrow keys

** description: adjust the hours you spend on specific activities, which will adjust your stats

** these stats affect how you perform in your platformer

**/


import processing.sound.*;

SoundFile backgroundMusic;

final int TOTAL_HOURS = 168;
final int MAX_WEEKS = 15;
int startTime;
int levelTime;

// load the assets 

PImage coin, homework, food, player, sleep, party;



// ---------- game state ----------
String screen = "start";   // start, planner, platformer, summary, end
int intWeeks, intGrades, intHappiness, intHealth, intMoney, brokeWeeks;
int[] hours = new int[5];  // sleep, classes, study, work, friends/free time
String[] labels = {"Sleep / self-care", "Classes", "Study", "Work", "Friends / free time"};
int intplayerX, intplayerY;      // position on the mountain map
// THE COLLEGE CLIMB
// A game about surviving 15 weeks of college. Each week you
// split your 168 hours between sleep, classes, study, work,
// and friends, then play two platforming levels to reach the
// next camp up the mountain. Your choices change your grades,
// happiness, health, and money, and coins you collect earn
// extra cash. Random SURPRISE EXAM levels can pop up with a
// 15-second timer: pass for bonus grades, fail and lose some.
// Keep your stats up and reach the summit in week 15 to win!

final int TOTAL_HOURS = 168;
final int MAX_WEEKS = 15;

// ---------- game state ----------
String screen = "start";   // start, planner, platformer, examIntro, summary, end
int intWeeks, intGrades, intHappiness, intHealth, intMoney, brokeWeeks;
int[] hours = new int[5];
String[] labels = {"Sleep / self-care", "Classes", "Study", "Work", "Friends / free time"};
int intplayerX, intplayerY;

boolean gameOver = false;
boolean won = false;
String endMessage = "";
String[] summaryLines = new String[6];

// ---------- images ----------
PImage mountainImg, playerImg, platformImg, coinImg;
String[] summaryLines = new String[7];

// ---------- images ----------
PImage mountainImg, playerImg, platformImg, coinImg;
PImage imgStart, imgOther;   // embedded backgrounds

// ---------- platformer: movement ----------
float charX, charY;
int charLength = 40;
int charHeight = 40;
int ground = 550;
float jumpSpeed = 0;
float walkSpeed = 4;
float gravity = 0.6;
float jumpStrength = -13.0;
boolean onGround = false;
boolean walkL = false;
boolean walkR = false;

// ---------- platformer: level data (ARRAYS) ----------
// levelPlats[level][platform] = {x, y, width, height}
int[][][] levelPlats = {
  { // LEVEL 1
    {150, 470, 120, 20},
    {320, 400, 120, 20},
    {500, 330, 120, 20},
    {650, 260, 120, 20}
  },
  { // LEVEL 2 (more platforms, higher climb)
  { // LEVEL 2
    {100, 480, 100, 20},
    {260, 420,  90, 20},
    { 80, 340,  90, 20},
    {250, 270,  90, 20},
    {430, 330,  90, 20},
    {590, 260,  90, 20},
    {680, 170, 100, 20}
  }
};

// levelCoins[level][coin] = {x, y}
int[][][] levelCoins = {
  { {190, 430}, {360, 360}, {540, 290}, {670, 220}, {420, 510} },
  { {130, 440}, {290, 380}, {110, 300}, {280, 230}, {460, 290}, {620, 220} }
};

// levelGoal[level] = {x, y} of the camp flag (30 wide, 60 tall)
int[][] levelGoal  = { {730, 200}, {740, 110} };
// levelStart[level] = {x, y} where the player starts
int[][] levelStart = { {50, 510}, {50, 510} };

int currentLevel = 0;
boolean[] got;         // which coins were collected this level
int[][] levelGoal  = { {730, 200}, {740, 110} };
int[][] levelStart = { {50, 510}, {50, 510} };

// ---------- SURPRISE EXAM LEVELS (ARRAYS) ----------
String[] examNames = {"Midterm", "Pop Quiz", "Final Exam", "Lab Practical"};
int[] examSeconds  = {15, 15, 15, 15};   // time limit for each exam

int[][][] examPlats = {
  { // EXAM 1: Midterm (staircase)
    {120, 480, 100, 20},
    {260, 420, 100, 20},
    {400, 360, 100, 20},
    {540, 300, 100, 20},
    {670, 240, 100, 20}
  },
  { // EXAM 2: Pop Quiz (zig-zag)
    {100, 470, 90, 20},
    {250, 400, 90, 20},
    {100, 330, 90, 20},
    {250, 260, 90, 20},
    {420, 200, 90, 20},
    {580, 260, 90, 20},
    {690, 190, 90, 20}
  },
  { // EXAM 3: Final Exam (small platforms)
    {130, 490, 70, 20},
    {280, 450, 70, 20},
    {430, 410, 70, 20},
    {580, 370, 70, 20},
    {700, 310, 80, 20},
    {560, 250, 70, 20},
    {690, 190, 90, 20}
  },
  { // EXAM 4: Lab Practical (tall climb)
    {150, 470, 200, 20},
    {420, 410,  60, 20},
    {560, 340,  60, 20},
    {680, 270,  70, 20},
    {540, 200,  60, 20},
    {680, 130, 100, 20}
  }
};
int[][][] examCoins = { {}, {}, {}, {} };   // no coins in exams
int[][] examGoal  = { {730, 180}, {740, 130}, {740, 130}, {740, 70} };
int[][] examStart = { {50, 510}, {50, 510}, {50, 510}, {50, 510} };

boolean inExam = false;
int examIdx = 0;
int examTimeLeft = 0;          // in frames
int pendingNext = 0;           // regular level to go to after the exam
boolean examDoneThisWeek = false;
int examGradeDelta = 0;
String examResultLine = "";
float examChance = 0.4;        // chance an exam appears after a level

int currentLevel = 0;
boolean[] got;
int coinsThisWeek = 0;
boolean debugHitboxes = false;

// ============================================================
void setup() {
  size(800, 600);
// EMBEDDED IMAGES (base64 JPEG text)
// ============================================================
String[] IMG1 = {
  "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"
};

String[] IMG2 = {
  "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"
};

// turns a base64 JPEG string into a PImage
PImage decodeImage(String b64) {
  try {
    byte[] bytes = java.util.Base64.getDecoder().decode(b64);
    java.awt.image.BufferedImage bi =
      javax.imageio.ImageIO.read(new java.io.ByteArrayInputStream(bytes));
    PImage img = createImage(bi.getWidth(), bi.getHeight(), RGB);
    img.loadPixels();
    bi.getRGB(0, 0, img.width, img.height, img.pixels, 0, img.width);
    img.updatePixels();
    return img;
  } catch (Exception e) {
    println("Could not decode embedded image: " + e);
    return null;
  }
}

// ============================================================
void setup() {
  size(800, 600);
  frameRate(60);
  imgStart = decodeImage(join(IMG1, ""));
  imgOther = decodeImage(join(IMG2, ""));
  // scale the backgrounds ONCE here so drawing them is fast
  if (imgStart != null) imgStart.resize(width, height);
  if (imgOther != null) imgOther.resize(width, height);
  mountainImg = loadImage("mountain.png");
  playerImg   = loadImage("player.png");
  platformImg = loadImage("platform_.png");
  coinImg     = loadImage("coin_.png");
  resetGame();
  
  backgroundMusic = new SoundFile(this, "song.mp3");

  backgroundMusic.amp(0.15);
  backgroundMusic.loop();
    
  coin = loadImage("coin.png");
  player = loadImage("player.png");
  party = loadImage("party.png");
  food = loadImage("food.png");
  sleep = loadImage("sleep.png");
  homework = loadImage("homework.png");
}

// sets week back to 1, stats to starting values, goes to start screen
}

void resetGame() {
  intWeeks = 1;
  intGrades = 75;
  intHappiness = 70;
  intHealth = 80;
  intMoney = 500;
  brokeWeeks = 0;
  hours[0] = 56; hours[1] = 15; hours[2] = 10; hours[3] = 10; hours[4] = 20;
  intplayerX = 50;
  intplayerY = height - 100;
  gameOver = false;
  won = false;
  inExam = false;
  screen = "start";
}

int totalHours() {
  int t = 0;
  for (int h : hours) t += h;
  return t;
}

void draw() {
  if (screen.equals("start"))          drawStartScreen();
  else if (screen.equals("planner"))   drawWeekPlanner();
  else if (screen.equals("platformer")) drawPlatformer();
  else if (screen.equals("summary"))   drawSummary();
  else if (screen.equals("end"))       drawEndScreen();
  
 
  if (screen.equals("start"))           drawStartScreen();
  else if (screen.equals("planner"))    drawWeekPlanner();
  else if (screen.equals("platformer")) drawPlatformer();
  else if (screen.equals("examIntro"))  drawExamIntro();
  else if (screen.equals("summary"))    drawSummary();
  else if (screen.equals("end"))        drawEndScreen();
  time(intHealth);
}

// draws a full-screen background image with a dark overlay
void drawBg(PImage img, int overlayAlpha) {
  if (img != null) {
    image(img, 0, 0);   // already scaled to the window size in setup()
  } else {
    background(40, 40, 80);
  }
  noStroke();
  fill(0, overlayAlpha);
  rect(0, 0, width, height);
}

// ============================================================
// SCREENS
// ============================================================
void drawStartScreen() {
  background(70, 60, 120);
  drawBg(imgStart, 130);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(56);
  text("THE COLLEGE CLIMB", width / 2, 120);
  textSize(20);
  text("Reach the top of the mountain by surviving 15 weeks of college.", width / 2, 210);
  text("Each week, split your 168 hours between sleep, class, study, work, and fun.", width / 2, 245);
  text("Then climb to the next camp. Keep your grades, health, and money alive!", width / 2, 280);
  text("Left/Right arrows to move, UP or SPACE to jump. Clear 2 levels each week.", width / 2, 330);
  drawButton("START", 300, 380, 200, 60, 28);
}

void drawWeekPlanner() {
  background(40, 40, 80);
  text("Arrows or A/D to move, UP / W / SPACE to jump. Clear 2 levels each week.", width / 2, 315);
  text("Watch out for SURPRISE EXAMS!", width / 2, 345);
  drawButton("START", 300, 400, 200, 60, 28);
}

void drawWeekPlanner() {
  drawBg(imgOther, 170);
  fill(255);
  textAlign(LEFT, CENTER);
  textSize(32);
  text("Week " + intWeeks + " of " + MAX_WEEKS, 30, 40);

  int hoursLeft = TOTAL_HOURS - totalHours();
  textSize(22);
  if (hoursLeft < 0) fill(255, 80, 80); else fill(255);
  text("Hours left: " + hoursLeft, 30, 90);

  textSize(20);
  for (int i = 0; i < labels.length; i++) {
    int rowY = 150 + i * 60;
    fill(255);
    textAlign(LEFT, CENTER);
    text(labels[i], 30, rowY + 20);

    // minus button
    fill(235, 90, 80);
    stroke(0);
    strokeWeight(2);
    rect(300, rowY, 40, 40);
    fill(0);
    textAlign(CENTER, CENTER);
    textSize(28);
    text("-", 320, rowY + 18);

    // hours
    fill(255);
    textSize(20);
    text(hours[i], 360, rowY + 20);

    // plus button
    fill(130, 220, 90);
    stroke(0);
    strokeWeight(2);
    rect(380, rowY, 40, 40);
    fill(0);
    textSize(28);
    text("+", 400, rowY + 19);
  }

  drawButton("Next Week", 250, 500, 180, 50, 22);

  drawStats();
  drawMountain();
}

// stat bars on the right side of the planner
void drawStats() {
  String[] names = {"Grades", "Happiness", "Health", "Money ($" + intMoney + ")"};
  float[] vals = {intGrades, intHappiness, intHealth, constrain(intMoney / 10.0, 0, 100)};
  for (int i = 0; i < names.length; i++) {
    float x = 470;
    float y = 100 + i * 55;
    fill(255);
    noStroke();
    textAlign(LEFT, CENTER);
    textSize(16);
    text(names[i], x, y - 15);
    stroke(0);
    strokeWeight(2);
    fill(245);
    rect(x, y, 280, 14);
    noStroke();
    if (i == 0) fill(90, 160, 255);
    else if (i == 1) fill(255, 210, 80);
    else if (i == 2) fill(120, 220, 120);
    else fill(120, 200, 120);
    rect(x, y, map(constrain(vals[i], 0, 100), 0, 100, 0, 280), 14);
  }
}

// mountain map with a marker that climbs a little each week
void drawMountain() {
  float mx = 450, my = 340, mw = 330, mh = 240;
  if (mountainImg != null) {
    image(mountainImg, mx, my, mw, mh);
  } else {
    stroke(0);
    strokeWeight(2);
    fill(110, 120, 140);
    triangle(mx, my + mh, mx + mw * 0.6, my, mx + mw, my + mh);
    fill(255);
    triangle(mx + mw * 0.6 - 35, my + 50, mx + mw * 0.6, my, mx + mw * 0.6 + 35, my + 50);
  }
  float t = (intWeeks - 1) / (float) MAX_WEEKS;
  intplayerX = int(mx + 30 + t * (mw * 0.6 - 30));
  intplayerY = int(my + mh - 20 - t * (mh - 20));
  if (playerImg != null) {
    imageMode(CENTER);
    image(playerImg, intplayerX, intplayerY, 28, 28);
    imageMode(CORNER);
  } else {
    fill(255, 140, 90);
    stroke(0);
    ellipse(intplayerX, intplayerY, 18, 18);
  }
}

void drawSummary() {
  background(40, 40, 80);
// weekly stats screen (uses image 1)
void drawSummary() {
  drawBg(imgStart, 150);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(36);
  text("Week " + intWeeks + " complete!", width / 2, 90);
  textSize(22);
  for (int i = 0; i < summaryLines.length; i++) {
    if (summaryLines[i] != null) text(summaryLines[i], width / 2, 160 + i * 40);
    if (summaryLines[i] != null) text(summaryLines[i], width / 2, 150 + i * 40);
  }
  drawButton(gameOver ? "See result" : "Continue", 300, 480, 200, 60, 24);
}

void drawEndScreen() {
  background(won ? color(60, 120, 80) : color(120, 50, 60));
  drawBg(imgOther, 0);
  noStroke();
  if (won) fill(60, 120, 80, 190); else fill(120, 50, 60, 190);
  rect(0, 0, width, height);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(48);
  text(won ? "YOU REACHED THE SUMMIT!" : "GAME OVER", width / 2, 150);
  textSize(22);
  text(endMessage, width / 2, 230);
  text("Final: Grades " + intGrades + "  Happiness " + intHappiness + "  Health " + intHealth + "  Money $" + intMoney, width / 2, 290);
  drawButton("Play Again", 300, 380, 200, 60, 24);
}

// ============================================================
// PLATFORMER
// ============================================================
// starts the gameplay for a week: level 1 first, then level 2
void startWeekGameplay() {
  coinsThisWeek = 0;
  loadLevel(0);
}

// loads one level from the arrays and puts the player at its start
void loadLevel(int lvl) {
  currentLevel = lvl;
  got = new boolean[levelCoins[currentLevel].length];
  charX = levelStart[currentLevel][0];
  charY = levelStart[currentLevel][1];
// intro card shown right before a surprise exam
void drawExamIntro() {
  drawBg(imgOther, 0);
  noStroke();
  fill(150, 20, 20, 190);
  rect(0, 0, width, height);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(52);
  text("SURPRISE EXAM!", width / 2, 130);
  textSize(34);
  text(examNames[examIdx], width / 2, 200);
  textSize(22);
  text("Reach the flag in " + examSeconds[examIdx] + " seconds!", width / 2, 260);
  text("Pass: +6 grades        Fail: -8 grades", width / 2, 300);
  drawButton("Begin Exam", 300, 380, 200, 60, 24);
}

// ============================================================
// PLATFORMER
// ============================================================
// helpers that return the data for whichever level is active
int[][] curPlats() { return inExam ? examPlats[examIdx] : levelPlats[currentLevel]; }
int[][] curCoins() { return inExam ? examCoins[examIdx] : levelCoins[currentLevel]; }
int[]   curGoal()  { return inExam ? examGoal[examIdx]  : levelGoal[currentLevel]; }
int[]   curStart() { return inExam ? examStart[examIdx] : levelStart[currentLevel]; }

void startWeekGameplay() {
  coinsThisWeek = 0;
  examDoneThisWeek = false;
  examGradeDelta = 0;
  examResultLine = "";
  loadLevel(0);
}

// puts the player at the start of the active level
void placePlayer() {
  got = new boolean[curCoins().length];
  charX = curStart()[0];
  charY = curStart()[1];
  jumpSpeed = 0;
  onGround = false;
  walkL = false;
  walkR = false;
  screen = "platformer";
  startTime = millis();
  
  // loads the timer that calculates the time the player has in the level
 
}

void drawPlatformer() {
  background(135, 190, 235);
}

void loadLevel(int lvl) {
  inExam = false;
  currentLevel = lvl;
  placePlayer();
  screen = "platformer";
}

// picks a random exam and shows the intro card
void startExam(int nextLevel) {
  inExam = true;
  examDoneThisWeek = true;
  examIdx = int(random(examNames.length));
  pendingNext = nextLevel;
  examTimeLeft = examSeconds[examIdx] * 60;
  placePlayer();
  screen = "examIntro";
}

// goes to the next regular level, or ends the week
void advance(int next) {
  if (next < levelPlats.length) loadLevel(next);
  else finishWeek();
}

// called when the player touches the flag
void levelComplete() {
  if (inExam) {
    examGradeDelta = 6;
    examResultLine = examNames[examIdx] + ": PASSED  (+6 grades)";
    inExam = false;
    advance(pendingNext);
  } else {
    int next = currentLevel + 1;
    if (!examDoneThisWeek && random(1) < examChance) startExam(next);
    else advance(next);
  }
}

void drawPlatformer() {
  // background (image 2)
  if (imgOther != null) image(imgOther, 0, 0);
  else background(135, 190, 235);
  if (inExam) {
    noStroke();
    fill(200, 30, 30, 70);
    rect(0, 0, width, height);
  }

  // ground
  noStroke();
  fill(120, 85, 50);
  rect(0, ground, width, height - ground);

  updatePlayer();
  time(intHappiness);


  // platforms
  for (int i = 0; i < levelPlats[currentLevel].length; i++) {
    int[] p = levelPlats[currentLevel][i];

  // platforms
  int[][] plats = curPlats();
  for (int i = 0; i < plats.length; i++) {
    int[] p = plats[i];
    cPlat(p[0], p[1], p[2], p[3]);
  }

  // coins
  for (int i = 0; i < levelCoins[currentLevel].length; i++) {
    if (!got[i]) {
      int[] c = levelCoins[currentLevel][i];
      int[] pos = collectible(coin, c[0], c[1]);
      // collision: player rectangle vs coin box (30 x 30)
  int[][] coins = curCoins();
  for (int i = 0; i < coins.length; i++) {
    if (!got[i]) {
      int[] c = coins[i];
      int[] pos = collectible(coinImg, c[0], c[1]);
      if (charX < pos[0] + 30 && charX + charLength > pos[0] &&
          charY < pos[1] + 30 && charY + charHeight > pos[1]) {
        got[i] = true;
        coinsThisWeek++;
      }
    }
  }

  // goal flag (the next camp)
  int gx = levelGoal[currentLevel][0];
  int gy = levelGoal[currentLevel][1];
  // goal flag
  int gx = curGoal()[0];
  int gy = curGoal()[1];
  stroke(0);
  strokeWeight(3);
  line(gx, gy, gx, gy + 60);
  noStroke();
  fill(255, 80, 80);
  triangle(gx, gy, gx + 30, gy + 12, gx, gy + 24);

  // player
  if (playerImg != null) {
    image(playerImg, charX, charY, charLength, charHeight);
  } else {
    stroke(0);
    strokeWeight(2);
    fill(255, 140, 90);
    rect(charX, charY, charLength, charHeight);
  }

  // reached the flag?
  if (charX < gx + 30 && charX + charLength > gx && charY < gy + 60 && charY + charHeight > gy) {
    if (currentLevel < levelPlats.length - 1) {
      loadLevel(currentLevel + 1);   // level 1 done -> level 2
    } else {
      finishWeek();                  // level 2 done -> week is over
    }
  // exam countdown
  if (inExam) {
    examTimeLeft--;
    if (examTimeLeft <= 0) {
      examGradeDelta = -8;
      examResultLine = examNames[examIdx] + ": FAILED  (-8 grades)";
      inExam = false;
      advance(pendingNext);
      return;
    }
  }

  // reached the flag?
  if (charX < gx + 30 && charX + charLength > gx && charY < gy + 60 && charY + charHeight > gy) {
    levelComplete();
    return;
  }

  // HUD
  fill(0);
  textAlign(LEFT, TOP);
  textSize(18);
  text("Week " + intWeeks + "  -  Level " + (currentLevel + 1) + " of " + levelPlats.length + "   Coins this week: " + coinsThisWeek, 15, 12);
  textSize(14);
  text("Move: LEFT / RIGHT arrows    Jump: UP arrow or SPACE    Reach the flag!", 15, 38);
  textAlign(RIGHT, TOP);
  textSize(20);
  text("Time left " + levelTime, 700, 15);
}

// applies gravity, walking, ground + platform collision
  noStroke();
  fill(255, 255, 255, 170);
  rect(0, 0, width, 62);
  fill(0);
  textAlign(LEFT, TOP);
  textSize(18);
  if (inExam) {
    text("SURPRISE EXAM: " + examNames[examIdx], 15, 12);
    fill(examTimeLeft < 300 ? color(200, 0, 0) : color(0));
    textAlign(RIGHT, TOP);
    textSize(26);
    text("Time: " + ceil(examTimeLeft / 60.0), width - 15, 10);
    fill(0);
    textAlign(LEFT, TOP);
  } else {
    text("Week " + intWeeks + "  -  Level " + (currentLevel + 1) + " of " + levelPlats.length + "   Coins this week: " + coinsThisWeek, 15, 12);
  }
  textSize(14);
  text("Move: LEFT / RIGHT or A / D    Jump: UP, W or SPACE    Reach the flag!", 15, 38);
}

void updatePlayer() {
  float prevBottom = charY + charHeight;

  if (walkL) charX -= walkSpeed;
  if (walkR) charX += walkSpeed;
  charX = constrain(charX, 0, width - charLength);

  jumpSpeed += gravity;
  charY += jumpSpeed;
  onGround = false;

  // ground collision
  if (charY + charHeight >= ground) {
    charY = ground - charHeight;
    jumpSpeed = 0;
    onGround = true;
  }

  // platform collision (only land on top while falling)
  for (int i = 0; i < levelPlats[currentLevel].length; i++) {
    int[] p = levelPlats[currentLevel][i];
  int[][] plats = curPlats();
  for (int i = 0; i < plats.length; i++) {
    int[] p = plats[i];
    boolean overlapX = charX + charLength > p[0] && charX < p[0] + p[2];
    if (jumpSpeed >= 0 && overlapX && prevBottom <= p[1] && charY + charHeight >= p[1]) {
      charY = p[1] - charHeight;
      jumpSpeed = 0;
      onGround = true;
    }
  }
  //calculates the time the player has in each level

}

// draws a platform and returns {x, y, w, h} for collision
}

int[] cPlat(int xpos, int ypos, int xsize, int ysize) {
  int[] platPos = {xpos, ypos, xsize, ysize};
  if (platformImg != null) {
    image(platformImg, xpos, ypos, xsize, ysize);
  } else {
    stroke(0);
    strokeWeight(2);
    fill(110, 75, 40);
    rect(xpos, ypos, xsize, ysize);
  }
  if (debugHitboxes) {
    noFill();
    stroke(255, 0, 0);
    rect(xpos, ypos, xsize, ysize);
  }
  return platPos;
}

// draws a coin at (colX, colY) and returns {x, y} for collision
int[] collectible(PImage sprite, int colX, int colY) {
  if (sprite != null) {
    image(sprite, colX, colY, 30, 30);
  } else {
    stroke(0);
    strokeWeight(2);
    fill(255, 215, 0);
    ellipseMode(CORNER);
    ellipse(colX, colY, 30, 30);
  }
  if (debugHitboxes) {
    noFill();
    stroke(255, 0, 0);
    ellipseMode(CORNER);
    ellipse(colX, colY, 30, 30);
  }
  int[] collectPos = {colX, colY};
  return collectPos;
}

// ============================================================
// END OF WEEK: hours chosen + coins collected change the stats
// END OF WEEK
// ============================================================
void finishWeek() {
  walkL = false;
  walkR = false;

  int sleep = hours[0], classes = hours[1], study = hours[2], work = hours[3], fun = hours[4];

  int dGrades = round((classes + study - 25) * 0.4);
  inExam = false;

  int sleep = hours[0], classes = hours[1], study = hours[2], work = hours[3], fun = hours[4];

  int dGrades = round((classes + study - 25) * 0.4) + examGradeDelta;
  int dHealth = round((sleep - 50) * 0.5 - max(0, work + study - 30) * 0.3);
  int dHappy  = round((fun - 15) * 0.5 + (sleep - 50) * 0.1 - max(0, study - 20) * 0.3) + 2;
  int dMoney  = work * 15 - 120 - fun * 2 + coinsThisWeek * 25;

  intGrades    = constrain(intGrades + dGrades, 0, 100);
  intHealth    = constrain(intHealth + dHealth, 0, 100);
  intHappiness = constrain(intHappiness + dHappy, 0, 100);
  intMoney    += dMoney;
  if (intMoney <= 0) {
    intMoney = 0;
    brokeWeeks++;
  } else {
    brokeWeeks = 0;
  }

  summaryLines = new String[6];
  int totalCoins = 0;
  for (int i = 0; i < levelCoins.length; i++) totalCoins += levelCoins[i].length;
  summaryLines[0] = "Coins collected: " + coinsThisWeek + " of " + totalCoins + "  (+$" + (coinsThisWeek * 25) + ")";
  summaryLines[1] = "Grades: " + signed(dGrades) + "  (now " + intGrades + ")";
  summaryLines[2] = "Happiness: " + signed(dHappy) + "  (now " + intHappiness + ")";
  summaryLines[3] = "Health: " + signed(dHealth) + "  (now " + intHealth + ")";
  summaryLines[4] = "Money: " + signed(dMoney) + "  (now $" + intMoney + ")";
  if (brokeWeeks > 0) summaryLines[5] = "You're broke! (" + brokeWeeks + "/3 weeks)";

  // win / lose checks
  if (intHealth <= 0) {
    gameOver = true; won = false; endMessage = "Your health collapsed. Time to rest!";
  } else if (intHappiness <= 0) {
    gameOver = true; won = false; endMessage = "You burned out completely.";
  } else if (intGrades < 30) {
    gameOver = true; won = false; endMessage = "Your grades dropped too low - you failed out.";
  } else if (brokeWeeks >= 3) {
    gameOver = true; won = false; endMessage = "You were out of money for 3 weeks straight.";
  } else if (intWeeks >= MAX_WEEKS) {
    gameOver = true; won = true; endMessage = "You survived all 15 weeks of college!";
  }

  screen = "summary";
}

String signed(int v) {
  return (v >= 0 ? "+" : "") + v;
}

// ============================================================
// INPUT
// ============================================================
void mousePressed() {
  if (screen.equals("start")) {
    if (isMouseOver(300, 380, 200, 60)) screen = "planner";
    if (isMouseOver(300, 400, 200, 60)) screen = "planner";

  } else if (screen.equals("planner")) {
    int hoursLeft = TOTAL_HOURS - totalHours();
    for (int i = 0; i < hours.length; i++) {
      int rowY = 150 + i * 60;
      if (isMouseOver(300, rowY, 40, 40) && hours[i] > 0) hours[i]--;
      if (isMouseOver(380, rowY, 40, 40) && hoursLeft > 0) {
        hours[i]++;
        hoursLeft--;
      }
    }
    if (isMouseOver(250, 500, 180, 50) && TOTAL_HOURS - totalHours() >= 0) startWeekGameplay();

  } else if (screen.equals("summary")) {
    if (isMouseOver(300, 480, 200, 60)) {
      if (gameOver) {
        screen = "end";
      } else {
        intWeeks++;
        screen = "planner";
      }
    }

  } else if (screen.equals("end")) {
    if (isMouseOver(300, 380, 200, 60)) resetGame();
  }
}

void keyPressed() {
  if (!screen.equals("platformer")) return;

  if ((key == ' ' || keyCode == UP) && onGround) {
    jumpSpeed = jumpStrength;
    onGround = false;
  }
  if (keyCode == RIGHT) walkR = true;
  if (keyCode == LEFT)  walkL = true;
  if (key == 's' || key == 'S') {
    save("screenshot_" + frameCount + ".png");
  }
}

void keyReleased() {
  if (keyCode == RIGHT) walkR = false;
  if (keyCode == LEFT)  walkL = false;
}

// ============================================================
// HELPERS
// ============================================================
boolean isMouseOver(float x, float y, float w, float h) {
  return mouseX >= x && mouseX <= x + w && mouseY >= y && mouseY <= y + h;
}

void drawButton(String label, float x, float y, float w, float h, int ts) {
  if (isMouseOver(x, y, w, h)) fill(255, 160, 110); else fill(255, 140, 90);
  stroke(0);
  strokeWeight(3);
  rect(x, y, w, h);
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(ts);
  text(label, x + w / 2, y + h / 2 - 2);
}

//function that progress the player when the level time runs out
void timeUp() {
  // Stop player movement
  walkL = false;
  walkR = false;

  // Decrease stats by a set amount
  intHappiness = max(0, intHappiness - 15);
  intHealth = max(0, intHealth - 10);
  intGrades = max(0, intGrades - 20);
  intMoney = max(0, intMoney - 30);

  // Set up summary screen
  summaryLines = new String[6];
  summaryLines[0] = "Time ran out!";
  summaryLines[1] = "Happiness: -15";
  summaryLines[2] = "Health: -10";
  summaryLines[3] = "Grades: -20";
  summaryLines[4] = "Money: -$30";

  // Check whether the player lost
  if (intHealth <= 0 || intHappiness <= 0 || intGrades < 30) {
    gameOver = true;
    won = false;
    endMessage = "You ran out of time too many times!";
  }

  // Move to summary screen
  screen = "summary";
}

// function that calculates if the time the player has for a level
void time(int happiness) {
  int timeLimit = (happiness / 3) - 5;

  int elapsedTime = (millis() - startTime) / 1000;

  levelTime = timeLimit - elapsedTime;

  if (levelTime <= 0) {
    timeUp();
    return;
  }

  println(levelTime);
}
