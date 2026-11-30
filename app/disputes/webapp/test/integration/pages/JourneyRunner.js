sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"disputes/test/integration/pages/CustomerInvoicesList.gen",
	"disputes/test/integration/pages/CustomerInvoicesObjectPage.gen"
], function (JourneyRunner, CustomerInvoicesListGenerated, CustomerInvoicesObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('disputes') + '/test/flp.html#app-preview',
        pages: {
			onTheCustomerInvoicesListGenerated: CustomerInvoicesListGenerated,
			onTheCustomerInvoicesObjectPageGenerated: CustomerInvoicesObjectPageGenerated
        },
        async: true
    });

    return runner;
});

