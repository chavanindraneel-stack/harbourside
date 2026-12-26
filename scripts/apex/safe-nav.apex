String reason = 'Physio';
Decimal claimAmount = 1400.456;
Date renewalDate = Date.newInstance(2027, 3, 1);

System.debug('1: ' + reason?.length());
System.debug('2: ' + reason?.toUpperCase());
System.debug('3: ' + claimAmount?.setScale(2));
System.debug('4: ' + renewalDate?.addDays(30));

String memberName = '  aisha khan  ';
System.debug('5: [' + memberName?.trim()?.toUpperCase() + ']');

String missingName;
System.debug('6: [' + missingName?.trim()?.toUpperCase() + ']');

String coverType;
Decimal excess;
Integer age;

System.debug('1: ' + (coverType ?? 'Not set'));
System.debug('2: ' + (excess ?? 0));
System.debug('3: ' + (age ?? -1));

// The trap: ?? only replaces NULL
String emptyNote = '';
String spacesNote = '   ';
System.debug('4: [' + (emptyNote ?? 'No note') + ']');
System.debug('5: [' + (spacesNote ?? 'No note') + ']');