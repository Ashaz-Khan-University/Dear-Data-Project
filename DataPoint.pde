// Each Datapoint represents one row of the table
class DataPoint {
  String day, time, device, duration, category, reason; // Data for this row
  float x, y; // Where the point is drawn
  
  DataPoint(String day, String time, String device, String duration, String category, String reason) { // Stores each column for a single point
    this.day = day;
    this.time = time;
    this.device = device;
    this.duration = duration;
    this.category = category;
    this.reason = reason;
    
    int ring = 0; // Deterimines which ring  represents each day, 0 = monday
    for (int i = 0; i < days.length; i++) {
      if (days[i].equals(day)) {
        ring = i; // Places the point on the ring that the day corresponds to
      }
    }
    float angle = ConvertTime(time); // Converts time to determine where the point is located on the ring
    float r = radius + ring * gaps;
    x = cx + cos(angle) * r;
    y = cy + sin(angle) * r;
  }
  
  void Display() { //Draws the point with it's category colour
  
  if (hidden[CategoryNumber(category)]) {
    return;
  }
    if (IsHovered()) { // Checks if mouse is hovering over a datapoint
      stroke(0);
      strokeWeight(2);
    }
    else
      noStroke();
    fill(GetCategoryColour(category));
    ellipse(x,y,GetSize(),GetSize());
    strokeWeight(1);
  }
  
  boolean IsHovered() {
    if (hidden[CategoryNumber(category)]) {
      return false;
    }
    return dist(mouseX, mouseY,x,y) < GetSize() / 2 + 2; // The hover area must match the specific datapoint size including it's boundaries
  }
  
  
  float GetSize() { //Gets teh size of the datapoints based on duration
    if (duration.equals("<1")) {
      return 7;
    }
    if (duration.equals("1-2")) {
      return 11;
    }
    if (duration.equals("2-5")) {
      return 15;
    }
   return 19; // If Datapoint is >5
  }
 
    
    
  }
 
  
