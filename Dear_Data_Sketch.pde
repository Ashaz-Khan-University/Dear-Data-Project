  ArrayList<DataPoint> points = new ArrayList<DataPoint>(); // Holds one datapoint object in each row of the CSV file
  String[] days = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday"}; // One circle per day represented as clocks
  String[] categories = {"social", "work study", "travel info", "device check", "entertainment", "daily life", "other"}; // Category used for key to identify data more easily 
  float cx = 380; // x and y coordinates of center of the circle
  float cy = 350;
  float radius = 90; // radius of each circle
  float gaps = 40; // gap size between each circle
  boolean[] hidden = new boolean[7]; // Stores which data will be hidden when filtered
  
  
  PFont boldFont; // bold font for the day names and key title
  PFont normalFont; // normal font for everything else

  void setup () {
    size(1000,700);
    boldFont = createFont("Arial Bold", 26);
    normalFont = createFont("Arial", 20);
    LoadData();
    
  }
  
  void draw() {
    background(250); // clear the screen each frame
    drawClock(); // Drawing 24h clock with and times
    for (DataPoint point : points) { // go through every object in the table
      point.Display(); // each object draws itself
    }
    DrawKey(); // key will be shown on the right
    DrawDetails(); //Draws the details with information about the highlighted datapoint
  }
    
  void LoadData() { // Method for loading the data from the csv file
    Table table = loadTable("data.csv", "header"); // Load table headings
    for (TableRow row : table.rows()) { // Getss each row for each data point
      DataPoint point = new DataPoint (row.getString("Day"), row.getString("Time"), row.getString("Device"),row.getString("Duration"),row.getString("Category"),row.getString("Reason")); // Ensures headings match to those of the csv file
      points.add(point); //adds all the points according to "DataPoint"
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
      }
    fill(0); // Drawing day names
    textFont(boldFont);
    textSize(16);
    for (int i = 0; i < days.length; i++) { // For each day 
      float r = radius + i * gaps;
      text(days[i], cx, cy - r + gaps / 2); //Displays the days slighlt in between the circles for better visibility
    }
    fill(60);
    textFont(normalFont);
    textSize(14);
    float outer = radius + (days.length - 1) * gaps + 35; // Display times outside the clock
    for (int h = 0; h < 24; h++) {
      float a = map(h, 0, 24, -HALF_PI, TWO_PI - HALF_PI); // Display the time at an angle for each hour
      text(h, cx + cos(a) * outer, cy + sin(a) * outer); // Rotate the time to ensure it shows a thte right spot
    }
   }
   
  void DrawKey() { // Draws the key on the side to distinguish categories in a list format
    textAlign(LEFT,CENTER);
    fill(0);
    textFont(boldFont);
    textSize(26);
    text("Key",760,90);
    textFont(normalFont);
    textSize(20);
    for (int i = 0; i < categories.length; i++) {
      float y = KeyY(i);
      color c = GetCategoryColour(categories[i]);
      if (hidden[i]) {
        fill(255);
        stroke(c);
        strokeWeight(4);
      } else if (MouseOverKey(i)) {
        fill(lerpColor(c, color(255), 0.5));
        stroke(0);
        strokeWeight(2);
      }
        else {
          fill(c);
          noStroke();
      }
      rect(760,y - 10,20,20);
      fill(40);
      text(categories[i], 795, y);
    }
    strokeWeight(1);
  }
  
  float KeyY (int i) { // Gets the y position of the ith square
    return 150 + i * 36;
  }
  
  boolean MouseOverKey(int i) {
    return mouseX > 760 && mouseX < 920 && abs(mouseY - KeyY(i)) < 16;
  }
  
  int CategoryNumber(String category) { // Returns the position of a category in the list
    for (int i = 0; i < categories.length; i++) {
      if (categories[i].equals(category)) {
        return i;
      }
    }
   return categories.length - 1;
  }
  
  void mousePressed() {
    for (int i = 0; i < categories.length; i++) {
      if (MouseOverKey(i)) {  // If clicked while on the key square 
        hidden[i] = !hidden[i]; // Changes between visible and invisible
      }
    }
  }
  
  void DrawDetails() {
    fill(0);
    textFont(boldFont);
    textSize(26);
    textAlign(LEFT,CENTER);
    text("Details",770,440); // Details heading written the same format as Key heading
    textFont(normalFont);
    textSize(17);
    textAlign(LEFT,TOP);
    for (DataPoint p : points) { // Checks all points to see which one is hovered over
      if (p.IsHovered()) {
      text("Day: " + p.day, 760, 475);
      text("Time: " + p.time, 760, 505);
      text("Device: " + p.device, 760, 535);
      text("Duration: " + p.duration + " mins", 760, 565);
      text("Category: " + p.category, 760, 595);
      text("Reason: " + p.reason, 760, 625, 220, 60); // If reason is too long then show the rest of the message on a new line under it.
      }
    }
  }
 
