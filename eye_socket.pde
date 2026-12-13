class eyesocket {

//declaer pvariable
  PVector position;
  //constructor for pvariable to get positon data
  eyesocket(float tempX, float tempY ) {
    position = new PVector(tempX, tempY);
  }

  //draws the eye sockets that dont move just stay in place
//maks the eye socket empty
  void displaysocket () {
    fill(170, 7, 5);
    ellipse(position.x, position.y, 45, 30 );
    fill(45, 2, 0);
    ellipse(position.x, position.y-3, 45, 25 );
  }
}
