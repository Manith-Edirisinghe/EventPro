package model;

public class Event {
    private int id;
    private String title;
    private String description;
    private String location;
    private String category;
    private String ogName;
    private String ogEmail;
    private String ogContact;
    private String budget;
    private String audience;
    private String goals;

    // Constructors
    public Event() {}

    public Event(int id, String title, String description, String location, String category, String ogName, String ogEmail, String ogContact, String budget, String audience, String goals) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.location = location;
        this.category = category;
        this.ogName = ogName;
        this.ogEmail = ogEmail;
        this.ogContact = ogContact;
        this.budget = budget;
        this.audience = audience;
        this.goals = goals;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public String getOgName() { return ogName; }
    public void setOgName(String ogName) { this.ogName = ogName; }
    public String getOgEmail() { return ogEmail; }
    public void setOgEmail(String ogEmail) { this.ogEmail = ogEmail; }
    public String getOgContact() { return ogContact; }
    public void setOgContact(String ogContact) { this.ogContact = ogContact; }
    public String getBudget() { return budget; }
    public void setBudget(String budget) { this.budget = budget; }
    public String getAudience() { return audience; }
    public void setAudience(String audience) { this.audience = audience; }
    public String getGoals() { return goals; }
    public void setGoals(String goals) { this.goals = goals; }
}
