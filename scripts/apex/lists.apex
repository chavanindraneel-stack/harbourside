List<String> covers = new List<String>{'Hospital', 'Extras'};
covers.add('Combined');
covers.add('Ambulance');
System.debug('List: ' + covers + ' | size ' + covers.size());
System.debug('First: ' + covers[0] + ' | Last: ' + covers[covers.size() - 1]);
System.debug('Contains Extras? ' + covers.contains('Extras'));
System.debug('Position of Combined: ' + covers.indexOf('Combined'));

covers.set(0, 'Hospital Gold');
covers.remove(1);
System.debug('After set + remove: ' + covers);

covers.sort();
System.debug('Sorted: ' + covers);

List<String> empty = new List<String>();
System.debug('Empty? ' + empty.isEmpty());