//NEEDS:
//win/loss condition:got it close enough
//way to restart without needing to rerun the code : GOT IT
//use 2 user defined classes: yea
//have something that uses PVector for position velocity AND acceleration probobly for the eye: kinda have it not properly working but the code is commented out
//use Array somewhere probably for the eye position : yup
//Comments: i got some

//PImage for the apple cause i think its would look more uncanny if its an image of an apple
PImage appy;
//PImage for the eyes
PImage EYE;
//my test boolean
boolean example = false;

boolean isgot = false;

float timerLength = 100; //the number to count up to
float timerValue = 0; //the count value right now

//boolean i use to check if you lost
boolean didlose = false;
//counts up to test the restart function
float count;

//position for the eyes and eye sockets
float posX;

//sets up array for eyes
eye[] E;
eye E1 ;
eyesocket[] ES;

Apple A;
tweezer T;

//runs once per program
void setup() {
//sets the size of the scene
  size(600, 400);
  //calls the apple object
  A = new Apple();
//runs my start program to reset everthing
  start1();
//loads the pngs
  appy = loadImage("apple.png");
  EYE = loadImage("eye.png");
}
//runs everframe
void draw() {
  //background color
  background(186, 232, 204);
//sets variables to false
  example = false;
  didlose = false;
  //arbritray counter to test the end game system
  count = count + 0.005;



  //table apple is sitting on
  fill(108, 61, 17);
  rect(0, 260, 600, 180);
  //draws the bin the eyes are supposed to fall into
  drawbin();
  //lets me check my count value
  println(count);

  //calls the draw apple
  A.drawapple();


//  T.drawtweezerO();

//loop to create the eyes and eye sockets  
  for (int i = 0; i <6; i++) {
    ES[i].displaysocket();
     E[i].draweye();
  }
  //checks the count value
  println (count);

//makes a green test circle 
  if (example == true) {
    fill (0, 255, 0);
    ellipse(width/2, height/2, 200, 200);
  }
  
//temp loss checker if cound goes too high
  if (count > 2) {
    lose();
    didlose = true;
  } else {
  }
}



void drawbin() {

  //draws the bin 
  fill(120);
  rect(450, 230, 100, 80);
  fill(160);
  rect(455, 230, 10, 80);

  // text for bin

  fill(0, 100, 0);
  textSize(32);
  text("eyes", 470, 270);
}

void mousePressed() {
  //if didlose is true reset the count to zero and randomize eyes if mouse is clicked
  if (didlose == true) {
    count = 0;
    start1();
  }

//would chack if mouse is over and maeke the tweezers have eye
  if (example == true) {
    isgot = true;
  }
}
//was gpomg tp be used for eye movement 
//(scrapped idea)
void mouseDragged() {
  if (mouseX < 450) {
    if (mousePressed == true) {
      fill (0);
      ellipse(mouseX, 100, 200, 200);
    }
  } else if (mouseX > 450) {
  }
}

//will run in setup and on the replay button when i get that set up
void start1() {

  count = 0;

  //arrays for eyess and eye socketes
  E = new eye[6];
  ES = new eyesocket[6];

  //gives the constructor positions for the items to draw
  for (int i = 0; i < 6; i++) {
    posX = random(70, 205);

//calls the objects in an arrayh
    E[i] = new eye(posX, (140 + i*25));
    ES[i] = new eyesocket(posX, (140 + i*25));
  }
}
//checks if the loss condition is met and mades "did lose" true

void lose() {
  didlose = true;
  fill (255, 0, 0);
  rect(0, 0, 600, 400);

//creates a red screen and the click anywhere text
  fill(0);
  textSize(52);
  text("Click anywhere to restart", 0, 200);
   text("(test loss screen)", 0, 250);
}
