<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PatientReportsPage.aspx.cs" Inherits="NEWDMS.Accounting.reports.PatientReports.PatientReportsPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <script>

         function FreeOpenFile() {
            var w = 600;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
             window.open("FreeOpenFileFilter.aspx", "ATSS", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=450, top=' + tops + ', left=' + left);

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
                                                            <strong style="color: red" onclick="FreeOpenFile();return false;">
                                                                <img src="../../../img/PDF1.png" style="float: none; border: none;" />
                                                                Free Open File Reports</strong>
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
