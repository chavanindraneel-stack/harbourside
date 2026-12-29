MemberProfile aisha  = new MemberProfile('Aisha', 34, 'Extras');   // full constructor
MemberProfile george = new MemberProfile('George', 71);            // shortcut constructor

System.debug(aisha.summary());
System.debug(george.summary());

System.debug('George is senior? ' + george.isSenior);
System.debug('Aisha is senior? '  + aisha.isSenior);
System.debug('Aisha joined on: '  + aisha.joinedOn);

aisha.age = 66;                                   // allowed: age has a public set
System.debug('Aisha is senior now? ' + aisha.isSenior);

List<MemberProfile> members = new List<MemberProfile>{
    new MemberProfile('Priya', 28, 'Combined'),
    new MemberProfile('Tom', 52),
    new MemberProfile('Grace', 80, 'Extras'),
    new MemberProfile('Ben', null)
};

Integer seniorCount = 0;
Map<String, Integer> byCover = new Map<String, Integer>();

for (MemberProfile m : members) {
    if (m.isSenior) {
        seniorCount++;
    }
    byCover.put(m.coverType, (byCover.get(m.coverType) ?? 0) + 1);
}

System.debug('Seniors: ' + seniorCount);
System.debug('By cover: ' + byCover);