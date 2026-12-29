Decimal applyDiscount(Decimal amount, Decimal percent){
    return (amount - (0.01 * percent * amount)).setScale(2);
}

Boolean isHighValue(Decimal amount){
    if (amount > 1000){
        return true;
    }else{
        return false;
    }
}

List<Decimal> claimAmounts = new List<Decimal>{120, 85.5, 1400, 60, 300};

for (Decimal amounts : claimAmounts){
    System.debug('Claim $' + amounts + ' -> after 10% discount: $' + applyDiscount(amounts, 10) + ' | High value: ' + isHighValue(amounts));
}
Decimal sumClaims(List<Decimal> amounts) {
    Decimal total = 0;
    for (Decimal amount : amounts) {
        if (amount == null) {
            continue;
        }
        total += amount;
    }
    return total;
}

String ageBand(Integer age) {
    if (age == null) {
        return 'Age unknown';
    }
    if (age < 31) {
        return 'Youth';
    }
    if (age < 65) {
        return 'Standard';
    }
    return 'Senior';
}

Map<String, Decimal> totalByCover(List<String> covers, List<Decimal> amounts) {
    Map<String, Decimal> totals = new Map<String, Decimal>();
    for (Integer i = 0; i < covers.size(); i++) {
        totals.put(covers[i], (totals.get(covers[i]) ?? 0) + amounts[i]);
    }
    return totals;
}

void printBand(String name, Integer age) {
    System.debug(name + ' is ' + ageBand(age));
}

// ---- Calls (put these in the script section at the bottom) ----
System.debug('Total: ' + sumClaims(claimAmounts));
System.debug('Total with nulls: ' + sumClaims(new List<Decimal>{120, null, 85.5}));

System.debug(ageBand(null) + ', ' + ageBand(25) + ', ' + ageBand(31) + ', ' + ageBand(64) + ', ' + ageBand(65));

List<String>  claimCovers = new List<String>{'Hospital', 'Extras', 'Hospital', 'Extras', 'Combined', 'Extras'};
List<Decimal> claimAmts   = new List<Decimal>{1400, 85.5, 300, 60, 950, 120};
System.debug('By cover: ' + totalByCover(claimCovers, claimAmts));

printBand('Aisha', 34);
printBand('George', 71);

void tryToZero(Decimal amount) {
    amount = 0;
}
void addAdminFee(List<Decimal> amounts) {
    amounts.add(25);
}

Decimal premium = 185.50;
tryToZero(premium);
System.debug('Premium after tryToZero: ' + premium);

List<Decimal> someClaims = new List<Decimal>{120, 300};
addAdminFee(someClaims);
System.debug('Claims after addAdminFee: ' + someClaims);