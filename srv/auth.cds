using SmartCollectService from './smartcollect-service';
using DisputeService from './dispute-service';

// ---------- SmartCollect ----------
annotate SmartCollectService with @(requires: 'authenticated-user');

annotate SmartCollectService.OpenInvoices with @(restrict: [
  { grant: 'READ',                              to: ['Viewer', 'CollectionsAgent'] },
  { grant: ['previewReminder', 'sendReminder'], to: 'CollectionsAgent' }
]);

annotate SmartCollectService.CustomerContacts with @(restrict: [
  { grant: 'READ', to: ['Viewer', 'CollectionsAgent'] }
]);

annotate SmartCollectService.EmailTemplates with @(restrict: [
  { grant: 'READ', to: 'CollectionsAgent' }
]);

annotate SmartCollectService.ReminderLog with @(restrict: [
  { grant: 'READ', to: ['Viewer', 'CollectionsAgent'] }
]);

// ---------- Dispute Management ----------
annotate DisputeService with @(requires: 'authenticated-user');

annotate DisputeService.CustomerInvoices with @(restrict: [
  { grant: 'READ',            to: ['CollectionsAgent', 'PromiseToPayEditor'] },
  { grant: 'raiseDispute',    to: 'CollectionsAgent' },
  { grant: 'setPromiseToPay', to: 'PromiseToPayEditor' }
]);