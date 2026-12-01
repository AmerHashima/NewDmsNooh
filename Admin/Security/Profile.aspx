<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="NEWDMS.Admin.Security.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <div id="page-content">
        <!-- page header -->
        

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                Profile
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">

                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" class="control-label" runat="server" Text="User Name"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtusername" ClientIDMode="Static" runat="server" ReadOnly="true" class="span6"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" class="control-label" runat="server" Text="Password"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtpassword" ClientIDMode="Static" TextMode="Password" runat="server" class="span6" ></asp:TextBox>
                                            </div>
                                        </div>
                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ID="SaveNationalities" ToolTip="4" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" OnClick="SaveNationalities_Click" ValidationGroup="Save" />
                                            
                                            <asp:HyperLink ID="HyperLink38" runat="server" NavigateUrl="../../default.aspx">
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
                </section>
        </div>
    </div>
</asp:Content>

