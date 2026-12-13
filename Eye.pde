class eye {

//decalares pvectoes 
  PVector position;
  PVector velocity;
  PVector size;
  PVector acceleration;
//constructorthat can get temp x and y values 
  eye( float tempX, float tempY ) {
    
    //sets all the pvectors for stuff
    position = new PVector(tempX, tempY);
    velocity = new PVector (0, 0);
    size = new PVector(40, 25);
    acceleration = new PVector(0,3);
  }


  void draweye() {
    //if the mouse aint over make the empy eye
    if (isMouseOver() == false) {
      fill(45, 2, 0);
      ellipse(position.x, position.y-3, 45, 25 );
    } else {
      //if mouse is over mkae eye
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
    //if mouse is withing half the with and height from the center return true
    if (mouseX > position.x - size.x/2 && mouseX < position.x + size.x/2 && mouseY > position.y - size.y/2 && mouseY < position.y + size.y/2) {
      return true;
    } else {
      return false;
    }
//wants to be stubbborn and shi 
  //  void moveeye() {
   // imageMode(CENTER);
    //  image(EYE, position.x, position.y, size.x, size.y );
     // position.y = position.y + acceleration.y;
      
   //}
  }
}
