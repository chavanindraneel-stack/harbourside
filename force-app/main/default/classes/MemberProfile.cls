public class MemberProfile {
    // Data: what every member HAS
    public String name;
    public Integer age;
    public String coverType;

    // Constructor: runs once when you build a new object
    public MemberProfile(String name, Integer age, String coverType) {
        this.name = name;
        this.age = age;
        this.coverType = coverType;
    }

    // Behaviour: what every member can DO
    public String summary() {
        return name + ' (' + age + ') - ' + coverType + ' cover';
    }
}