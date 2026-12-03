//apple class
class Apple {
  
  void drawapple() {
    //shadow for apple
    noStroke();
    fill(78, 41, 7);
    ellipse (105, 290, 130, 40);
    //uses PImage to draw apple at point
    imageMode(CENTER);
    image(appy, 100, 220, 170, 170 );
  }
}
