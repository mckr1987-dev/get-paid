@path: 'job'
@requires: 'ReminderJob'
service JobService {

  // The iFlow reports each reminder it sent (or failed to send)
  action logReminder(
    invoiceNo   : String(10),
    companyCode : String(4),
    customer    : String(10),
    sentTo      : String(120),
    language    : String(2),
    subject     : String(200),
    status      : String(10),
    message     : String(500)
  ) returns String;

  // The iFlow asks which invoices were already reminded today, to skip them
  function remindedToday() returns array of String;
}