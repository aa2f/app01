namespace app01;
using { cuid, Currency } from '@sap/cds/common';

@assert.unique: { customerID: [customerID] }
entity Customer : cuid {
  customerID: String(36) @mandatory;
  name: String(100);
  redeemValue: Decimal(10,2);
  Currency: Currency;
}

@assert.unique: { purchaseID: [purchaseID] }
entity Purchase : cuid {
  purchaseID: String(36) @mandatory;
  purchaseValue: Decimal(10,2);
  Currency: Currency;
  customer: Association to Customer;
}

