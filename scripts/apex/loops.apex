List<Decimal> claimAmounts = new List<Decimal>{120, 85.5, 1400, 60, 300};
System.debug('Number of claims: ' + claimAmounts.size());
System.debug('First: ' + claimAmounts[0] + ',Last: ' + claimAmounts[4]);

for (Integer i=0; i < claimAmounts.size(); i++){
    System.debug('Counter loop - Claim ' + (i + 1) + ': $' + claimAmounts[i]);
}

for (Decimal amount : claimAmounts){
    System.debug('For-each loop - Claim: $' + amount);
}

Decimal premium = 185.50;
Integer years = 0;
while(premium <= 250){
    premium = premium * 1.05;
    years++;
}
System.debug('Years until over $250: ' + years + ' (premium $' + premium.setScale(2)+ ')');