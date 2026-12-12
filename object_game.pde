//NEEDS:
//win/loss condition
//way to restart without needing to rerun the code : GOT IT
//use 2 user defined classes: yea
//have something that uses PVector for position velocity AND acceleration probobly for the eye
//use Array somewhere probably for the eye position : yup
//Comments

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


void setup() {

  size(600, 400);
  A = new Apple();

  start1();

  appy = loadImage("apple.png");
  EYE = loadImage("eye.png");
}

void draw() {
  //background color
  background(186, 232, 204);




  example = false;
  didlose = false;
  count = count + 0.005;



  //table apple is sitting on
  fill(108, 61, 17);
  rect(0, 260, 600, 180);
  drawbin();
  println(count);

  //calls the draw apple
  A.drawapple();


//  T.drawtweezerO();

  for (int i = 0; i <6; i++) {
    ES[i].displaysocket();
     E[i].draweye();
  }
  //checks the count value
  println (count);

  if (example == true) {
    fill (0, 255, 0);
    ellipse(width/2, height/2, 200, 200);
  }

  if (count > 2) {
    lose();
    didlose = true;
  } else {
  }
}



void drawbin() {

  //bin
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
  if (didlose == true) {
    count = 0;
    start1();
  }


  if (example == true) {
    isgot = true;
  }
}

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


    E[i] = new eye(posX, (140 + i*25));
    ES[i] = new eyesocket(posX, (140 + i*25));
  }
}

void lose() {
  didlose = true;
  fill (255, 0, 0);
  rect(0, 0, 600, 400);


  fill(0);
  textSize(52);
  text("Click anywhere to restart", 0, 200);
}
