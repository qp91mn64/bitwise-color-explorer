/**
 * Author: qp91mn64
 * Created: 2026-02-20
 * 
 * Bitwise Color Explorer
 * 
 * Written for my repository sketches_checkerboard
 * To better explore colorful patterns drawn
 * 
 * The main block displays the color
 * In the right are cells, structures in 4 rows, 8 cells each
 * representing the binary representation of color
 * 
 * Click to change the bits and see color in the main block
 */
int block_x0 = 100;
int block_y0 = 100;
int blockWidth = 256;
int blockHeight = 256;
int cellWidth = 32;
int cellHeight = 32;
int rowSpace = 32;
int textsize = 32;
int displayColor = 9;
void setup() {
  size(800, 600);
  fill(displayColor);
  rect(block_x0, block_y0, blockWidth, blockHeight);
  drawCells();
}
void draw() {
  background(204);
  fill(displayColor);
  rect(block_x0, block_y0, blockWidth, blockHeight);
  drawCells();
  noLoop();
}
void mousePressed() {
  int whichBit;
  int c;
  int r;
  int bit;
  int x = mouseX - (block_x0 + blockWidth + 100);
  int y = mouseY - (block_y0 + rowSpace / 2);println(x, y);
  c = x / cellWidth;
  if (c >= 8 || c < 0) {return;}
  if (y % (cellHeight + rowSpace) >= cellHeight) {return;}
  r = y / (cellHeight + rowSpace);
  if (r >= 4 || r < 0) {return;}
  println(c, r);
  whichBit = (3 - r) * 8 + (7 - c);
  println(whichBit);
  bit = displayColor & (1 << whichBit);println(bit);
  if (bit == 0) {displayColor |= (1 << whichBit);} else {
    displayColor = displayColor & (~bit);
  }
  redraw();
}
void drawCells() {
  pushMatrix();
  translate(block_x0 + blockWidth + 100, block_y0);
  for (int i = 0; i < 32; i++) {
    int x = 7 - i % 8;
    int y = 3 - i / 8;
    int fillColor = (1 << i);
    int c = (displayColor & (1 << i)) >>> i;
    //println(i,c);
    if (fillColor >> 24 == 0) {
      fillColor |= 0xff000000;
    }
    //println(i,fillColor);
    fill(fillColor);
    rect(x * cellWidth, y * (cellHeight + rowSpace) + rowSpace / 2, cellWidth, cellHeight);
    textSize(textsize);
    textAlign(CENTER, CENTER);
    fill(255);
    //fill(c * 255);
    String c1 = "0";
    if (c == 1) {c1 = "1";}
    text(c1, x * cellWidth, y * (cellHeight + rowSpace) + rowSpace / 2, cellWidth, cellHeight);
  }
  popMatrix();
}
