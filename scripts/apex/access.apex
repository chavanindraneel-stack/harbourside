MemberPolicy pol = new MemberPolicy('HH-1001', 'Hospital', 185.50);

System.debug(pol.summary());
System.debug('Annual: $' + pol.getAnnualPremium());

System.debug('Increase 15%? ' + pol.applyIncrease(15));
System.debug('Increase 4%? '  + pol.applyIncrease(4));
System.debug('Increase 3%? '  + pol.applyIncrease(3));

System.debug(pol.summary());
System.debug('Annual now: $' + pol.getAnnualPremium());