MemberProfile a = new MemberProfile('Aisha', 34, 'Hospital');
MemberProfile b = a;              // no new object, b points at the same one

b.coverType = 'Extras';

System.debug('a says: ' + a.coverType);
System.debug('b says: ' + b.coverType);

// Now compare with a real second object
MemberProfile c = new MemberProfile('Aisha', 34, 'Hospital');
c.coverType = 'Combined';
System.debug('a still says: ' + a.coverType);
System.debug('c says: ' + c.coverType);