using { app01 as my } from '../db/schema.cds';

@path: '/service/app01'
@requires: 'authenticated-user'
service app01Srv {
  @odata.draft.enabled
  entity Customer as projection on my.Customer;
  @odata.draft.enabled
  entity Purchase as projection on my.Purchase;
}