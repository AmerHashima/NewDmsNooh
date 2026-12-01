<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminModel.aspx.cs" Inherits="NEWDMS.Admin.AdminModel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:HiddenField ID="ScreenID" runat="server" Value="10" />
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
                                                            <asp:HyperLink ToolTip="Branches" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/BranchScr.aspx">
                                                            <strong><img src="../img/branchs.jpg" style="float:none" /> Branches</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Treatments" ID="HyperLink381" runat="server" NavigateUrl="~/Admin/Treatments.aspx">
                                                            <strong><img src="../img/treatment.jpg" style="float:none" /> Treatments</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Lab Operations" ID="HyperLink2" runat="server" NavigateUrl="~/Admin/LabOperation.aspx">
                                                            <strong><img src="../img/lab.png" style="float:none" /> Lab Operations</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Devices" ID="HyperLink4" runat="server" NavigateUrl="~/Admin/DeviceScr.aspx">
                                                            <strong><img src="../img/chair.png" style="float:none" /> Devices</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Lab Technician" ID="HyperLink44" runat="server" NavigateUrl="~/Admin/LabTechnician.aspx">
                                                            <strong><img src="../img/dental-technician.jpg" style="float:none" /> Lab Technician</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Users" ID="HyperLink82" runat="server" NavigateUrl="~/Admin/Security/UsersPage.aspx">
                                                            <strong><img src="../img/man-300x300.png" style="float:none" /> Users</strong>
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
                                                            <asp:HyperLink ToolTip="Insurance Procedures" ID="HyperLink3" runat="server" NavigateUrl="~/Admin/InsuranceProcedures.aspx">
                                                            <strong><img src="../img/insurance.png" style="float:none" /> Insurance Procedures</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Insurance companies" ID="HyperLink5" runat="server" NavigateUrl="~/Admin/InsuranceCompany.aspx">
                                                            <strong><img src="../img/insuranceComp.png" style="float:none" /> Insurance companies</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Authiztions" ID="HyperLink6" runat="server" NavigateUrl="~/Admin/Authiztions.aspx">
                                                            <strong><img src="../img/Authiztions.png" style="float:none" /> Authiztions</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Settings" ID="HyperLink7" runat="server" NavigateUrl="~/Admin/BranchScr.aspx">
                                                            <strong><img src="../img/setting-icon.png" style="float:none" /> Settings</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>




                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ToolTip="Users Groups" ID="HyperLink81" runat="server" NavigateUrl="~/Admin/Security/GroupsPage.aspx">
                                                            <strong><img src="../img/user-group.jpg" style="float:none" /> Users Groups</strong>
                                                            </asp:HyperLink>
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
