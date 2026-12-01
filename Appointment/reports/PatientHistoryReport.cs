using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using System.Web.UI.WebControls;


using System.Drawing.Printing;


namespace NEWDMS.Appointment.reports
{
    public partial class PatientHistoryReport : DevExpress.XtraReports.UI.XtraReport
    {
        public PatientHistoryReport()
        {
            InitializeComponent();
        }

        private void xrTableCell1_Draw(object sender, DrawEventArgs e)
        {
           
        }

        private void xrTableCell1_BeforePrint(object sender, CancelEventArgs e)
        {
            FormattingRule rule = new FormattingRule();
            this.FormattingRuleSheet.Add(rule);

            // Specify the rule's properties.
            rule.DataSource = this.DataSource;
            rule.DataMember = this.DataMember;
            rule.Condition = "[STATUSID] = Active";
            rule.Formatting.BackColor = Color.Red;
            rule.Formatting.ForeColor = Color.IndianRed;
            rule.Formatting.Font = new Font("Arial", 10, FontStyle.Bold);

            // Apply this rule to the detail band.
            this.Detail.FormattingRules.Add(rule);
        }
    }
}
