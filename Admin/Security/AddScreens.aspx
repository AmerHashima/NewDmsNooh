<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddScreens.aspx.cs" Inherits="NEWDMS.Admin.Security.AddScreens" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      <!-- main content -->
    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                <asp:Label ID="Label4" runat="server" Text="ADD Screens"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">

                                    <fieldset>

                                        <div class="control-group">
                                            <asp:Label ID="Label2" class="control-label" runat="server" Text="ID Screen"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="ID"  ClientIDMode="Static" runat="server" class="span6"></asp:TextBox>

                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" class="control-label" runat="server" Text="Name Screen"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="ScreenName" ClientIDMode="Static" runat="server" class="span6"></asp:TextBox>

                                            </div>
                                        </div>

                                        

                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ID="SaveScreens" ToolTip="4" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" OnClick="SaveScreens_Click" ValidationGroup="Save" />
                                            <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/Security/UsersPage.aspx">
                                            <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                            </asp:HyperLink>

                                            <asp:HiddenField ID="HDDID" runat="server" />
                                        </asp:Panel>
                                    </fieldset>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>
                <!--Select all-->
                <div class="row-fluid">
                    <article class="span12 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3" role="widget">
                            <header role="heading">
                                All Users
                            </header>
                            <!-- wrap div -->

                            <div class="inner-spacer">
                                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                                    <!-- content goes here -->
                                    <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                                        CssClass="table table-bordered table-striped responsive dtable">
                                        <Columns>
                                            <asp:BoundField DataField="ID" HeaderText="user ID" />
                                            <asp:BoundField DataField="ScreenName" HeaderText="Screen name" />
                                           
                                            <asp:TemplateField HeaderText="Edit">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                            OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                        </asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Delete">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                            OnClick="LinkButtonDelete_Click" OnClientClick="confirm %>"
                                                            CssClass="cus-cross">
                                                        </asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                            <!-- end wrap div -->
                        </div>
                    </article>
                </div>
            </section>
        </div>
    </div>
</asp:Content>

