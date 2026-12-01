<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="LabModel.aspx.cs" Inherits="NEWDMS.Lab.LabModel" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>

        //Reports
        function PrintReadyTry() {
            var w = 600;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("PrintReadyTryFilter.aspx", "AT", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=250, top=' + tops + ', left=' + left);
        }

    </Script>


     <asp:HiddenField ID="ScreenID" runat="server" Value="4" />
    <div id="">




        <div class="fluid-container">



            <br />
            <br />
            <br />

            <!-- widget grid -->
            <section id="widget-grid" class="">

                <div class="row-fluid">

                    <article class="span5 sortable-grid ui-sortable" style="margin-left: 100px;">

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
                                                            <asp:HyperLink ToolTip="Lab Technician" ID="HyperLink44" runat="server" NavigateUrl="~/Admin/LabTechnician.aspx">
                                                            <strong><img src="../img/dental-technician.jpg" style="float:none" /> Lab Technician</strong>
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

                    <article class="span5 sortable-grid ui-sortable">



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
                                                            <asp:HyperLink ToolTip="Lab Requests Doctots" ID="HyperLink3" runat="server" NavigateUrl="~/Lab/LabRequestsDoctots.aspx">
                                                            <strong><img src="../img/animated-dentist.gif" style="float:none" /> Lab Requests Doctots</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                  
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <strong style="color: red" onclick="PrintReadyTry();return false;">
                                                                <img src="../img/PDF1.png" style="float: none; border: none;" />
                                                                New - Print Ready & Try Lab Request Sheet</strong>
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
