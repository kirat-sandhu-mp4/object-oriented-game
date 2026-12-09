//NEEDS:
//win/loss condition
//way to restart without needing to rerun the code
//use 2 user defined classes
//have something that uses PVector for position velocity AND acceleration probobly for the eye
//use Array somewhere probably for the eye position
//Comments

//PImage for the apple cause i think its would look more uncanny if its an image of an apple
PImage appy;
PImage EYE;


boolean didlose = false;
float count;

float posX;
float posY;

eye[] E;

eyesocket[] ES;

Apple A;


void setup() {

  size(600, 400);
  A = new Apple();

  start1();

  appy = loadImage("apple.png");
  EYE = loadImage("eye.png");
}

void draw() {


  count = frameCount / 100;


  //background color
  background(186, 232, 204);
  //table apple is sitting on
  fill(108, 61, 17);
  rect(0, 260, 600, 180);
  drawbin();
  println(count);


  A.drawapple();

  for (int i = 0; i <6; i++) {
    ES[i].displaysocket();
    E[i].draweye();
  }
  
    if (count > 2) {
   lose();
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

void mousePressed(){
count = 0;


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
}
