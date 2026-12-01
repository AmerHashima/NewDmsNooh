<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AuthorityPage.aspx.cs" Inherits="NEWDMS.Admin.Security.AuthorityPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script type="text/javascript">
        $(function () {
            $("#dtable_wrapper table thead th").css("text-align", "center");
        });
        function ToggleCheckboxes(el, flag) {
            switch (flag) {
                case 1:
                    if ($(el).is(':checked'))
                        $('.chk1 input').prop('checked', true);
                    else
                        $('.chk1 input').prop('checked', false);
                    break;
                case 2:
                    if ($(el).is(':checked'))
                        $('.chk2 input').prop('checked', true);
                    else
                        $('.chk2 input').prop('checked', false);
                    break;
                case 3:
                    if ($(el).is(':checked'))
                        $('.chk3 input').prop('checked', true);
                    else
                        $('.chk3 input').prop('checked', false);
                    break;
                case 4:
                    if ($(el).is(':checked'))
                        $('.chk4 input').prop('checked', true);
                    else
                        $('.chk4 input').prop('checked', false);
                    break;
                case 5:
                    if ($(el).is(':checked'))
                        $('.chk5 input').prop('checked', true);
                    else
                        $('.chk5 input').prop('checked', false);
                    break;

                default:

            }
        }
    </script>
    <!-- main content -->
    <div id="page-content" style="margin-top: 18px;">
        <!-- page header -->

        <!--Select all-->
        <div class="row-fluid">
            <article class="span12 sortable-grid ui-sortable">
                <div class="jarviswidget jarviswidget-sortable">
                    <header role="heading">

                        <p id="parName" runat="server"></p>

                    </header>

                    <div class="inner-spacer">
                        <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                            <!-- content goes here -->
                            <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                                CssClass="table table-bordered table-striped responsive">
                                <Columns>

                                    <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="Page ID">
                                        <ItemTemplate>
                                            <asp:TextBox ID="ID" runat="server" ClientIDMode="Static" Value='<%# Eval("screen_id") %>' CssClass="span2"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Page Name">
                                        <ItemTemplate>
                                            <div>
                                                <asp:Label ID="NameP" runat="server" Text='<%# Bind("screennameen") %>'></asp:Label>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:Label ID="Label7" runat="server" Text="Show Screen" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:CheckBox
                                                ID="chkBxHeader1" onclick="javascript:ToggleCheckboxes(this,1);" runat="server" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <div>
                                                <asp:CheckBox ID="CheckBox1" ClientIDMode="Static" Checked='<%# Bind("CheckBox1")   %>' CssClass="chk1" ToolTip="1" runat="server" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:Label ID="Label73" runat="server" Text="Save" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:CheckBox
                                                ID="chkBxHeader2" onclick="javascript:ToggleCheckboxes(this,2);" runat="server" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <div>
                                                <asp:CheckBox ID="CheckBox2" ClientIDMode="Static" Checked='<%# Bind("CheckBox2")   %>' CssClass="chk2" ToolTip="2"  runat="server" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:Label ID="Label74" runat="server" Text="Delete" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:CheckBox
                                                ID="chkBxHeader3" onclick="javascript:ToggleCheckboxes(this,3);" runat="server" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <div>
                                                <asp:CheckBox ID="CheckBox3" ClientIDMode="Static" Checked='<%# Bind("CheckBox3")   %>' CssClass="chk3" ToolTip="3"  runat="server" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:Label ID="Label758" runat="server" Text="Print" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:CheckBox
                                                ID="chkBxHeader4" onclick="javascript:ToggleCheckboxes(this,4);" runat="server" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <div>
                                                <asp:CheckBox ID="CheckBox4" ClientIDMode="Static" Checked='<%# Bind("CheckBox4")   %>' CssClass="chk4" ToolTip="4" runat="server" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:Label ID="Label79" runat="server" Text="Pay" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:CheckBox
                                                ID="chkBxHeader5" onclick="javascript:ToggleCheckboxes(this,5);" runat="server" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <div>
                                                <asp:CheckBox ID="CheckBox5" ClientIDMode="Static" Checked='<%# Bind("CheckBox5")   %>' CssClass="chk5" ToolTip="5"  runat="server" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                    <div class="inner-spacer">
                        <fieldset>
                            <div class="form-actions">
                                <asp:Button ID="SaveSec" runat="server" Text="Save" class="btn medium btn-primary" OnClick="SaveSec_Click" />
                                <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/Security/UsersPage.aspx">
                                <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                </asp:HyperLink>

                              
                                <asp:HiddenField ID="HDDID" runat="server" />
                            </div>
                        </fieldset>
                    </div>
                    <!-- end wrap div -->
                </div>
            </article>
        </div>
    </div>

</asp:Content>
