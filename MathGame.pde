int gameState = 0; // 0 = welcome, 1 = question, 2 = result, 3 = final score

String question;
String userInput = "";
int correctAnswer;

int score = 0;
int questionCount = 0;
int totalQuestions = 5;

String resultText = "";

// button for next
float btnX = 150, btnY = 220, btnW = 200, btnH = 60;

// single background image
PImage bg;

void setup() {
  size(500, 300);
  textAlign(CENTER, CENTER);
  textSize(28);

  // Load the single background image
  bg = loadImage("background.jpg");

  generateQuestion();
}

void draw() {

  image(bg, 0, 0, width, height);

  switch(gameState) {
    case 0:
      renderWelcome();
      break;
    case 1:
      renderQuestion();
      break;
    case 2:
      renderResult();
      break;
    case 3:
      renderFinalScore();
      break;
  }
}

// ------- SCREEN 0: WELCOME -------
void renderWelcome() {
  fill(255);
  textSize(28);
  text("Math Game", width/2, 90);
  textSize(20);
  text("Press SPACE to start", width/2, 180);
}

// ------- SCREEN 1: QUESTION -------
void renderQuestion() {
  fill(255);
  textSize(28);
  text("Score: " + score, 80, 40);
  text("Question " + (questionCount+1) + " of " + totalQuestions, width-150, 40);
  text("Solve: " + question, width/2, 120);
  text("Your Answer: " + userInput, width/2, 200);
}

// ------- SCREEN 2: RESULT -------
void renderResult() {
  fill(255);
  textSize(28);
  text(resultText, width/2, 120);
  drawButton(btnX, btnY, btnW, btnH, "NEXT");
  text("Score: " + score, width/2, 40);
}

// ------- SCREEN 3: FINAL SCORE -------
void renderFinalScore() {
  fill(255);
  textSize(28);
  text("Final Score: " + score + " / " + totalQuestions, width/2, 120);
  textSize(20);
  text("Press R to restart", width/2, 180);
}

// ------- KEY INPUT -------
void keyPressed() {
  if (gameState == 0 && key == ' ') {
    gameState = 1;
  }

  if (gameState == 1) {
    // typing numbers
    if ((key >= '0' && key <= '9') || key == '-') {
      userInput += key;
    }
    // backspace
    if (keyCode == BACKSPACE && userInput.length() > 0) {
      userInput = userInput.substring(0, userInput.length() - 1);
    }
    // enter to submit
    if (keyCode == ENTER) {
      checkAnswer();
      gameState = 2;
    }
  }

  // restart game
  if (gameState == 3 && (key == 'r' || key == 'R')) {
    score = 0;
    questionCount = 0;
    userInput = "";
    generateQuestion();
    gameState = 1;
  }
}

// ------- MOUSE INPUT -------
void mousePressed() {
  if (gameState == 2 && isInside(btnX, btnY, btnW, btnH)) {
    userInput = "";
    questionCount++;
    if (questionCount < totalQuestions) {
      generateQuestion();
      gameState = 1;
    } else {
      gameState = 3; // final score screen
    }
  }
}

// ------- BUTTON HELPER -------
void drawButton(float x, float y, float w, float h, String label) {
  fill(80, 160, 255);
  rect(x, y, w, h, 10);
  fill(255);
  textSize(20);
  text(label, x + w/2, y + h/2);
}

boolean isInside(float x, float y, float w, float h) {
  return mouseX >= x && mouseX <= x + w && mouseY >= y && mouseY <= y + h;
}

// ------- QUESTION GENERATION -------
void generateQuestion() {
  int a = int(random(1, 20));
  int b = int(random(1, 20));
  int op = int(random(2)); // choose addition or subtraction

  if (op == 0) {
    question = a + " + " + b;
    correctAnswer = a + b;
  } else {
    question = a + " - " + b;
    correctAnswer = a - b;
  }
}

// ------- CHECK ANSWER -------
void checkAnswer() {
  if (userInput.length() == 0) return;
  int playerAnswer = int(userInput);

  if (playerAnswer == correctAnswer) {
    resultText = "Correct!";
    score++;
  } else {
    resultText = "Wrong! Correct: " + correctAnswer;
  }
}
