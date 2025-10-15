int gridSize = 30;  // size of each grid square
int snakeLength = 4; // initial snake length
int score = 0;       // score

int[] snakeX = new int[100]; // max size of the snake in X
int[] snakeY = new int[100]; // max size of the snake in Y
int foodX, foodY;  // food position

int headX, headY;  // head position of the snake
int direction = 3;  // initial direction (1=UP, 2=RIGHT, 3=DOWN, 4=LEFT)

boolean gameOver = false;

void setup() {
  size(1000, 700);
  frameRate(6); // Slow movement
  headX = width / 2  / gridSize * gridSize;
  headY = height / 2  / gridSize * gridSize;
  
  // Initialize snake
  snakeX[0] = headX;
  snakeY[0] = headY;
  
  generateFood();
}
 

void draw() {
  background(0);  
  
 noStroke();  

   fill(209, 250, 33);
  rect(snakeLength, snakeLength, width-snakeLength*2, height-snakeLength*2); 
  
  
  if (gameOver) {
    fill(0);
    textSize(35);
    textAlign(CENTER, CENTER);
    text("Game Over", width / 2, height / 2);
    textSize(30);
    text("Score: " + score, width/2, height/2+40);
    return;
  }
  
 
  // Draw snake body
  for (int i = 1; i < snakeLength; i++) {
    fill(36, 106, 252); 
    rect(snakeX[i], snakeY[i], gridSize, gridSize, 8);
  }
  
  // Draw snake head (with eyes)
  fill(8, 88, 255);  // red head 
  ellipse(headX + gridSize / 2, headY + gridSize / 2, gridSize, gridSize); //head
  fill(0); // black eyes
  ellipse(headX + gridSize / 4, headY + gridSize / 4, 5, 5); //eye
  ellipse(headX + 3 * gridSize / 4, headY + gridSize / 4, 5, 5);
  
  // Draw food
  fill(255, 45, 8); // yellow food
  ellipse(foodX + gridSize / 2, foodY + gridSize / 2, gridSize, gridSize);
  
  // Display score
  fill(0);
  textSize(25);
  text("Score: " + score, 15, 25);
  
  
   // Move body
  for (int i = snakeLength - 1; i > 0; i--) {
    snakeX[i] = snakeX[i - 1];
    snakeY[i] = snakeY[i - 1];
  }
  
  // Move head
  if (direction == 1) headY -= gridSize;
  if (direction == 2) headX += gridSize;
  if (direction == 3) headY += gridSize;
  if (direction == 4) headX -= gridSize;
  
  // Update head position in snake arrays
  snakeX[0] = headX;
  snakeY[0] = headY;
  
  
   // Check if snake hits the wall
  if (headX < 0 || headX >= width || headY < 0 || headY >= height) {
    gameOver = true;
  }
  
  // Check if snake runs into itself
  for (int i = 1; i < snakeLength; i++) {
    if (snakeX[i] == headX && snakeY[i] == headY) {
      gameOver = true;
    }
  }
  
  
   // Check if snake eats the food
  if (headX == foodX && headY == foodY) {
    score++;
    snakeLength++;
    generateFood();
  }
}

void keyPressed() {
  if (keyCode == UP && direction != 3) direction = 1;
  if (keyCode == RIGHT && direction != 4) direction = 2;
  if (keyCode == DOWN && direction != 1) direction = 3;
  if (keyCode == LEFT && direction != 2) direction = 4;
}


void generateFood() {
  foodX = (int) random(0, width / gridSize) * gridSize;
  foodY = (int) random(0, height / gridSize) * gridSize;
}


  
