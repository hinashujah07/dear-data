import java.time.LocalDate;

Table table;

ArrayList<Distraction> items = new ArrayList<Distraction>();

float s = 0.74;
float mx, my;

float cx = 440, cy = 450;
float innerR = 90;
float outerR = 290;
int maxDay = 1;
float maxMinutes = 1;
float totalMinutes = 0;

String[] cats = {"Phone",  "Friends/Family", "Food", "Sleep/Nap", "Other"};
String filter = null; 
Distraction hovered = null;

float legendX = 860, legendY = 120, legendRow = 34;

void setup() {
  size(770,630);
  pixelDensity(2);
  textFont(createFont("Arial", 32, true));
  smooth(8);
  
  table = loadTable("distractions.csv", "header");
  if (table == null) {
    println("File not found.");
    exit();
    return;
  }
  
  int id = 1;
  int rowNum = 2;
  for (TableRow r : table.rows()) {
    try {
      if (cell(r, "date").length() == 0) { rowNum++; continue; }   // skip blank rows
      Distraction d = new Distraction(id, r);
      items.add(d);
      maxMinutes = max(maxMinutes, d.minutes);
      totalMinutes += d.minutes;
      id++;
    } catch (Exception e) {
      println("Skipped spreadsheet row " + rowNum + ": " + e);
    }
    rowNum++;
  }  
  
  InList days = new InList();
  for (Distraction d : items) {
    if (!days.hasValue(d.epochDay)) days.append(d.epochDay);
  }
  days.sort();
  maxDay = max(1, days.size() - 1);
  
  for (Distraction d : items) {
    d.dayIndex = days.index(d.epochDay);
    d.layout();
  }
  
  println("Loaded " + items.size() + " distractions on" + days.size() + "different days");
  if (days.size() > 0) {
    println("First date: " + LocalDate.ofEpochDay(days.get(0)) + LocalDate.ofEpochDay(days.get(days.size() - 1)));
  }
}

void draw() {
  mx = mouseX / S;
  my = mouseY / S;
  
  background(250, 247, 242);
  scale(S);
  
  drawClockFace();
  
  hovered = null;
  float best = 12 / S;
  for (Distraction d : items) {
    if (!d.visible()) continue;
    float dd = d.mouseDistance();
    if (dd < best) {
      best = dd;
      hovered = d;
    }
  }
  
  if (hovered != null) cursor(HAND); else cursor(ARROW);
  
  for (Distration d : items) d.display(false);
  if (hovered != null) hovered.display(true);
  
  drawCentre();
  drawLegend();
  drawTitle();
  if (hovered != null) drawTooltip(hovered);
}

void drawClockFace() {
  noStroke();
  fill(40, 50, 90, 18);
  arc(cx, cy, (outerR + 80) * 2, (outerR + 80) * 2, hourAngle(23), hourAngle(31), PIE);
  
  noFill();
  strokeWeight(1);
  for (int i = 0; i <= maxDAy; i++) {
    float r = dayRadius(i);
    stroke(0, i%7 == 0 ? 35 : 14);
    ellipse(cx, cy, r * 2, r * 2);
  }
    


  
