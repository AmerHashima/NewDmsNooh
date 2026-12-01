<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="TreatmentsCategories.aspx.cs" Inherits="NEWDMS.Admin.TreatmentsCategories" %>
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
                                <asp:Label ID="Label8" runat="server" Text="Treatments Categories"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            <asp:TextBox ID="txtNO" ClientIDMode="Static" runat="server" ReadOnly="true" class="span3 OnlyNumber" placeholder="Lab Code"></asp:TextBox>
                                            <asp:TextBox ID="txtEnNAme" runat="server" required="required" class="span3" placeholder="English Name"></asp:TextBox>
                                            <asp:TextBox ID="txtArNAme" runat="server" required="required" class="span3" placeholder="Arabic Name"></asp:TextBox>
                                        </div>


                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveNationalities" ClientIDMode="Static" runat="server" Text=" Save " class="btn medium btn-primary"
                                                OnClick="SaveNationalities_Click" />
                                            <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/Treatments.aspx">
                                                       <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                            </asp:HyperLink>
                                            <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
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
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                            </header>
                            <!-- wrap div -->
                            <div class="inner-spacer">
                                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                                    <!-- content goes here -->
                                    <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                                        CssClass="table table-bordered table-striped responsive dtable">
                                        <Columns>

                                            <asp:BoundField DataField="ID" HeaderText="Lab Code" />
                                            <asp:BoundField DataField="name_ar" HeaderText="Arabic Name" />
                                            <asp:BoundField DataField="name_en" HeaderText="English Name" />
                                            
                                         
                                            <asp:TemplateField HeaderText=" Edit ">
                                                <ItemTemplate>
                                                    <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                        OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText=" Delete">
                                                <ItemTemplate>
                                                    <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                        OnClick="LinkButtonDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                        CssClass="cus-cross"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>
            </section>
        </div>
    </div>

</asp:Content>
