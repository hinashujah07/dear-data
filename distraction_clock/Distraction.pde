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
    timeText = cell(r, "time");
    minutes = parseDuration(cell(r, "duration"));
    
    String c = cell(r, "category");
    category = isKnownCategory(c) ? c : guessCategory(to);
    
    String clean = timeText.replaceAll("^0-9:]", "");
    if (clean.length() == 0) clean = "0:00";
    String[] t = split(clean, ':');
    hour = int(t[0]);
    minute = t.length > 1 ? int(t[1]) : 0;
    
    String[] d = split(dateText, '/');
    int year = int(d[2]);
    if (year < 100) year += 2000;
    epochDay = (int) LocalDate.of(year, int(d[1]), int(d[0])).toEpochDay();
  }
  
  void layout() {
    angle = hourAngle(hour + minute / 60.0);
    baseR = dayRadius(dayIndex);
    len = petalLength(minutes);
    baseX = cx + cos(angle) * baseR;
    baseY = cy + sin(angle) * baseR;
    tipX = cx + cos(angle) * (baseR + len);
    tipY = cy + sin(angle) * (baseR + len);
  }
}
