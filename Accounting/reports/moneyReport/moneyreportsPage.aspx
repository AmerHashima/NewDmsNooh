<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="moneyreportsPage.aspx.cs" Inherits="NEWDMS.Accounting.reports.moneyReport.moneyreportsPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>

        function salseCrcReport() {
            var w = 600;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("salse_crc.aspx", "ATS", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=450, top=' + tops + ', left=' + left);

        }

        function SalesReport() {
            var w = 600;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("SalesReport.aspx", "ATA", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=650, top=' + tops + ', left=' + left);

        }


        function CollecdeMoneyReport() {
            var w = 600;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("CollecdeMoney.aspx", "ATD", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=650, top=' + tops + ', left=' + left);

        }
    </script>

    

    <body style="background: #ebebeb;">

        <div class="fluid-container">
            

            <!-- widget grid -->
            <section id="widget-grid" class="">

                <div class="row-fluid">
                    <article class="span3 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable">
                            <div>
                                <div class="inner-spacer chat-widget widget-content-padding">
                                    <ul class="nav nav-tabs chat-tabs"></ul>
                                    <div class="tab-content chat-content">
                                        <div class="tab-pane fade in active">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv">
                                                <div class="chat-messages">


                                                    <p class="message-box" style="margin: 0 0 1px;">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="CollecdeMoneyReport();return false;">
                                                                <img src="../../../img/PDF1.png" style="float: none; border: none;" />
                                                                Collected Money Reports</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box" style="margin: 0 0 1px;">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="SalesReport();return false;">
                                                                <img src="../../../img/PDF1.png" style="float: none; border: none;" />Sales Reports</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box" style="margin: 0 0 1px;">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="salseCrcReport();return false;">
                                                                <img src="../../../img/PDF1.png" style="float: none; border: none;" />Credit Card Sales Report</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box" style="margin: 0 0 1px;">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="PatientOrtho();return false;">
                                                                <img src="../../../img/PDF1.png" style="float: none; border: none;" />Patient Advance Account Report</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box" style="margin: 0 0 1px;">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="PatientOrtho();return false;">
                                                                <img src="../../../img/PDF1.png" style="float: none; border: none;" />KNET C.CARD Summary Report</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box" style="margin: 0 0 1px;">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="PatientOrtho();return false;">
                                                                <img src="../../../img/PDF1.png" style="float: none; border: none;" />Remind Advance Acccount Report</strong>
                                                        </span>
                                                    </p>


                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                            </div>
                        </div>

                    </article>


                </div>

            </section>

        </div>
    </body>
</asp:Content>
