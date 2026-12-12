//apple class
class Apple {
  //amesk the apple
  void drawapple() {
    //shadow for apple
    noStroke();
    fill(78, 41, 7);
    ellipse (125, 285, 180, 40);
    //uses PImage to draw apple at point
    imageMode(CENTER);
    //gives size and position for the apple image
    image(appy, 120, 180, 250, 250 );
  }
}
