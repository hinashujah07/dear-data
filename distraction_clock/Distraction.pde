class Distraction {
  int id;
  String from, to, category, dateText, timeText;
  float minutes;
  int hour, minute;
  int epochDay;
  int dayIndex;
  
  float angle, baseR, len;
  float baseX, baseY, tipX, tipY;
  
  Distraction (int id, TableRow r) {
    this.id = id;
    from = cell(r, "from");
    to = cell(r, "to");
    dateText = cell(r, "time");
    timeText = cell(r, "
  }
}
