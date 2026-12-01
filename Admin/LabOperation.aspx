<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="LabOperation.aspx.cs" Inherits="NEWDMS.Admin.LabOperation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script type="text/javascript">
        $(document).ready(function () {

            $("input[id=IS_ACTIVE]").prop("disabled", !this.checked);
           


        });
    </script>

    <div id="page-content">
        <!-- page header -->

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Lab Operation"></asp:Label>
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

                                        <div class="control-group">
                                            <asp:TextBox ID="txtPrice" runat="server" required="required" class="span3" placeholder="Price"></asp:TextBox>
                                             <asp:TextBox ID="txtExPrice" runat="server" required="required" class="span3" placeholder="External Price"></asp:TextBox>
                                             <asp:TextBox ID="txtToReady" runat="server" required="required" placeholder="No Of Days To Ready" CssClass="span3 OnlyNumber"></asp:TextBox>
                                        </div>


                                        <div class="control-group">
                                            <asp:Label ID="Label7" CssClass="control-label" runat="server" Text="Active"></asp:Label>
                                            <asp:CheckBox ID="txtActive" runat="server" />
                                        </div>




                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ToolTip="3" ID="BtnNew" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ToolTip="4" ID="SaveNationalities" ClientIDMode="Static" runat="server" Text=" Save " class="btn medium btn-primary"
                                                OnClick="SaveNationalities_Click" />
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

                                            <asp:BoundField DataField="ID" HeaderText="Lab Code" />
                                            <asp:BoundField DataField="name_ar" HeaderText="Arabic Name" />
                                            <asp:BoundField DataField="name_en" HeaderText="English Name" />
                                            <asp:BoundField DataField="Price" HeaderText="Price" />
                                            <asp:BoundField DataField="ExPrice" HeaderText="External Price" />
                                            <asp:BoundField DataField="Ready" HeaderText="No Of Days To Ready" />
                                         
                                            <asp:TemplateField HeaderText="Active">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="IS_ACTIVE" ClientIDMode="Static" Checked='<%# Bind("IS_ACTIVE") %>' runat="server" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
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
