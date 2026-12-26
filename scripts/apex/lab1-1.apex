Decimal monthlyPremium = 185.50;
Integer months = 12;
Decimal annualPremium = monthlyPremium * months;
Decimal discountRate = 0.04;
Decimal discountedPremium = annualPremium - (discountRate * annualPremium);
System.debug('Annual premium with 2 decimals ' + discountedPremium.setScale(2));