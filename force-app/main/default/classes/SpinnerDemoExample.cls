public with sharing class SpinnerDemoExample {
    @AuraEnabled(cacheable=false)
    public static String getData() {
        // Simulating a 3 second delay (like a real API call)
        Long startTime = System.currentTimeMillis();
        while (System.currentTimeMillis() - startTime < 3000) {
            // wait
        }
        return 'Fetched successfully after delay!';
    }
}