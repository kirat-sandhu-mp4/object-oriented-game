class eye {


  PVector position;
  PVector velocity;
  PVector size;
  PVector acceleration;

  eye( float tempX, float tempY ) {
    position = new PVector(tempX, tempY);
    velocity = new PVector (0, 0);
    size = new PVector(40, 25);
  }


  void draweye() {
    if (isMouseOver() == false) {
      fill(45, 2, 0);
      ellipse(position.x, position.y-3, 45, 25 );
    } else {
      imageMode(CENTER);
      image(EYE, position.x, position.y, size.x, size.y );

      example = true;
    }
  }
  //is the command that drops the eye
  void dropeye() {
    fill(0, 0, 255);
    ellipse(460, mouseY, 100, 100);
  }
  //checks if the mouse is over the eye
  
  boolean isMouseOver() {
    if (mouseX > position.x - size.x/2 && mouseX < position.x + size.x/2 && mouseY > position.y - size.y/2 && mouseY < position.y + size.y/2) {
      return true;
    } else {
      return false;
    }

    // void moveeye(){


    // }
  }
}
