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
