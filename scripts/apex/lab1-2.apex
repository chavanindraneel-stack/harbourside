Integer age = 34;
if (age < 31){
    System.debug('Youth discount eligible');
} else if (age >= 31 && age <= 64){
    System.debug('Standard');
} else{
    System.debug('Senior rates');
}

String coverType = 'Hospital';

switch on coverType {
    when 'Hospital' {
        System.debug('Covers in-hospital treatment');
    }
    when 'Extras', 'Ambulance' {
        System.debug('Covers out-of-hospital services');
    }
    when 'Combined' {
        System.debug('Covers hospital and extras');
    }
    when null {
        System.debug('No cover type set');
    }
    when else {
        System.debug('Unknown cover type: ' + coverType);
    }
}

Boolean isActive = true;
Decimal claimAmount = 1400;
if (isActive == false){
    System.debug('Reject - policy lapsed');
} else if (claimAmount > 1000 || coverType == null){
    System.debug('Manual review');
} else {
    System.debug('Auto-approve');
}