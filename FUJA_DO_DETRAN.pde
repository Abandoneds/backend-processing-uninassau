
// =====================================================
// FUGA DO DETRAN - FINAL EDITION
// Processing 4
// =====================================================

int t = 32;

// ===================== MAPA =====================
int[][] base = {

  {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1},
  {1,0,0,0,0,0,0,1,0,0,0,0,0,0,1},
  {1,0,1,1,1,0,0,1,0,0,1,1,1,0,1},
  {1,0,0,0,1,0,0,0,0,0,1,0,0,0,1},
  {1,0,1,0,1,1,1,1,1,0,1,0,1,0,1},
  {1,0,1,0,0,0,0,0,1,0,0,0,1,0,1},
  {1,0,1,1,1,1,0,0,1,1,1,1,1,0,1},
  {1,0,0,0,0,1,0,0,0,0,0,0,1,0,1},
  {1,1,1,1,0,1,1,1,1,1,1,0,1,0,1},
  {1,0,0,1,0,0,0,0,0,0,1,0,0,0,1},
  {1,0,0,1,1,1,1,1,1,0,1,1,1,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,1,0,1},
  {1,0,1,1,1,1,1,0,1,1,1,0,1,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}
};

int linhas = base.length;
int colunas = base[0].length;

// ===================== JOGADOR =====================
int px = 1;
int py = 1;
int dx = 0;
int dy = 0;

// ===================== DETRAN =====================
int ex1 = 13, ey1 = 13;
int ex2 = 1, ey2 = 13;

// ===================== JOGO =====================
int moedas = 0;
int estado = 0; // 0 menu, 1 jogo, 2 fim
boolean venceu = false;

// =====================================================

void settings() {
  size(colunas * t, linhas * t);
}

void setup() {
  frameRate(10);
}

// =====================================================

void draw() {

  background(15);

  if (estado == 0) {
    telaInicio();
    return;
  }

  desenharMapa();

  if (estado == 1) {
    moverJogador();
    moverDetran();
    verificarColisao();
    verificarVitoria();
  }

  desenharJogador();
  desenharDetran(ex1, ey1, true);
  desenharDetran(ex2, ey2, false);

  hud();

  if (estado == 2) {
    telaFim();
  }
}

// =====================================================
// MAPA
// =====================================================

void desenharMapa() {

  for (int y = 0; y < linhas; y++) {
    for (int x = 0; x < colunas; x++) {

      if (base[y][x] == 1) {
        fill(60);
      } else {
        fill(25);
      }

      rect(x*t, y*t, t, t);

      if (base[y][x] == 0) {
        fill(255, 215, 0);
        ellipse(x*t+t/2, y*t+t/2, 7, 7);
      }
    }
  }
}

// =====================================================
// JOGADOR (SPRITE MELHORADO)
// =====================================================

void desenharJogador() {

  int x = px * t;
  int y = py * t;

  // carro
  fill(220, 0, 0);
  rect(x+6, y+8, 20, 16, 6);

  // vidro
  fill(120, 200, 255);
  rect(x+10, y+10, 12, 8, 3);

  // faróis
  fill(255, 240, 150);
  ellipse(x+8, y+12, 4, 4);
  ellipse(x+24, y+12, 4, 4);

  // rodas
  fill(0);
  ellipse(x+8, y+24, 5, 5);
  ellipse(x+24, y+24, 5, 5);
}

// =====================================================
// MOVIMENTO JOGADOR
// =====================================================

void moverJogador() {

  int nx = px + dx;
  int ny = py + dy;

  if (base[ny][nx] != 1) {

    px = nx;
    py = ny;

    if (base[ny][nx] == 0) {
      base[ny][nx] = 2;
      moedas += 10;
    }
  }
}

// =====================================================
// DETRAN IA MELHORADA
// =====================================================

void moverDetran() {

  moverIA(ex1, ey1, 1);
  moverIA(ex2, ey2, 2);
}

void moverIA(int x, int y, int id) {

  int vx = 0;
  int vy = 0;

  if (px > x) vx = 1;
  else if (px < x) vx = -1;

  if (py > y) vy = 1;
  else if (py < y) vy = -1;

  int nx = x;
  int ny = y;

  if (random(1) < 0.5) {

    if (base[y][x + vx] != 1) nx += vx;
    else if (base[y + vy][x] != 1) ny += vy;

  } else {

    if (base[y + vy][x] != 1) ny += vy;
    else if (base[y][x + vx] != 1) nx += vx;
  }

  if (id == 1) {
    ex1 = nx;
    ey1 = ny;
  } else {
    ex2 = nx;
    ey2 = ny;
  }
}

// =====================================================
// DETRAN (SPRITE + SIRENE VISUAL)
// =====================================================

void desenharDetran(int x, int y, boolean sirene) {

  int px2 = x * t;
  int py2 = y * t;

  // carro
  fill(240);
  rect(px2+6, py2+8, 20, 16, 6);

  // vidro
  fill(120, 200, 255);
  rect(px2+10, py2+10, 12, 8, 3);

  // sirene piscando
  if (sirene && frameCount % 2 == 0) {
    fill(255, 0, 0);
  } else {
    fill(0, 0, 255);
  }
  rect(px2+10, py2+6, 10, 4, 2);

  // rodas
  fill(0);
  ellipse(px2+8, py2+24, 5, 5);
  ellipse(px2+24, py2+24, 5, 5);
}

// =====================================================
// COLISÃO
// =====================================================

void verificarColisao() {

  if ((px == ex1 && py == ey1) ||
      (px == ex2 && py == ey2)) {

    estado = 2;
    venceu = false;
  }
}

// =====================================================
// VITÓRIA
// =====================================================

void verificarVitoria() {

  for (int y = 0; y < linhas; y++) {
    for (int x = 0; x < colunas; x++) {
      if (base[y][x] == 0) return;
    }
  }

  estado = 2;
  venceu = true;
}

// =====================================================
// HUD
// =====================================================

void hud() {

  fill(255);
  textSize(14);
  text("Moedas: " + moedas, 10, 20);
}

// =====================================================
// TELAS
// =====================================================

void telaInicio() {

  fill(0,200);
  rect(0,0,width,height);

  fill(255);
  textAlign(CENTER);

  textSize(30);
  text("FUGA DO DETRAN", width/2, height/2);

  textSize(14);
  text("Pressione qualquer tecla", width/2, height/2 + 30);
}

void telaFim() {

  fill(0,220);
  rect(0,0,width,height);

  fill(255);
  textAlign(CENTER);

  textSize(28);

  if (venceu)
    text("VOCÊ VENCEU!", width/2, height/2);
  else
    text("VOCÊ FOI PEGO!", width/2, height/2);

  textSize(14);
  text("Pressione ENTER para reiniciar", width/2, height/2 + 30);
}

// =====================================================
// TECLADO
// =====================================================

void keyPressed() {

  if (estado == 0) estado = 1;

  if (estado == 2 && keyCode == ENTER) {

    px = 1;
    py = 1;

    ex1 = 13; ey1 = 13;
    ex2 = 1; ey2 = 13;

    moedas = 0;
    venceu = false;
    estado = 0;

    // reset mapa
    for (int y = 0; y < linhas; y++)
      for (int x = 0; x < colunas; x++)
        if (base[y][x] == 2) base[y][x] = 0;
  }

  if (estado != 1) return;

  if (keyCode == UP) { dx = 0; dy = -1; }
  if (keyCode == DOWN) { dx = 0; dy = 1; }
  if (keyCode == LEFT) { dx = -1; dy = 0; }
  if (keyCode == RIGHT) { dx = 1; dy = 0; }
}
