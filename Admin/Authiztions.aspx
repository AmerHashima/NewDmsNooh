<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Authiztions.aspx.cs" Inherits="NEWDMS.Admin.Authiztions" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 
      <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading" style="color: red;">
                                <asp:Label ID="Label14" runat="server" Text="Cashier Discount"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="USER ID" />
                                                <asp:BoundField ItemStyle-CssClass="name" DataField="devices_name" HeaderText="NAME" />
                                                <asp:BoundField ItemStyle-CssClass="bid" DataField="STATUS" HeaderText="STATUS" />

                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="CashierDiscountDelete" runat="server"
                                                                OnClick="CashierDiscountDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                        <table style="width: 50%;">
                                            <tr>
                                                <td style="text-align: center">
                                                    <div class="controls">
                                                        <asp:Label ID="Label7" CssClass="control-label" runat="server" Text="Chosses User"></asp:Label>
                                                        <asp:DropDownList ID="DropCashierDiscount" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                     <asp:Button ToolTip="4" OnClientClick="return Validate();" ID="SaveCashierDiscount" runat="server" ClientIDMode="Static" Text="Save"
                                                    CssClass="btn medium btn-primary"
                                                    OnClick="SaveCashierDiscount_Click" />
                                                </td>

                                            </tr>
                                        </table>
                                        
                                    </fieldset>

                                </div>
                            </div>
                        </div>
                    </article>

                </div>


                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading" style="color: red;">
                                <asp:Label ID="Label15" runat="server" Text="Cashier Free Open File"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="USER ID" />
                                                <asp:BoundField ItemStyle-CssClass="name" DataField="devices_name" HeaderText="NAME" />
                                                <asp:BoundField ItemStyle-CssClass="bid" DataField="STATUS" HeaderText="STATUS" />
                                              
                                               
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="CashierFreeOpenDelete" runat="server"
                                                                OnClick="CashierFreeOpenDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>

                                      <table style="width: 50%;">
                                            <tr>
                                                <td style="text-align: center">
                                                    <div class="controls">
                                                        <asp:Label ID="Label1" CssClass="control-label" runat="server" Text="Chosses User"></asp:Label>
                                                        <asp:DropDownList ID="DropCashierFreeOpen" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                     <asp:Button ToolTip="4" OnClientClick="return Validate();" ID="SaveCashierFreeOpen" runat="server" ClientIDMode="Static" Text="Save"
                                                    CssClass="btn medium btn-primary"
                                                    OnClick="SaveCashierFreeOpen_Click" />
                                                </td>

                                            </tr>
                                        </table>

                                    </fieldset>

                                </div>
                            </div>
                        </div>
                    </article>

                </div>


                 <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading" style="color: red;">
                                <asp:Label ID="Label16" runat="server" Text="Remov Draft Sanad"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="USER ID" />
                                                <asp:BoundField DataField="devices_name" HeaderText="Name" />
                                                <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                                            

                                              
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="RemovDraftSanadDelete" runat="server"
                                                                OnClick="RemovDraftSanadDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>


                                      <table style="width: 50%;">
                                            <tr>
                                                <td style="text-align: center">
                                                    <div class="controls">
                                                        <asp:Label ID="Label2" CssClass="control-label" runat="server" Text="Chosses User"></asp:Label>
                                                        <asp:DropDownList ID="DropRemovDraftSanad" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                     <asp:Button ToolTip="4" OnClientClick="return Validate();" ID="SaveRemovDraftSanad" runat="server" ClientIDMode="Static" Text="Save"
                                                    CssClass="btn medium btn-primary"
                                                    OnClick="SaveRemovDraftSanad_Click" />
                                                </td>

                                            </tr>
                                        </table>
                                    </fieldset>
                                </div>

                            </div>
                        </div>
                    </article>
                </div>
<%----------------------------------------------------------------------%>

                 <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading" style="color: red;">
                                <asp:Label ID="Label3" runat="server" Text="Cashier Free Bills"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="USER ID" />
                                                <asp:BoundField DataField="devices_name" HeaderText="Name" />
                                                <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                                            

                                              
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="CashierFreeBillsDelete" runat="server"
                                                                OnClick="CashierFreeBillsDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>


                                      <table style="width: 50%;">
                                            <tr>
                                                <td style="text-align: center">
                                                    <div class="controls">
                                                        <asp:Label ID="Label4" CssClass="control-label" runat="server" Text="Chosses User"></asp:Label>
                                                        <asp:DropDownList ID="DropCashierFreeBills" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                     <asp:Button ToolTip="4" OnClientClick="return Validate();" ID="SaveCashierFreeBills" runat="server" ClientIDMode="Static" Text="Save"
                                                    CssClass="btn medium btn-primary"
                                                    OnClick="SaveCashierFreeBills_Click" />
                                                </td>

                                            </tr>
                                        </table>
                                    </fieldset>
                                </div>

                            </div>
                        </div>
                    </article>
                </div>

                 <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading" style="color: red;">
                                <asp:Label ID="Label5" runat="server" Text="Transfer Patient"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="GridView4" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="USER ID" />
                                                <asp:BoundField DataField="devices_name" HeaderText="Name" />
                                                <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                                            

                                              
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="TransferPatientDelete" runat="server"
                                                                OnClick="TransferPatientDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>


                                      <table style="width: 50%;">
                                            <tr>
                                                <td style="text-align: center">
                                                    <div class="controls">
                                                        <asp:Label ID="Label6" CssClass="control-label" runat="server" Text="Chosses User"></asp:Label>
                                                        <asp:DropDownList ID="DropTransferPatient" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                     <asp:Button ToolTip="4" OnClientClick="return Validate();" ID="SaveTransferPatient" runat="server" ClientIDMode="Static" Text="Save"
                                                    CssClass="btn medium btn-primary"
                                                    OnClick="SaveTransferPatient_Click" />
                                                </td>

                                            </tr>
                                        </table>
                                    </fieldset>
                                </div>

                            </div>
                        </div>
                    </article>
                </div>

                 <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading" style="color: red;">
                                <asp:Label ID="Label8" runat="server" Text="Remove Check Later Mark"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="GridView5" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="USER ID" />
                                                <asp:BoundField DataField="devices_name" HeaderText="Name" />
                                                <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                                            

                                              
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="RemoveCheckDelete" runat="server"
                                                                OnClick="RemoveCheckDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>


                                      <table style="width: 50%;">
                                            <tr>
                                                <td style="text-align: center">
                                                    <div class="controls">
                                                        <asp:Label ID="Label9" CssClass="control-label" runat="server" Text="Chosses User"></asp:Label>
                                                        <asp:DropDownList ID="DropRemoveCheck" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                     <asp:Button ToolTip="4" OnClientClick="return Validate();" ID="SaveRemoveCheck" runat="server" ClientIDMode="Static" Text="Save"
                                                    CssClass="btn medium btn-primary"
                                                    OnClick="SaveRemoveCheck_Click" />
                                                </td>

                                            </tr>
                                        </table>
                                    </fieldset>
                                </div>

                            </div>
                        </div>
                    </article>
                </div>

                <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/AdminModel.aspx">
                                                       <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                            </asp:HyperLink>

            </section>
            
        </div>
    </div>

   

</asp:Content>
