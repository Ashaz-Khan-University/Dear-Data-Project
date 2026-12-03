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
    noStroke();
    fill(GetCategoryColour(category));
    ellipse(x,y,10,10);
  }
  
  boolean IsHovered() {
    return dist(mouseX, mouseY,x,y) < 8;
  }
  
 
    
    
  }
 
  
