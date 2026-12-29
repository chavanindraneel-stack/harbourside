List<String> names = new List<String>{
    'Priya', 'Aisha', 'Tom', null, 'Aisha', 'George',
    'Tom', 'Amir', 'Grace', 'Priya', 'Ben'
};

System.debug('Raw names: ' + names);
System.debug('Raw count: ' + names.size());

List<String> nonNull = new List<string>();
for (String item : names){
    if(item == null){
        continue;
    }
    else{
        nonNull.add(item);
    }
}

System.debug('Without nulls: ' + nonNull.size() + ' ' + nonNull);

Set<String> uniqueNames = new Set<String>(withoutNulls);
System.debug('Unique: ' + uniqueNames.size() + ' ' + uniqueNames);