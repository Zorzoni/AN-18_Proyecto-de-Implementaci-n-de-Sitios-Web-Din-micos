// 🎨 ARTE FRACTAL INTERACTIVO - Paleta Fría Premium
// Estados de la aplicación
int screen = 0; // 0 = Menu, 1 = Sierpinski, 2 = Mandelbrot
boolean needsRedraw = true;

// Paleta de colores fríos
color[] coolPalette = {
  color(10, 25, 47),      // Azul oscuro profundo
  color(18, 40, 75),      // Azul medianoche
  color(25, 55, 95),      // Azul royal
  color(40, 80, 140),     // Azul cobalto
  color(65, 105, 180),    // Azul acero
  color(100, 150, 210),   // Azul cielo
  color(120, 180, 230),   // Azul claro
  color(150, 200, 250),   // Azul hielo
  color(70, 130, 180),    // Cyan profundo
  color(95, 158, 160),    // Turquesa
  color(72, 209, 204),    // Turquesa medio
  color(127, 255, 212),   // Aquamarina
  color(175, 238, 238),   // Turquesa pálido
  color(176, 224, 230),   // Azul powder
  color(135, 206, 235),   // Sky blue
  color(100, 149, 237)    // Cornflower blue
};

// Variables de animación del menú
float menuTime = 0;
ArrayList<Particle> particles;
ArrayList<Star> stars;

// Variables Sierpinski
int depth = 5;
float triangleHeight;
PVector p1, p2, p3;
float rotation = 0;
float animationSpeed = 0.015;
boolean animate = true;
float pulseEffect = 0;
float colorCycle = 0;
float glowIntensity = 0;

// Variables Mandelbrot
float zoomLevel = 1.0;
float centerX = -0.5;
float centerY = 0;
int maxIterations = 120;
float colorShift = 0;
float autoZoomProgress = 0;
boolean autoExplore = false;
PVector[] interestPoints = {
  new PVector(-0.5, 0),
  new PVector(-0.7, 0.27015),
  new PVector(0.285, 0.01),
  new PVector(-0.16, 1.0405)
};
int currentPoint = 0;

// Botones del menú
MenuButton btnSierpinski, btnMandelbrot;
Button btnBack;

void setup() {
  size(900, 800);
  smooth(8);
  colorMode(RGB, 255);
  
  // Configurar triángulo de Sierpinski
  triangleHeight = sqrt(3) / 2 * (width - 100);
  p1 = new PVector(width / 2, 80);
  p2 = new PVector(50, triangleHeight + 30);
  p3 = new PVector(width - 50, triangleHeight + 30);
  
  // Crear botones del menú con colores fríos
  btnSierpinski = new MenuButton(width/2 - 200, 280, 400, 130, 
                                 "🔺 TRIÁNGULO SIERPINSKI", 
                                 color(40, 80, 140), 
                                 "Geometría recursiva infinita");
  btnMandelbrot = new MenuButton(width/2 - 200, 440, 400, 130, 
                                 "🌌 CONJUNTO MANDELBROT", 
                                 color(65, 105, 180), 
                                 "Explora el cosmos fractal");
  
  // Botón de volver
  btnBack = new Button(20, 20, 140, 55, "← VOLVER", color(25, 55, 95));
  
  // Inicializar partículas y estrellas para el menú
  particles = new ArrayList<Particle>();
  stars = new ArrayList<Star>();
  for (int i = 0; i < 60; i++) {
    particles.add(new Particle());
  }
  for (int i = 0; i < 80; i++) {
    stars.add(new Star());
  }
}

void draw() {
  if (screen == 0) {
    drawMenu();
  } else if (screen == 1) {
    drawSierpinskiScreen();
  } else if (screen == 2) {
    drawMandelbrotScreen();
  }
}

// ========== MENÚ PRINCIPAL ==========
void drawMenu() {
  // Fondo degradado profundo
  for (int y = 0; y < height; y++) {
    float inter = map(y, 0, height, 0, 1);
    float wave = sin(menuTime * 0.5 + y * 0.008) * 15;
    color c1 = color(10, 25, 47);
    color c2 = color(25, 55, 95);
    stroke(lerpColor(c1, c2, inter + wave/100.0));
    line(0, y, width, y);
  }
  
  // Estrellas de fondo
  for (Star s : stars) {
    s.update();
    s.display();
  }
  
  // Partículas flotantes mejoradas
  for (Particle p : particles) {
    p.update();
    p.display();
  }
  
  // Efecto de aurora boreal en la parte superior
  noStroke();
  for (int i = 0; i < 5; i++) {
    float alpha = 15 - i * 3;
    float offset = sin(menuTime + i) * 50;
    fill(100, 150, 210, alpha);
    ellipse(width/2 + offset, 100, 400 + i * 100, 200 + i * 50);
  }
  
  // Título principal con efecto glacial
  pushMatrix();
  translate(width/2, 140);
  float titlePulse = sin(menuTime * 1.5) * 5;
  
  // Resplandor del título
  for (int i = 5; i > 0; i--) {
    fill(120, 180, 230, 20);
    textAlign(CENTER, CENTER);
    textSize(62 + titlePulse + i * 2);
    text("ARTE FRACTAL", 0, 0);
  }
  
  // Sombra del título
  fill(10, 25, 47, 200);
  textSize(60 + titlePulse);
  text("ARTE FRACTAL", 3, 3);
  
  // Título principal con gradiente simulado
  fill(150, 200, 250);
  text("ARTE FRACTAL", 0, -1);
  fill(100, 150, 210);
  text("ARTE FRACTAL", 0, 1);
  fill(175, 238, 238);
  text("ARTE FRACTAL", 0, 0);
  
  // Subtítulo
  textSize(18);
  fill(120, 180, 230, 220);
  text("❄️ Experiencia Visual Interactiva ❄️", 0, 55);
  
  // Línea decorativa
  stroke(100, 150, 210, 100);
  strokeWeight(2);
  float lineWidth = 200 + sin(menuTime * 2) * 20;
  line(-lineWidth/2, 75, lineWidth/2, 75);
  
  popMatrix();
  
  // Botones del menú
  btnSierpinski.display();
  btnMandelbrot.display();
  
  // Instrucciones con estilo
  noStroke();
  fill(18, 40, 75, 180);
  rect(width/2 - 250, height - 65, 500, 50, 25);
  
  fill(175, 238, 238, 200);
  textAlign(CENTER);
  textSize(15);
  text("💠 Selecciona un fractal para comenzar tu exploración 💠", width/2, height - 40);
  
  menuTime += 0.02;
}

// ========== SIERPINSKI ==========
void drawSierpinskiScreen() {
  // Fondo con degradado azul profundo
  for (int y = 0; y < height; y++) {
    float inter = map(y, 0, height, 0, 1);
    color c1 = color(10, 25, 47);
    color c2 = color(25, 55, 95);
    color c3 = color(18, 40, 75);
    color mixed = lerpColor(lerpColor(c1, c2, inter), c3, sin(y * 0.01 + colorCycle * 0.01) * 0.5 + 0.5);
    stroke(mixed);
    line(0, y, width, y);
  }
  
  // Partículas ambientales
  for (int i = 0; i < 30; i++) {
    float x = random(width);
    float y = random(height - 80);
    float size = random(1, 3);
    float alpha = random(30, 80);
    fill(100, 150, 210, alpha);
    noStroke();
    ellipse(x, y, size, size);
  }
  
  pushMatrix();
  translate(width / 2, height / 2 - 50);
  
  // Efecto de pulso mejorado
  float pulse = 1 + sin(pulseEffect) * 0.04;
  scale(pulse);
  
  rotate(rotation);
  translate(-width / 2, -height / 2 + 50);
  
  noStroke();
  drawTriangle(depth, p1, p2, p3, 0);
  
  popMatrix();
  
  // Efecto de resplandor global
  if (animate) {
    noStroke();
    fill(100, 150, 210, 5);
    ellipse(width/2, height/2 - 50, 700 + sin(glowIntensity) * 100, 700 + sin(glowIntensity) * 100);
  }
  
  if (animate) {
    rotation += animationSpeed;
    pulseEffect += 0.04;
    colorCycle += 0.8;
    glowIntensity += 0.03;
  }
  
  drawSierpinskiUI();
}

void drawTriangle(int d, PVector p1, PVector p2, PVector p3, int level) {
  if (d == 0) {
    // Sistema de colores fríos mejorado
    float hueBase = map(level, 0, depth, 0, 1);
    color baseColor;
    
    if (hueBase < 0.5) {
      baseColor = lerpColor(coolPalette[8], coolPalette[11], hueBase * 2);
    } else {
      baseColor = lerpColor(coolPalette[11], coolPalette[14], (hueBase - 0.5) * 2);
    }
    
    // Variación dinámica
    float dynamicShift = sin(colorCycle * 0.01 + level * 0.5) * 0.3 + 0.7;
    float r = red(baseColor) * dynamicShift;
    float g = green(baseColor) * dynamicShift;
    float b = blue(baseColor) * dynamicShift;
    
    // Relleno con transparencia
    fill(r, g, b, 85);
    
    // Borde luminoso
    stroke(r * 1.3, g * 1.3, b * 1.3, 100);
    strokeWeight(1.2);
    
    triangle(p1.x, p1.y, p2.x, p2.y, p3.x, p3.y);
    
    // Puntos luminosos en vértices
    noStroke();
    float pointGlow = sin(pulseEffect + level * 0.3) * 0.5 + 0.5;
    fill(175, 238, 238, 120 * pointGlow);
    float pointSize = 4 + sin(pulseEffect + level) * 1.5;
    ellipse(p1.x, p1.y, pointSize, pointSize);
    ellipse(p2.x, p2.y, pointSize, pointSize);
    ellipse(p3.x, p3.y, pointSize, pointSize);
    
    // Líneas de conexión sutiles
    stroke(120, 180, 230, 30);
    strokeWeight(0.5);
    line(p1.x, p1.y, p2.x, p2.y);
    line(p2.x, p2.y, p3.x, p3.y);
    line(p3.x, p3.y, p1.x, p1.y);
  } else {
    PVector mid1 = new PVector((p1.x + p2.x) / 2, (p1.y + p2.y) / 2);
    PVector mid2 = new PVector((p2.x + p3.x) / 2, (p2.y + p3.y) / 2);
    PVector mid3 = new PVector((p1.x + p3.x) / 2, (p1.y + p3.y) / 2);
    
    drawTriangle(d - 1, p1, mid1, mid3, level + 1);
    drawTriangle(d - 1, mid1, p2, mid2, level + 1);
    drawTriangle(d - 1, mid3, mid2, p3, level + 1);
  }
}

void drawSierpinskiUI() {
  btnBack.display();
  
  // Panel de información premium
  noStroke();
  fill(10, 25, 47, 200);
  rect(width - 280, 10, 260, 180, 12);
  
  // Borde con resplandor
  noFill();
  stroke(100, 150, 210, 180);
  strokeWeight(2);
  rect(width - 280, 10, 260, 180, 12);
  
  // Línea decorativa interior
  stroke(65, 105, 180, 100);
  strokeWeight(1);
  line(width - 270, 55, width - 30, 55);
  
  fill(175, 238, 238);
  textAlign(LEFT);
  textSize(17);
  text("🔺 SIERPINSKI", width - 270, 35);
  
  textSize(13);
  fill(150, 200, 250);
  text("Profundidad: " + depth + "/8", width - 270, 72);
  text("Rotación: " + nf(degrees(rotation) % 360, 0, 1) + "°", width - 270, 92);
  
  textSize(12);
  fill(120, 180, 230, 230);
  text("↑/↓  Ajustar profundidad", width - 270, 122);
  text("ESPACIO  Animar", width - 270, 140);
  text("R  Reset rotación", width - 270, 158);
  text("S  Cambiar velocidad", width - 270, 176);
  
  // Indicador de animación mejorado
  if (animate) {
    noStroke();
    fill(127, 255, 212, 200);
    ellipse(width - 35, 35, 18, 18);
    fill(100, 150, 210, 150);
    ellipse(width - 35, 35, 12, 12);
  }
}

// ========== MANDELBROT ==========
void drawMandelbrotScreen() {
  loadPixels();
  
  // Auto exploración mejorada
  if (autoExplore) {
    autoZoomProgress += 0.008;
    float t = autoZoomProgress;
    
    // Transición suave entre puntos de interés
    int nextPoint = (currentPoint + 1) % interestPoints.length;
    float transition = (sin(t * 0.5) + 1) / 2;
    
    if (autoZoomProgress > PI * 2) {
      currentPoint = nextPoint;
      autoZoomProgress = 0;
    }
    
    centerX = lerp(interestPoints[currentPoint].x, interestPoints[nextPoint].x, transition);
    centerY = lerp(interestPoints[currentPoint].y, interestPoints[nextPoint].y, transition);
    zoomLevel = 1 + abs(sin(t * 0.3)) * 50;
  }
  
  float w = 4.0 / zoomLevel;
  float h = (w * (height - 80)) / width;
  float xmin = centerX - w / 2;
  float ymin = centerY - h / 2;
  
  for (int x = 0; x < width; x++) {
    for (int y = 0; y < height - 80; y++) {
      float a = map(x, 0, width, xmin, xmin + w);
      float bi = map(y, 0, height - 80, ymin, ymin + h);
      
      float ca = a;
      float cb = bi;
      int n = 0;
      float smoothValue = 0;
      
      while (n < maxIterations) {
        float aa = a * a - bi * bi;
        float bb = 2 * a * bi;
        a = aa + ca;
        bi = bb + cb;
        
        float distSq = a * a + bi * bi;
        if (distSq > 4) {
          smoothValue = n + 1 - log(log(sqrt(distSq))) / log(2);
          break;
        }
        n++;
      }
      
      int pix = x + y * width;
      
      if (n == maxIterations) {
        pixels[pix] = color(10, 25, 47);
      } else {
        // Paleta fría ultra detallada
        float normalized = smoothValue / maxIterations;
        float shifted = (normalized * 3 + colorShift * 0.01) % 1.0;
        
        color c1, c2;
        float localT;
        
        if (shifted < 0.33) {
          localT = shifted / 0.33;
          c1 = coolPalette[8];  // Cyan profundo
          c2 = coolPalette[10]; // Turquesa medio
        } else if (shifted < 0.66) {
          localT = (shifted - 0.33) / 0.33;
          c1 = coolPalette[10]; // Turquesa medio
          c2 = coolPalette[14]; // Sky blue
        } else {
          localT = (shifted - 0.66) / 0.34;
          c1 = coolPalette[14]; // Sky blue
          c2 = coolPalette[7];  // Azul hielo
        }
        
        color finalColor = lerpColor(c1, c2, localT);
        
        // Bandas de intensidad
        if (n % 6 < 2) {
          float r = red(finalColor) * 1.4;
          float g = green(finalColor) * 1.4;
          float b = blue(finalColor) * 1.4;
          finalColor = color(r, g, b);
        }
        
        pixels[pix] = finalColor;
      }
    }
  }
  
  updatePixels();
  
  if (animate) {
    colorShift += 2;
    if (colorShift > 360) colorShift = 0;
  }
  
  drawMandelbrotUI();
}

void drawMandelbrotUI() {
  btnBack.display();
  
  // Panel de información premium
  noStroke();
  fill(10, 25, 47, 200);
  rect(width - 280, 10, 260, 230, 12);
  
  noFill();
  stroke(65, 105, 180, 180);
  strokeWeight(2);
  rect(width - 280, 10, 260, 230, 12);
  
  stroke(100, 150, 210, 100);
  strokeWeight(1);
  line(width - 270, 55, width - 30, 55);
  
  fill(175, 238, 238);
  textAlign(LEFT);
  textSize(17);
  text("🌌 MANDELBROT", width - 270, 35);
  
  textSize(13);
  fill(150, 200, 250);
  text("Zoom: " + nf(zoomLevel, 0, 2) + "x", width - 270, 72);
  text("Iteraciones: " + maxIterations, width - 270, 92);
  text("Centro X: " + nf(centerX, 0, 4), width - 270, 112);
  text("Centro Y: " + nf(centerY, 0, 4), width - 270, 132);
  
  textSize(12);
  fill(120, 180, 230, 230);
  text("CLICK  Zoom in", width - 270, 162);
  text("↑/↓  Iteraciones", width - 270, 180);
  text("ESPACIO  Animar colores", width - 270, 198);
  text("A  Auto explorar", width - 270, 216);
  text("Z  Reset zoom", width - 270, 234);
  
  // Indicadores mejorados
  if (animate) {
    noStroke();
    fill(127, 255, 212, 200);
    ellipse(width - 35, 35, 18, 18);
    fill(100, 150, 210, 150);
    ellipse(width - 35, 35, 12, 12);
  }
  if (autoExplore) {
    noStroke();
    fill(175, 238, 238, 200);
    ellipse(width - 35, 58, 18, 18);
    fill(65, 105, 180, 150);
    ellipse(width - 35, 58, 12, 12);
  }
}

// ========== EVENTOS ==========
void mousePressed() {
  if (screen == 0) {
    if (btnSierpinski.isMouseOver()) {
      screen = 1;
      rotation = 0;
      pulseEffect = 0;
      colorCycle = 0;
      glowIntensity = 0;
    } else if (btnMandelbrot.isMouseOver()) {
      screen = 2;
      zoomLevel = 1.0;
      centerX = -0.5;
      centerY = 0;
      colorShift = 0;
      autoExplore = false;
      currentPoint = 0;
    }
  } else {
    if (btnBack.isMouseOver()) {
      screen = 0;
      animate = true;
    } else if (screen == 2 && mouseY < height - 80) {
      float w = 4.0 / zoomLevel;
      float h = (w * (height - 80)) / width;
      centerX = map(mouseX, 0, width, centerX - w/2, centerX + w/2);
      centerY = map(mouseY, 0, height - 80, centerY - h/2, centerY + h/2);
      zoomLevel *= 2.5;
    }
  }
}

void keyPressed() {
  if (key == ' ') {
    animate = !animate;
  }
  
  if (screen == 1) {
    if (keyCode == UP && depth < 8) {
      depth++;
    } else if (keyCode == DOWN && depth > 1) {
      depth--;
    } else if (key == 'r' || key == 'R') {
      rotation = 0;
      pulseEffect = 0;
      colorCycle = 0;
    } else if (key == 's' || key == 'S') {
      animationSpeed = (animationSpeed == 0.015) ? 0.03 : 0.015;
    }
  } else if (screen == 2) {
    if (keyCode == UP && maxIterations < 250) {
      maxIterations += 20;
    } else if (keyCode == DOWN && maxIterations > 40) {
      maxIterations -= 20;
    } else if (key == 'a' || key == 'A') {
      autoExplore = !autoExplore;
      autoZoomProgress = 0;
    } else if (key == 'z' || key == 'Z') {
      zoomLevel = 1.0;
      centerX = -0.5;
      centerY = 0;
    }
  }
}

// ========== CLASES ==========
class MenuButton {
  float x, y, w, h;
  String label, subtitle;
  color normalColor, hoverColor;
  float hoverEffect = 0;
  
  MenuButton(float x, float y, float w, float h, String label, color c, String subtitle) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.label = label;
    this.subtitle = subtitle;
    this.normalColor = c;
    this.hoverColor = color(
      min(red(c) * 1.4, 255), 
      min(green(c) * 1.4, 255), 
      min(blue(c) * 1.4, 255)
    );
  }
  
  void display() {
    boolean hover = isMouseOver();
    
    if (hover) {
      hoverEffect = lerp(hoverEffect, 1, 0.15);
    } else {
      hoverEffect = lerp(hoverEffect, 0, 0.15);
    }
    
    pushMatrix();
    translate(x + w/2, y + h/2);
    float scaleEffect = 1 + hoverEffect * 0.06;
    scale(scaleEffect);
    translate(-w/2, -h/2);
    
    // Resplandor
    if (hover) {
      noStroke();
      fill(100, 150, 210, 30);
      rect(-10, -10, w + 20, h + 20, 20);
    }
    
    // Sombra profunda
    fill(10, 25, 47, 150 + hoverEffect * 50);
    noStroke();
    rect(6, 6, w, h, 15);
    
    // Botón principal
    fill(lerpColor(normalColor, hoverColor, hoverEffect));
    stroke(120, 180, 230, 100 + hoverEffect * 155);
    strokeWeight(2 + hoverEffect * 2);
    rect(0, 0, w, h, 15);
    
    // Borde interior decorativo
    noFill();
    stroke(175, 238, 238, 80 + hoverEffect * 80);
    strokeWeight(1);
    rect(8, 8, w - 16, h - 16, 12);
    
    // Texto principal
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(22);
    text(label, w/2, h/2 - 18);
    
    // Subtítulo
    textSize(14);
    fill(175, 238, 238, 230);
    text(subtitle, w/2, h/2 + 15);
    
    // Indicador de hover
    if (hover) {
      noStroke();
      fill(127, 255, 212, 150);
      triangle(w/2 - 10, h - 15, w/2, h - 8, w/2 + 10, h - 15);
    }
    
    popMatrix();
  }
  
  boolean isMouseOver() {
    return mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h;
  }
}

class Button {
  float x, y, w, h;
  String label;
  color normalColor;
  float hoverEffect = 0;
  
  Button(float x, float y, float w, float h, String label, color c) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.label = label;
    this.normalColor = c;
  }
  
  void display() {
    boolean hover = isMouseOver();
    
    if (hover) {
      hoverEffect = lerp(hoverEffect, 1, 0.2);
    } else {
      hoverEffect = lerp(hoverEffect, 0, 0.2);
    }
    
    // Sombra
    noStroke();
    fill(10, 25, 47, 100 + hoverEffect * 50);
    rect(x + 3, y + 3, w, h, 10);
    
    // Botón
    fill(normalColor, 180 + hoverEffect * 75);
    stroke(100, 150, 210, 150 + hoverEffect * 105);
    strokeWeight(1.5 + hoverEffect);
    rect(x, y, w, h, 10);
    
    // Texto
    fill(175, 238, 238);
    textAlign(CENTER, CENTER);
    textSize(14);
    text(label, x + w/2, y + h/2);
  }
  
  boolean isMouseOver() {
    return mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h;
  }
}

class Particle {
  float x, y, vx, vy, size;
  color c;
  float alpha;
  
  Particle() {
    reset();
  }
  
  void reset() {
    x = random(width);
    y = random(height);
    vx = random(-0.8, 0.8);
    vy = random(-0.8, 0.8);
    size = random(2, 6);
    int colorIndex = int(random(8, 16));
    c = coolPalette[colorIndex];
    alpha = random(40, 120);
  }
  
  void update() {
    x += vx;
    y += vy;
    
    if (x < 0 || x > width) vx *= -1;
    if (y < 0 || y > height) vy *= -1;
  }
  
  void display() {
    noStroke();
    fill(red(c), green(c), blue(c), alpha);
    ellipse(x, y, size, size);
    
    // Resplandor sutil
    fill(red(c), green(c), blue(c), alpha * 0.3);
    ellipse(x, y, size * 2, size * 2);
  }
}

class Star {
  float x, y, brightness, twinkleSpeed;
  float baseSize;
  
  Star() {
    x = random(width);
    y = random(height);
    brightness = random(100, 255);
    twinkleSpeed = random(0.02, 0.08);
    baseSize = random(1, 3);
  }
  
  void update() {
    brightness += sin(frameCount * twinkleSpeed) * 3;
    brightness = constrain(brightness, 80, 255);
  }
  
  void display() {
    noStroke();
    
    // Resplandor
    fill(150, 200, 250, brightness * 0.3);
    ellipse(x, y, baseSize * 3, baseSize * 3);
    
    // Estrella principal
    fill(175, 238, 238, brightness);
    ellipse(x, y, baseSize, baseSize);
    
    // Destellos ocasionales
    if (random(1) < 0.01) {
      stroke(255, 255, 255, 200);
      strokeWeight(1);
      line(x - baseSize * 2, y, x + baseSize * 2, y);
      line(x, y - baseSize * 2, x, y + baseSize * 2);
    }
  }
}
