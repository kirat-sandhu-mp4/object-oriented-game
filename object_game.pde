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

eye[] E;

Apple A;


void setup() {
  size(600, 400);
  A = new Apple();
  E = new eye[12];
  
  for (int i = 0; i < 6; i++) {
    
    E[i] = new eye(random(70, 205), (140 + i*25));
    
  }

  appy = loadImage("apple.png");
  EYE = loadImage("eye.png");
}

void draw() {

  //background color
  background(186, 232, 204);
  //table apple is sitting on
  fill(108, 61, 17);
  rect(0, 260, 600, 180);
  drawbin();


  A.drawapple();

  for (int i = 0; i <6; i++) {
    E[i].draweye();
  }
}



void drawbin() {

  //bin
  fill(120);
  rect(450, 230, 100, 80);
  fill(160);
  rect(455, 230, 10, 80);

  // text for bin

  fill(255, 100, 102);
  textSize(32);
  text("eyes", 470, 270);
}
