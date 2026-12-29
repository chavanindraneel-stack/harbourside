List<String> coverList = new List<String>{'Hospital', 'Extras', 'Hospital', 'Combined', 'Extras'};
System.debug('List size: ' + coverList.size());

Set<String> coverSet = new Set<String>(coverList);
System.debug('Set size: ' + coverSet.size());
System.debug('Has ambulance? ' + coverSet.contains('Ambulance'));
System.debug('Has Extras?' + coverSet.contains('Extras'));

coverSet.add('hospital');
System.debug('Size after adding lower-case hospital: '+coverSet.size());

System.debug('Add Extras again? ' + coverSet.add('Extras'));
System.debug('Add Ambulance? ' + coverset.add('Ambulance'));

List<String> sortedCovers = new List<String>(coverSet);
sortedCovers.sort();
System.debug('Sorted unique: ' + sortedCovers);
