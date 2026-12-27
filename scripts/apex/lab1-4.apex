List<Decimal> claimAmounts = new List<Decimal>{120, 85.5, 1400, 60, 300};

Decimal total = 0;
Decimal largest = null;
for (Decimal amount : claimAmounts){
    total += amount;
    if(largest == null || amount > largest){
        largest = amount;
    }
    if (amount > 100){
        overHundred++;
    }
}

System.debug('For-each -> Total: ' + total + ',Largest: ' + largest + ', Over $100: ' + overHundred);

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