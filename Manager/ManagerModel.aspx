<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ManagerModel.aspx.cs" Inherits="NEWDMS.Manager.ManagerModel" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <asp:HiddenField ID="ScreenID" runat="server" Value="8" />
    <div id="">

       <script>
           //Reports
           function Patientbirthday() {
               var w = 500;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("reports/Patientbirthday.aspx", "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);

           }

           function NewCollectedMoney() {
               var w = 500;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("reports/NewCollectedMoney.aspx", "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);

           }

           function NewSales() {
               var w = 500;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("reports/NewSales.aspx", "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);

           }
           function PatientOrtho() {
               var w = 500;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("reports/PatientOrtho.aspx", "A", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=400, top=' + tops + ', left=' + left);

           }


           function BillControl() {
               var w = 1000;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("../Manager/M_Bill_control.aspx", "AV", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

           }

           function fixAdvance() {
               var w = 1000;
               var h = 300;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("../Accounting/fixAdvance.aspx", "AV", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=300, top=' + tops + ', left=' + left);

           }



           function MoneyReports() {
               var w = 400;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("../Accounting/reports/moneyReport/moneyreportsPage.aspx", "CC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

           }


           function PatientReports() {
               var w = 400;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("../Accounting/reports/PatientReports/PatientReportsPage.aspx", "CC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

           }

           function generalReport() {
               var w = 400;
               var h = 500;
               var left = Number((screen.width / 2) - (w / 2));
               var tops = Number((screen.height / 2) - (h / 2));
               window.open("../Accounting/reports/GeneralReports/generalReportPage.aspx", "GCC", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=600, top=' + tops + ', left=' + left);

           }

       </script>

      
        <div class="fluid-container">



            <br />
            <br />
            <br />

            <!-- widget grid -->
            <section id="widget-grid" class="">

                <div class="row-fluid">

                    <article class="span5 sortable-grid ui-sortable" style="margin-left: 50px; width: 32%;">

                        <!-- new widget -->

                        <!-- end widget -->

                        <div class="jarviswidget jarviswidget-sortable">
                            <div role="content">
                                <div class="inner-spacer chat-widget widget-content-padding">
                                    <ul id="myChat" class="nav nav-tabs chat-tabs"></ul>
                                    <div id="myChatTab" class="tab-content chat-content">
                                        <div class="tab-pane fade in active">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv">
                                                <div class="chat-messages">
                                                     <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red;font-size: 17px;" onclick="fixAdvance();return false;"><img src="../img/fixAdvance.jpg" style="float:none" /> Fixed Advance Account</strong>
                                                         </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong onclick="BillControl();return false;"><img src="../img/control-settings.png" style="float:none" /> Bill Control</strong>
                                                         </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink  ID="HyperLink38" runat="server" NavigateUrl="~/Manager/DoctorSchedule.aspx">
                                                            <strong><img src="../img/appointment-icon-0.jpg" style="float:none" /> Doctors schedule</strong>
                                                            </asp:HyperLink>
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


                    <article class="span5 sortable-grid ui-sortable" style="margin-left: 50px; width: 22%;">



                        <!-- end widget------------------------------------------------------------------------------------ -->

                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-2">
                            <div role="content">
                                <div class="inner-spacer chat-widget widget-content-padding">
                                    <ul id="myChat" class="nav nav-tabs chat-tabs"></ul>
                                    <div id="myChatTab" class="tab-content chat-content">
                                        <div class="tab-pane fade in active" id="user1">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv">
                                                <div class="chat-messages">

                                                     <p class="message-box">
                                                        <span class="message">
                                                        <strong style="color:red" onclick="NewCollectedMoney();return false;"><img src="../img/PDF1.png" style="float:none;border: none;" /> Collected Money - New Reports</strong>
                                                           
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                        <strong style="color:red" onclick="NewSales();return false;"><img src="../img/PDF1.png" style="float:none;border: none;" /> Sales - New Reports</strong>
                                                           
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                        <strong style="color:red" onclick="Patientbirthday();return false;"><img src="../img/PDF1.png" style="float:none;border: none;"  /> Patient Birthday Reports</strong>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                        <strong style="color:red" onclick="PatientOrtho();return false;"><img src="../img/PDF1.png" style="float:none;border: none;"  /> Patient Ortho Reports</strong>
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
                            <asp:HyperLink ToolTip="23" ID="HyperLink1" runat="server" NavigateUrl="~/default.aspx">
                              <input class="btn  btn-small" value="Back" style="font-weight: bold;color:black;width: 100px;margin-left: 50px;" />  
                            </asp:HyperLink>
                        </span>
                    </article>


                </div>

            </section>

        </div>
    </div>

</asp:Content>
