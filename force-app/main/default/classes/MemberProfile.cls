public class MemberProfile {
    // Properties
    public String name { get; set; }
    public Integer age { get; set; }
    public String coverType { get; set; }
    public Date joinedOn { get; private set; }

    // Calculated property
    public Boolean isSenior {
        get { return age != null && age >= 65; }
    }

    // Full constructor
    public MemberProfile(String name, Integer age, String coverType) {
        this.name = name;
        this.age = age;
        this.coverType = coverType;
        this.joinedOn = Date.today();
    }

    // Shortcut constructor: defaults to Hospital cover
    public MemberProfile(String name, Integer age) {
        this(name, age, 'Hospital');
    }

    public String summary() {
        return name + ' (' + age + ') - ' + coverType + ' cover';
    }
}