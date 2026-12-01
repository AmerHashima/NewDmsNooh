<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Treatments.aspx.cs" Inherits="NEWDMS.Admin.Treatments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <script type="text/javascript">
        $(document).ready(function () {

            $("input[id=IS_ACTIVE]").prop("disabled", !this.checked);
           


        });
    </script>


    <!-- main content -->
    <div id="page-content">
        <!-- page header -->

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3" role="widget">
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Treatments"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            <asp:TextBox ID="txtNO" ClientIDMode="Static" runat="server" ReadOnly="true" class="span3 OnlyNumber" placeholder="Treatment No"></asp:TextBox>
                                            <asp:TextBox ID="txtCode" required="required" runat="server" ClientIDMode="Static" class="span3" placeholder="Code"></asp:TextBox>
                                            <asp:DropDownList ID="DropCategoryID" ClientIDMode="Static" CssClass="span3" runat="server" placeholder="Category">
                                            </asp:DropDownList>
                                        </div>

                                        <div class="control-group">
                                            <asp:TextBox ID="txtEnNAme" required="required" runat="server" class="span3" placeholder="English Name"></asp:TextBox>
                                            <asp:TextBox ID="txtArNAme" required="required" runat="server" class="span3" placeholder="Arabic Name"></asp:TextBox>
                                            <asp:TextBox ID="txtPrice" required="required" runat="server" class="span3" placeholder="Price"></asp:TextBox>
                                        </div>

                                        <div class="control-group">
                                            <asp:TextBox ID="txtInsPrice" required="required" runat="server" class="span3" placeholder="Insurance Price"></asp:TextBox>
                                            <asp:TextBox ID="txtCost"  required="required" runat="server" class="span3" placeholder="Cost"></asp:TextBox>
                                            <asp:DropDownList ID="DropLapOperation" ClientIDMode="Static" CssClass="span3" runat="server">
                                            </asp:DropDownList>
                                        </div>


                                        <div class="control-group">

                                            <asp:Label ID="Label7" CssClass="control-label" runat="server" Text="Active"></asp:Label>
                                            <asp:CheckBox ID="txtActive" runat="server" />
                                        </div>






                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">

                                            <asp:HyperLink ToolTip="23" ID="HyperLink1" runat="server" NavigateUrl="~/Admin/TreatmentsCategories.aspx">
                                                       <input class="btn btn-success medium" value="Add Cat." style="width: 50px;" />  
                                            </asp:HyperLink>

                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveTreatment" ClientIDMode="Static" runat="server" Text=" Save " class="btn medium btn-primary"
                                                OnClick="SaveTreatment_Click" />
                                            <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/AdminModel.aspx">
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

                                            <asp:BoundField DataField="ID" HeaderText=" Treatment No" />
                                            <asp:BoundField DataField="CodeNo" HeaderText=" Code" />
                                            <asp:BoundField DataField="Cat" HeaderText="Categroy" />
                                            <asp:BoundField DataField="EnName" HeaderText="English Name" />
                                            <asp:BoundField DataField="ArName" HeaderText="Arabic Name" />
                                            <asp:BoundField DataField="Price" HeaderText="Price" />
                                            <asp:BoundField DataField="InsuPrice" HeaderText="Insurance Price" />
                                            <asp:BoundField DataField="cost" HeaderText="cost" />


                                            <asp:TemplateField HeaderText="Lab Operation">
                                                <ItemTemplate>
                                                    <%# Eval("LabOpere") + " " + Eval("LabOperePrice") %> 
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Active">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="IS_ACTIVE" ClientIDMode="Static" Checked='<%# Bind("IS_ACTIVE")   %>' runat="server" />
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText=" Edit ">
                                                <ItemTemplate>
                                                    <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                        OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText=" Delete ">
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
