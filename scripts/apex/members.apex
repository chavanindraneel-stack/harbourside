apex
// Build three objects from the same class
MemberProfile aisha = new MemberProfile('Aisha', 34, 'Hospital');
MemberProfile tom   = new MemberProfile('Tom', 52, 'Extras');
MemberProfile priya = new MemberProfile('Priya', 28, 'Combined');

// Put them in a list
List<MemberProfile> members = new List<MemberProfile>();
members.add(aisha);
members.add(tom);
members.add(priya);

// Loop over the list and print each one
for (MemberProfile m : members) {
    System.debug(m.summary());
}
System.debug('Total members: ' + members.size());