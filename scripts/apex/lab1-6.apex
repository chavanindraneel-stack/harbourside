Map<String,Decimal> basePremiums = new Map<String,Decimal>{
    'Hospital' => 210.00,
    'Extras' => 65.50,
    'Combined' => 260.00
}

System.debug('Premium for Extras: ' + basePremiums.get('Extras'));

for (String cover : basePremiums.keySet()){
    System.debug(cover + ' -> ' + basePremiums.get(cover));
}

System.debug(basePremiums.get('Travel'));
Decimal travel - basePremiums.get('Travel') ?? 0;
System.debug('Travel (safe): ' + travel);

List<String>  claimCovers = new List<String>{'Hospital', 'Extras', 'Hospital', 'Extras', 'Combined', 'Extras'};
List<Decimal> claimAmts   = new List<Decimal>{1400, 85.5, 300, 60, 950, 120};

Map<String,Decimal> totals = new Map<String, Decimal>();
for(Integer i=0; i < claimCovers.size(); i++){
    String cover = claimCovers[i];
    totals.put(cover, (totals.get(cover) ?? 0) + claimAmts[i]);
}

for (String cover : totals.keySet()) {
    System.debug('Total claimed on ' + cover + ': $' + totals.get(cover));
}

// Step 5
Map<String, Integer> counts = new Map<String, Integer>();
for (String cover : claimCovers) {
    counts.put(cover, (counts.get(cover) ?? 0) + 1);
}
System.debug('Claim counts: ' + counts);