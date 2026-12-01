<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UsersPage.aspx.cs" Inherits="NEWDMS.Admin.Security.UsersPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script type="text/javascript">

        $(document).ready(function () {


        });

        function ChangeEmp(ID) {
            $("#DropEmp").val(ID);
        }

        function EmpQuickSearch() {
            window.open("EmpQuickSearch.aspx?Desgin=" + $("#DropDESIG").val() , "A", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=530, width=900");
        }
    </script>



    <!-- main content -->
    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                <asp:Label ID="Label4" runat="server" Text="CREATE USERS"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">

                                    <fieldset>

                                        <div class="control-group">
                                            <asp:Label ID="Label2" class="control-label" runat="server" Text="USER NAME"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtusername" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" class="span6" onkeyup="this.value = this.value.toUpperCase();"></asp:TextBox>

                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label3" class="control-label" runat="server" Text="PASSWORD"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtpassword" ClientIDMode="Static" runat="server" class="span6" TextMode="Password"></asp:TextBox>

                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label1" class="control-label" runat="server" Text="DESIG"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList ID="DropDESIG" ClientIDMode="Static" runat="server" CssClass="span6" AutoPostBack="True" OnSelectedIndexChanged="dropChangeEmpDis_SelectedIndexChanged"></asp:DropDownList>

                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label5" class="control-label" runat="server" Text="EMPLOYEES"></asp:Label>
                                            <div class="controls">
                                                <asp:DropDownList ID="DropEmp" ClientIDMode="Static" runat="server" CssClass="span6"></asp:DropDownList>
                                                <span class="add-on"><i class="cus-magnifier" onclick="EmpQuickSearch();"></i></span>
                                            </div>
                                        </div>
                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ID="BtnNew" ToolTip="3" CausesValidation="false" runat="server" class="btn medium btn-danger" Text="New" OnClick="BtnNew_Click"></asp:Button>
                                            <asp:Button ID="SaveNationalities" ToolTip="4" ClientIDMode="Static" runat="server" Text="Save" class="btn medium btn-primary" OnClick="SaveNationalities_Click" ValidationGroup="Save" />


                                            <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/AdminModel.aspx">
                                            <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                            </asp:HyperLink>

                                            <asp:HyperLink ToolTip="23" ID="HyperLink1" runat="server" NavigateUrl="~/Admin/Security/AddScreens.aspx">
                                <input class="btn btn-danger" value="Add New Screen" />  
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
                                            <asp:BoundField DataField="EMP_ID" HeaderText="EMP ID" />
                                            <asp:BoundField DataField="USER_ID" HeaderText="USER NAME" />
                                            <asp:BoundField DataField="EMP_NAME" HeaderText="EMP NAME" />
                                            <asp:BoundField DataField="DESIG" HeaderText="DESIGNATION" />
                                            <asp:BoundField DataField="branch" HeaderText="BRANCH" />

                                            <asp:TemplateField HeaderText="User Permissions">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <%--Text="UserPermissions %>"--%>
                                                        <asp:LinkButton CommandArgument='<%# Bind("EMP_ID") %>' ID="LinkButtonView" runat="server"
                                                            OnClick="LinkButtonView_Click" CssClass="cus-lock-unlock">
                                                        </asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                          
<%--                                            <asp:TemplateField HeaderText="ALL Branch">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="ALL_BRANCHES" ClientIDMode="Static"  Checked='<%# Bind("all_bran")   %>' runat="server" />
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                             <asp:TemplateField HeaderText="Active">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="TERMINATED" ClientIDMode="Static" Checked='<%# Bind("TERMINATED")   %>' runat="server" />
                                                </ItemTemplate>
                                            </asp:TemplateField>--%>

                                            <asp:TemplateField HeaderText="Edit">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton CommandArgument='<%# Bind("EMP_ID") %>' ID="LinkButtonEdit" runat="server"
                                                            OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit">
                                                        </asp:LinkButton>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Delete">
                                                <ItemTemplate>
                                                    <div style="text-align: center">
                                                        <asp:LinkButton CommandArgument='<%# Bind("EMP_ID") %>' ID="LinkButtonDelete" runat="server"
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
