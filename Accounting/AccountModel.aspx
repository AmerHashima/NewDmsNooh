<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AccountModel.aspx.cs" Inherits="NEWDMS.Accounting.AccountModel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:HiddenField ID="ScreenID" runat="server" Value="9" />
    <div id="">



        <script>
            //Reports
            function NewInsuranceDesreved() {
                var w = 600;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("reports/NewInsuranceDesreved.aspx", "AT", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=650, top=' + tops + ', left=' + left);
            }

            function PatientOrtho() {
                var w = 500;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("../Manager/reports/PatientOrtho.aspx", "AC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);
            }



            function CostsDoctors() {
                var w = 500;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("reports/CostsDoctorsF.aspx", "AC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);
            }

            function MoneyReports() {
                var w = 400;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("reports/moneyReport/moneyreportsPage.aspx", "CC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

            }

            function PatientReports() {
                var w = 400;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("reports/PatientReports/PatientReportsPage.aspx", "CC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

            }

            function generalReport() {
                var w = 400;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("reports/GeneralReports/generalReportPage.aspx", "GCC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

            }

            function BillControl() {
                var w = 1000;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("../Accounting/Bill_control.aspx", "AV", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

            }


            function FinishLab() {
                var w = 1000;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("../Accounting/FinishLab.aspx", "FL", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=300, top=' + tops + ', left=' + left);

            }


            function Service_Rendered() {
                var w = 1700;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("../Accounting/A_Service_Rendered.aspx", "TF", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=900, top=' + tops + ', left=' + left);
            }

            function NewSales() {
                var w = 500;
                var h = 500;
                var left = Number((screen.width / 2) - (w / 2));
                var tops = Number((screen.height / 2) - (h / 2));
                window.open("../Manager/reports/NewSales.aspx", "EA", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);

            }

        </script>



        <div class="fluid-container">
            <br />
            <br />
            <br />

            <!-- widget grid -->
            <section id="widget-grid" class="">

                <div class="row-fluid">

                    <article class="span4 sortable-grid ui-sortable" style="margin-left: 50px; width: 22%;">

                        <!-- new widget -->

                        <!-- end widget -->

                        <div class="jarviswidget jarviswidget-sortable">
                            <div>
                                <div class="inner-spacer chat-widget widget-content-padding" style="height: 455px;">
                                    <ul class="nav nav-tabs chat-tabs"></ul>
                                    <div class="tab-content chat-content">
                                        <div class="tab-pane fade in active">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv">
                                                <div class="chat-messages">

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink38" runat="server" NavigateUrl="#">
                                                            <strong style="color: red;font-size: 15px;"><img src="../img/Doctor_Revenue.jpg" style="float:none" /> Doctor Revenue Contribution Charge</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red; font-size: 17px;" onclick="BillControl();return false;">
                                                                <img src="../img/control-settings.png" style="float: none" />
                                                                Bill Control</strong>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red; font-size: 17px;" onclick="Service_Rendered();return false;">
                                                                <img src="../img/service_rendered.jpg" style="float: none" />
                                                                Service Rendered</strong>
                                                        </span>
                                                    </p>


                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                                <!-- end content -->

                            </div>
                            <!-- end widget div -->
                        </div>
                    </article>

                    <article class="span4 sortable-grid ui-sortable" style="margin-left: 50px; width: 22%;">

                        <!-- new widget -->

                        <!-- end widget -->

                        <div class="jarviswidget jarviswidget-sortable">
                            <div>
                                <div class="inner-spacer chat-widget widget-content-padding" style="height: 455px;">
                                    <ul class="nav nav-tabs chat-tabs"></ul>
                                    <div class="tab-content chat-content">
                                        <div class="tab-pane fade in active">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv">
                                                <div class="chat-messages">

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Appointment/Registration.aspx">
                                                             <strong style="color: red;font-size: 17px;"><img src="../img/calendar.png" style="float:none" /> Appointment</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red; font-size: 17px;">
                                                                <img src="../img/images.png" style="float: none" />
                                                                Billing System</strong>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red; font-size: 17px;" onclick="FinishLab();return false;">
                                                                <img src="../img/lab.png" style="float: none" />
                                                                Finish Lab</strong>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red; font-size: 15px;">
                                                                <img src="../img/start-icons/upgrade.png" style="float: none" />
                                                                Funder Request</strong>
                                                        </span>
                                                    </p>

                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                                <!-- end content -->

                            </div>
                            <!-- end widget div -->
                        </div>
                    </article>

                    <article class="span3 sortable-grid ui-sortable" style="margin-left: 50px; width: 22%;">



                        <!-- end widget------------------------------------------------------------------------------------ -->

                        <div class="jarviswidget jarviswidget-sortable">
                            <div>
                                <div class="inner-spacer chat-widget widget-content-padding" style="height: 455px;">
                                    <ul class="nav nav-tabs chat-tabs"></ul>
                                    <div class="tab-content chat-content">
                                        <div class="tab-pane fade in active">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv">
                                                <div class="chat-messages">


                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: black" onclick="MoneyReports();return false;">
                                                                <img src="../img/reportsForAll.png" style="float: none; border: none;" />
                                                                Money Reports</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: black" onclick="PatientReports();return false;">
                                                                <img src="../img/reportsForAll.png" style="float: none; border: none;" />
                                                                Patient Reports</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: black" onclick="();return false;">
                                                                <img src="../img/reportsForAll.png" style="float: none; border: none;" />
                                                                Treatment Reports</strong>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: black" onclick="generalReport();return false;">
                                                                <img src="../img/reportsForAll.png" style="float: none; border: none;" />
                                                                General Reports</strong>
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

                    <article class="span3 sortable-grid ui-sortable" style="margin-left: 50px; width: 22%;">



                        <!-- end widget------------------------------------------------------------------------------------ -->

                        <div class="jarviswidget jarviswidget-sortable">
                            <div>
                                <div class="inner-spacer chat-widget widget-content-padding" style="height: 455px;">
                                    <ul class="nav nav-tabs chat-tabs"></ul>
                                    <div class="tab-content chat-content">
                                        <div class="tab-pane fade in active">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv">
                                                <div class="chat-messages">

                                                    <!-- For All New Reports ---------------------------------------------->
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="NewInsuranceDesreved();return false;">
                                                                <img src="../img/PDF1.png" style="float: none; border: none;" />
                                                                New - Insurance Desreved Reports</strong>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="PatientOrtho();return false;">
                                                                <img src="../img/PDF1.png" style="float: none; border: none;" />
                                                                New - Patient Ortho Reports</strong>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="CostsDoctors();return false;">
                                                                <img src="../img/PDF1.png" style="float: none; border: none;" />
                                                                New - Costs For Doctors</strong>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="NewSales();return false;">
                                                                <img src="../img/PDF1.png" style="float: none; border: none;" />
                                                                New - Sales Reports</strong>

                                                        </span>
                                                    </p>


                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                            </div>
                        </div>


                        <span style="float: right;">
                            <asp:HyperLink ToolTip="23" ID="HyperLink3" runat="server" NavigateUrl="~/default.aspx">
                                                       <input class="btn  btn-small" value="Back" style="font-weight: bold;color:black;width: 100px;margin-left: 50px;" />  
                            </asp:HyperLink>
                        </span>

                    </article>


                </div>

            </section>

        </div>
    </div>
</asp:Content>
