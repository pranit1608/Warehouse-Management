public with sharing class QuotePricing {
    @AuraEnabled
    public static void recalculatePricing(Id quoteId){
       if (quoteId == null){
        return ;
       }
       // Fetch quote with its line items
       Quote qt = [Select Id, Recommended_Discount__c, (Select Id, UnitPrice, Quantity from QuoteLineItems) from Quote where Id = :quoteId];

      Decimal totalAmount=0;

      // used loop to calculate total amount 
      for (QuoteLineItem qli : qt.QuoteLineItems){
          totalAmount += (qli.UnitPrice * qli.Quantity ) ;
    }
    Decimal recommendedDiscount = 0;

    // Business pricing rules 
    if (totalAmount < 50000){
        recommendedDiscount = 10 ;
    } else if (totalAmount <= 100000){
        recommendedDiscount = 20;
    }else {
        recommendedDiscount = 40;
    }
    // update calculate discount 
    qt.Recommended_Discount__c = recommendedDiscount;

    update qt;
}
}