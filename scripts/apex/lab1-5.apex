List<String> coverList = new List<String>{'Hospital', 'Extras', 'Hospital', 'Combined', 'Extras'};
System.debug('List size: ' + coverList.size());

Set<String> coverSet = new Set<String>(coverList);
System.debug('Set size: ' + coverSet.size());
System.debug('Has ambulance? ' + coverSet.contains('Ambulance'));
System.debug('Has Extras?' + coverSet.contains('Extras'));

