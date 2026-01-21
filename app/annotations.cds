using { app01Srv } from '../srv/service.cds';

annotate app01Srv.Customer with @UI.HeaderInfo: { TypeName: 'Customer', TypeNamePlural: 'Customers', Title: { Value: customerID } };
annotate app01Srv.Customer with {
  ID @UI.Hidden @Common.Text: { $value: customerID, ![@UI.TextArrangement]: #TextOnly }
};
annotate app01Srv.Customer with @UI.Identification: [{ Value: customerID }];
annotate app01Srv.Customer with {
  customerID @title: 'ID';
  name @title: 'Name';
  redeemValue @title: 'Redeem Value'
};

annotate app01Srv.Customer with {
  redeemValue @Measures.ISOCurrency: Currency_code
};

annotate app01Srv.Customer with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: customerID },
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: redeemValue }
];

annotate app01Srv.Customer with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: customerID },
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: redeemValue }
  ]
};

annotate app01Srv.Customer with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate app01Srv.Customer with @UI.SelectionFields: [
  customerID
];

annotate app01Srv.Purchase with @UI.HeaderInfo: { TypeName: 'Purchase', TypeNamePlural: 'Purchases', Title: { Value: purchaseID } };
annotate app01Srv.Purchase with {
  ID @UI.Hidden @Common.Text: { $value: purchaseID, ![@UI.TextArrangement]: #TextOnly }
};
annotate app01Srv.Purchase with @UI.Identification: [{ Value: purchaseID }];
annotate app01Srv.Purchase with {
  customer @Common.ValueList: {
    CollectionPath: 'Customer',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: customer_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'customerID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'name'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'redeemValue'
      },
    ],
  }
};
annotate app01Srv.Purchase with {
  purchaseID @title: 'ID';
  purchaseValue @title: 'Purchase Value'
};

annotate app01Srv.Purchase with {
  purchaseValue @Measures.ISOCurrency: Currency_code
};

annotate app01Srv.Purchase with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: purchaseID },
 { $Type: 'UI.DataField', Value: purchaseValue },
    { $Type: 'UI.DataField', Label: 'Customer', Value: customer_ID }
];

annotate app01Srv.Purchase with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: purchaseID },
 { $Type: 'UI.DataField', Value: purchaseValue },
    { $Type: 'UI.DataField', Label: 'Customer', Value: customer_ID }
  ]
};

annotate app01Srv.Purchase with {
  customer @Common.Text: { $value: customer.customerID, ![@UI.TextArrangement]: #TextOnly }
};

annotate app01Srv.Purchase with {
  customer @Common.Label: 'Customer'
};

annotate app01Srv.Purchase with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate app01Srv.Purchase with @UI.SelectionFields: [
  customer_ID
];

