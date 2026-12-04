class eye {


  PVector position;
  PVector velocity;
  
  eye( float tempX, float tempY ) {
     position = new PVector(tempX, tempY);
   velocity = new PVector (0,0);
    
  }


  void draweye() {
    
    imageMode(CENTER);
    image(EYE, position.x,position.y, 40, 25 );
    
  }
  
 // boolean moveeye(){
  
  
 // }
}
