/**
 * The custom logic to increase the customer's redeem value by one-tenth of the purchase value before creating a new purchase.
 * @Before(event = { "CREATE" }, entity = "app01Srv.Purchase")
 * @param {cds.Request} request - User information, tenant-specific CDS model, headers and query parameters
*/
module.exports = async function(request) {
  const { Purchase, Customer } = cds.entities;
  const purchaseData = request.data;

  if (!purchaseData || !purchaseData.purchaseValue || !purchaseData.customer_ID) {
    return;
  }

  const customerID = purchaseData.customer_ID;
  const purchaseValue = purchaseData.purchaseValue;

  // Calculate the redeem value increment
  const redeemValueIncrement = purchaseValue / 10;

  // Fetch the current customer's redeem value
  const customer = await SELECT.one.from(Customer).where({ ID: customerID });

  if (customer) {
    // Update the customer's redeem value
    customer.redeemValue += redeemValueIncrement;
    await UPDATE(Customer).set({ redeemValue: customer.redeemValue }).where({ ID: customerID });
  }
}
