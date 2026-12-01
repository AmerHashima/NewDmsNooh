<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="BranchScr.aspx.cs" Inherits="NEWDMS.Admin.BranchScr" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script type="text/javascript">
        $(document).ready(function () {

            $("input[id=CheckSalary]").prop("disabled", !this.checked);
            $("input[id=CheckNotReallyBranch]").prop("disabled", !this.checked);

            $("#SaveNationalities").click(function () {
                $("input[id=CheckSalary]").prop("unchecked", !this.checked);
                $("input[id=CheckNotReallyBranch]").prop("unchecked", !this.checked);
            });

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
                                <asp:Label ID="Label8" runat="server" Text="Branches"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>



                                       


                                        <div class="control-group">
                                            <asp:TextBox ID="txtBranchar"  required="required" ClientIDMode="Static" runat="server" class="span3" placeholder="Arabic Branch Name"></asp:TextBox>
                                            <asp:TextBox ID="txtBranchen" required="required" runat="server" ClientIDMode="Static" class="span3" placeholder="English Branch Name"></asp:TextBox>
                                        </div>

                                        <div class="control-group">
                                            <asp:TextBox ID="txtPhone" runat="server" class="span3 OnlyNumber"  placeholder="Phone"></asp:TextBox>
                                            <asp:TextBox ID="txtPhone2" runat="server" class="span3 OnlyNumber" placeholder="Another Phone"></asp:TextBox>
                                        </div>


                                        <div class="control-group">
                                            <asp:TextBox ID="txtfax" runat="server" class="span3 OnlyNumber" placeholder="Fax"></asp:TextBox>

                                              <asp:Label ID="Label6" CssClass="control-label" runat="server" Text=" Pay Salary" style="margin-left: 28px;"></asp:Label>
                                            <asp:CheckBox ID="CheckPayment" runat="server" />

                                            <asp:Label ID="Label7" CssClass="control-label" runat="server" Text="Not Really Branch"></asp:Label>
                                            <asp:CheckBox ID="CheckReallyBranch" runat="server" />
                                        </div>

                                     




                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveNationalities" ClientIDMode="Static" runat="server" Text=" Save " class="btn medium btn-primary"
                                                OnClick="SaveBranches_Click" />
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

                                            <asp:BoundField DataField="ID" HeaderText=" Branch No" />
                                            <asp:BoundField DataField="name_ar" HeaderText=" Arabic Branch" />
                                            <asp:BoundField DataField="name_en" HeaderText="English Branch" />
                                            <asp:BoundField DataField="Phone" HeaderText="Phone" />
                                            <asp:BoundField DataField="phone2" HeaderText="Phone 2 " />
                                            <asp:BoundField DataField="fax" HeaderText="Fax" />
                                            <asp:TemplateField HeaderText="Pay Salary">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="CheckSalary" ClientIDMode="Static" Checked='<%# Bind("pay_salary")   %>' runat="server" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Not Really Branch">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="CheckNotReallyBranch" ClientIDMode="Static" Checked='<%# Bind("IS_Branch") %>' runat="server" />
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
