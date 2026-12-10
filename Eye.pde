class eye {


  PVector position;
  PVector velocity;
  PVector size;


  eye( float tempX, float tempY ) {
    position = new PVector(tempX, tempY);
    velocity = new PVector (0, 0);
    size = new PVector(40, 25);
  }


  void draweye() {
    if (isMouseOver() == false) {
      imageMode(CENTER);
      image(EYE, position.x, position.y, size.x, size.y );
    } else {
      fill(170, 7, 5);
      ellipse(position.x, position.y+10, 5, 20 );
      example = true;    
    }
  }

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
