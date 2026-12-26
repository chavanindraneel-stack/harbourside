String reason = 'Physio after knee surgery';
//Fix 1: explicit check. Use when a missing value needs its own handling
if(reason != null){
    System.debug('Fix 1 length: ' + reason.length());
} else{
    System.debug('Fix 1: no reason given');
}

//Fix 2: Safe navigation. Use when null can flow through and be handled later.
Integer len = reason?.length();
System.debug('Fix 2 length: ' + len);

//Fix 3: isBlank. Use for text where empty or spaces also count as missing.
if (String.isBlank(reason)){
    System.debug('Fix 3: no reason given');
} else{
    System.debug('Fix 3 length: ' + reason.length());
}