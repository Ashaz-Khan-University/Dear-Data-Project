  ArrayList<DataPoint> points = new ArrayList<DataPoint>(); // Holds one datapoint object in each row of the CSV file
  String[] days = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday"}; // One circle per day represented as clocks
  String[] categories = {"social", "work study", "travel info", "device check", "entertainment", "daily life", "other"}; // Category used for key to identify data more easily 
  float cx = 450; // x and y coordinates of center of the circle
  float cy = 450;
  float radius = 120; // radius of each circle
  float gaps = 55; // gap size between each circle
  
  
  
  void setup () {
    size(1100,900);
    LoadData();
    
  }
  
  void draw() {
    background(250); // clear the screen each frame
    drawClock(); // Drawing 24h clock with and times
    for (DataPoint p : points) { // go through every object in the table
      p.Display(); // each object draws itself
    }
    DrawKey(); // key will be shown on the right
  }
    
  void LoadData() { // Method for loading the data from the csv file
    Table table = loadTable("data.csv", "header"); // Load table headings
    for (TableRow row : table.rows()) { // Getss each row for each data point
      DataPoint p = new DataPoint (row.getString("Day"), row.getString("Time"), row.getString("Device"),row.getString("Duration"),row.getString("Category"),row.getString("Reason")); // Ensures headings match to those of the csv file
      points.add(p); //adds all the points according to "DataPoint"
      }
    }
    
  float ConvertTime (String time) { // Converts time into a fomrat that can be displayed on the clock
    String[] parts = split(time, ':'); // 07:45 from data splits and becomes "07" and "45" indicating hours and seconds
    float hours = int(parts[0]) + int(parts[1]) / 60.0; // 07:45 becomes 7.75 hours
    return map(hours, 0, 24, -HALF_PI, TWO_PI - HALF_PI); // 0 hours is at the top, going clockwise, starts at midnight 00:00
  
  }
  
  color GetCategoryColour (String category) { // Seperates each category by coluor
    if (category.equals("social")) {
      return color (231,76,60);
    }
    if (category.equals("work study")) {
      return color (52,152,219);
    }
    if (category.equals("travel info")) {
      return color (39,174,96);
    }
    if (category.equals("device check")) {
      return color (155,89,182);
    }
    if (category.equals("entertainment")) {
      return color (243,156,18);
    }
    if (category.equals("daily life")) {
      return color (22,160,133);
    }
    else {
      return color(127,140,141);
    }
  }
  // Draws the circles with day names and hour numbers
  void drawClock() {
    textAlign(CENTER,CENTER); 
    for (int i = 0; i < days.length; i++) { // One cicle per day for 5 days
      float r = radius + i * gaps; // Circles get bigger each day
      noFill();
      stroke(200);
      ellipse(cx,cy,r*2,r*2);
      fill(150);
      textSize(10);
      text(days[i].substring(0,3), cx, cy - r); // Displays day on top of circle
      }
    fill(60);
    textSize(14);
    float outer = radius + (days.length - 1) * gaps + 35; // Display times outside the clock
    for (int h = 0; h < 24; h++) {
      float a = map(h, 0, 24, -HALF_PI, TWO_PI - HALF_PI); // Display the time at an angle for each hour
      text(h, cx + cos(a) * outer, cy + sin(a) * outer); // Rotate the time to ensure it shows a thte right spot
    }
   }
   
  void DrawKey() { // Draws the key on the side to distinguish categories in a list format
    textAlign(LEFT,CENTER);
    textSize(14);
    noStroke();
    for (int i = 0; i < categories.length; i++) {
      float y = 150 + i * 30;
      fill(GetCategoryColour(categories[i]));
      rect(880,y - 8,16,16);
      fill(40);
      text(categories[i], 910, y);
    }
  }
