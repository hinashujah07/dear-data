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
