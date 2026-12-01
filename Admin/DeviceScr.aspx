<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="DeviceScr.aspx.cs" Inherits="NEWDMS.Admin.DeviceScr" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <script>
        $(document).ready(function () {



            $("input[id=CheckSalary]").prop("disabled", !this.checked);


            $("#BtnAdd1").click(function () {
                $("#BtnAdd2").attr("disabled", true);
                $("#BtnAdd3").attr("disabled", true);
            });

            $("#BtnAdd2").click(function () {
                $("#BtnAdd1").attr("disabled", true);
                $("#BtnAdd3").attr("disabled", true);
            });

            $("#BtnAdd3").click(function () {
                $("#BtnAdd1").attr("disabled", true);
                $("#BtnAdd2").attr("disabled", true);
            });


        });
    </script>


    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" >
                            <header role="heading" style="color: red;">
                                <asp:Label ID="Label14" runat="server" Text="Bleaching devices"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="Code" />
                                                <asp:BoundField ItemStyle-CssClass="name" DataField="devices_name" HeaderText="Bleach Device" />
                                                <asp:BoundField ItemStyle-CssClass="bid" DataField="BranchID" HeaderText="Branches" />
                                                <asp:TemplateField HeaderText="Active">
                                                    <ItemTemplate>
                                                        <asp:CheckBox ClientIDMode="Static" ID="CheckSalary" Checked='<%# Bind("Active") %>' runat="server" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Edit">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                                OnClick="LinkButtonEdit_Click" CssClass="cus-page-white-edit" OnClientClick="return showTable11(this);">
                                                            </asp:LinkButton>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                                OnClick="LinkButtonDelete_Click" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                        <table style="width: 100%; display: none" id="showT">
                                            <tr>
                                                <td style="text-align: center">
                                                    <asp:Label ID="Label3" CssClass="control-label" runat="server" Text="Bleach Device"></asp:Label>
                                                    <div class="controls">
                                                        <asp:TextBox ID="txtBleachDeviceName" ClientIDMode="Static" runat="server" CssClass="span6"></asp:TextBox>
                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                    <asp:Label ID="Label7" CssClass="control-label" runat="server" Text="Branches"></asp:Label>
                                                    <div class="controls">
                                                        <asp:DropDownList ID="DropBranches" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                    <asp:Label ID="Label8" CssClass="control-label" runat="server" Text="Active"></asp:Label>
                                                    <div class="controls">
                                                        <asp:CheckBox ID="txtActive" ClientIDMode="Static" runat="server" />
                                                    </div>
                                                </td>

                                            </tr>
                                        </table>
                                        <div class="form-actions">
                                            <asp:Button ID="BtnAdd1" ClientIDMode="Static" runat="server" class="btn medium btn-danger" Text="Add" OnClientClick="return showTable();" />
                                            <asp:HiddenField ClientIDMode="Static" ID="HDDID" runat="server" />
                                        </div>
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
                                <asp:Label ID="Label15" runat="server" Text="Implant Devices"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="Code" />
                                                <asp:BoundField ItemStyle-CssClass="name" DataField="devices_name" HeaderText="Implant Devices " />
                                                <asp:BoundField ItemStyle-CssClass="bid" DataField="BranchID" HeaderText="Branches" />
                                                <asp:TemplateField HeaderText="Active">
                                                    <ItemTemplate>
                                                        <asp:CheckBox ClientIDMode="Static" ID="CheckSalary" Checked='<%# Bind("Active") %>' runat="server" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Edit">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                                OnClick="LinkButtonEdit_Click1" CssClass="cus-page-white-edit" OnClientClick="return showTable12(this);">
                                                            </asp:LinkButton>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                                OnClick="LinkButtonDelete_Click1" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>

                                        <table style="width: 100%; display: none" id="showT1">
                                            <tr>

                                                <td style="text-align: center">
                                                    <asp:Label ID="Label5" class="control-label" runat="server" Text="Implant Devices"></asp:Label>
                                                    <div class="controls">
                                                        <asp:TextBox ID="txtImplantDevicesName" ClientIDMode="Static" runat="server" class="span6"></asp:TextBox>
                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                    <asp:Label ID="Label6" CssClass="control-label" runat="server" Text="Branches"></asp:Label>
                                                    <div class="controls">
                                                        <asp:DropDownList ID="DropBranches1" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>

                                                <td style="text-align: center">
                                                    <asp:Label ID="Label9" CssClass="control-label" runat="server" Text="Active"></asp:Label>
                                                    <div class="controls">
                                                        <asp:CheckBox ID="CheckBox1" ClientIDMode="Static" runat="server" />

                                                    </div>
                                                </td>

                                            </tr>
                                        </table>


                                        <div class="form-actions">
                                            <asp:Button ID="BtnAdd2" ClientIDMode="Static" runat="server" type="reset" class="btn medium btn-danger" Text="Add" OnClientClick="return showTable1();"></asp:Button>
                                            <asp:HiddenField ClientIDMode="Static" ID="HiddenNum2" runat="server" />
                                           
                                        </div>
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
                                <asp:Label ID="Label16" runat="server" Text="Providing Devices"></asp:Label>
                            </header>
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" GridLines="None"
                                            CssClass="table table-bordered table-striped responsive dtable">
                                            <Columns>
                                                <asp:BoundField DataField="ID" HeaderText="Code" />
                                                <asp:BoundField DataField="devices_name" HeaderText="Providing Devices" />
                                                <asp:BoundField DataField="BranchID" HeaderText="Branches" />
                                                <asp:TemplateField HeaderText="Active">
                                                    <ItemTemplate>
                                                        <asp:CheckBox ClientIDMode="Static" ID="CheckSalary" Checked='<%# Bind("Active") %>' runat="server" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Edit">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="4" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonEdit" runat="server"
                                                                OnClick="LinkButtonEdit_Click2" CssClass="cus-page-white-edit" OnClientClick="return showTable13(this);">
                                                            </asp:LinkButton>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Delete">
                                                    <ItemTemplate>
                                                        <div style="text-align: center">
                                                            <asp:LinkButton ToolTip="5" CommandArgument='<%# Bind("ID") %>' ID="LinkButtonDelete" runat="server"
                                                                OnClick="LinkButtonDelete_Click2" OnClientClick="ConfirmDelete(this);return false;"
                                                                CssClass="cus-cross">
                                                            </asp:LinkButton>

                                                        </div>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>


                                        <table style="width: 100%; display: none;" id="showT2">
                                            <tr>
                                                <td style="text-align: center">
                                                    <asp:Label ID="Label11" class="control-label" runat="server" Text="Providing Devices"></asp:Label>
                                                    <div class="controls">
                                                        <asp:TextBox ID="txtProvidingDevicesName" ClientIDMode="Static" runat="server" class="span6"></asp:TextBox>
                                                    </div>
                                                </td>
                                                <td style="text-align: center">
                                                    <asp:Label ID="Label12" CssClass="control-label" runat="server" Text="Branches"></asp:Label>
                                                    <div class="controls">
                                                        <asp:DropDownList ID="DropBranches2" ClientIDMode="Static" CssClass="span6" runat="server">
                                                        </asp:DropDownList>

                                                    </div>
                                                </td>

                                                <td style="text-align: center">
                                                    <asp:Label ID="Label13" CssClass="control-label" runat="server" Text="Active"></asp:Label>
                                                    <div class="controls">
                                                        <asp:CheckBox ID="CheckBox2" ClientIDMode="Static" runat="server" />
                                                    </div>
                                                </td>

                                            </tr>
                                        </table>
                                    </fieldset>
                                </div>

                                <div class="form-actions">
                                    <asp:Button ID="BtnAdd3" ClientIDMode="Static" runat="server" type="reset" class="btn medium btn-danger" Text="Add" OnClientClick="return showTable2();"></asp:Button>
                                    <asp:HiddenField ClientIDMode="Static" ID="HiddenNum3" runat="server" />
                                  
                                </div>


                            </div>
                        </div>
                    </article>
                </div>

            </section>
            <div class="row-fluid">
                <article class="span12">
                    <div class="jarviswidget jarviswidget-sortable">
                        <div class="inner-spacer">
                            <fieldset>
                                <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                    <asp:Button ToolTip="4" OnClientClick="return Validate();" ID="SaveDevices" runat="server" ClientIDMode="Static" Text="Save"
                                        CssClass="btn medium btn-primary"
                                        OnClick="SaveDevices_Click" />
                                    <asp:Button ToolTip="3" ID="Button3" runat="server" type="reset" class="btn medium btn-danger" Text="New" OnClick="Button3_Click"></asp:Button>

                                      <asp:HyperLink ToolTip="23" ID="HyperLink38" runat="server" NavigateUrl="~/Admin/AdminModel.aspx">
                                                       <input class="btn btn-inverse" value="Back" style="width: 50px;" />  
                                            </asp:HyperLink>
                                </asp:Panel>
                            </fieldset>

                        </div>
                    </div>
                </article>

            </div>
        </div>
    </div>

    <script>
        function Validate() {
            if (currentType != 0) {
                switch (currentType) {
                    case 1:
                        var txt = $("#txtBleachDeviceName").val();
                        var sel = $("#DropBranches").val();
                        if (txt.trim() == "" || sel == "-1") {
                            if (GetParameterByName('lang') == 'ar')
                                toastr.error('أدخل اسم الجهاز والفرع أولا');
                            else
                                toastr.error('Enter device name and branch first');
                            return false;
                        }
                        break;
                    case 2:
                        var txt = $("#txtImplantDevicesName").val();
                        var sel = $("#DropBranches1").val();
                        if (txt.trim() == "" || sel == "-1") {
                            if (GetParameterByName('lang') == 'ar')
                                toastr.error('أدخل اسم الجهاز والفرع أولا');
                            else
                                toastr.error('Enter device name and branch first');
                            return false;
                        }
                        break;
                    case 3:
                        var txt = $("#txtProvidingDevicesName").val();
                        var sel = $("#DropBranches2").val();
                        if (txt.trim() == "" || sel == "-1") {
                            if (GetParameterByName('lang') == 'ar')
                                toastr.error('أدخل اسم الجهاز والفرع أولا');
                            else
                                toastr.error('Enter device name and branch first');
                            return false;
                        }
                        break;
                    default:
                        return true;
                }
                return true;
            }
        }

        var currentType = 0;

        function showTable11(el) {
            $("#TypeNum3").val("");
            $("#TypeNum2").val("");
            currentType = 1;
            var currentTitle = $(el).parent().parent().parent().find(".name").html();
            var currentBid = $(el).parent().parent().parent().find(".bid").html();
            var currChecked = $(el).parent().parent().parent().find("#CheckSalary");
            var currHDDID = $(el).parent().parent().parent().find("#currId").val();
            var DeviceType = $(el).parent().parent().parent().find("#DeviceType").val();
            var Devicecode1 = $(el).parent().parent().parent().find("#Devicecode1").val();

            if ($(currChecked).is(":checked"))
                $('#showT #txtActive').attr("checked", "checked");
            else
                $('#showT #txtActive').removeAttr("checked");

            $('#showT #DropBranches').find("option").filter(function (index) {
                return currentBid === $(this).text();
            }).prop("selected", "selected");

            $("#showT #txtBleachDeviceName").val(currentTitle);
            $("#HDDID").val(currHDDID);
            $("#showT").show();
            return false;

        }

        function showTable12(el) {
            currentType = 2;
            $("#type1").val("");
            $("#TypeNum3").val("");
            var currentTitle = $(el).parent().parent().parent().find(".name").html();
            var currentBid = $(el).parent().parent().parent().find(".bid").html();
            var currChecked = $(el).parent().parent().parent().find("#CheckSalary");
            var currHDDID = $(el).parent().parent().parent().find("#currIdNum2").val();
            var DeviceType = $(el).parent().parent().parent().find("#DeviceTypeNum2").val();
            var Devicecode2 = $(el).parent().parent().parent().find("#Devicecode2").val();

            if ($(currChecked).is(":checked"))
                $('#showT1 #CheckBox1').attr("checked", "checked");
            else
                $('#showT1 #CheckBox1').removeAttr("checked");

            $('#showT1 #DropBranches1').find("option").filter(function (index) {
                return currentBid === $(this).text();
            }).prop("selected", "selected");

            $("#showT1 #txtImplantDevicesName").val(currentTitle);
            $("#HiddenNum2").val(currHDDID);
            $("#showT1").show();
            return false;

        }


        function showTable13(el) {
            $("#type1").val("");
            $("#TypeNum2").val("");
            currentType = 3;
            var currentTitle = $(el).parent().parent().parent().find(".name").html();
            var currentBid = $(el).parent().parent().parent().find(".bid").html();
            var currChecked = $(el).parent().parent().parent().find("#CheckSalary");
            var currHDDID = $(el).parent().parent().parent().find("#currIdNum3").val();
            var DeviceType = $(el).parent().parent().parent().find("#DeviceTypeNum3").val();
            var Devicecode3 = $(el).parent().parent().parent().find("#Devicecode3").val();

            if ($(currChecked).is(":checked"))
                $('#showT2 #CheckBox2').attr("checked", "checked");
            else
                $('#showT2 #CheckBox2').removeAttr("checked");

            $('#showT2 #DropBranches2').find("option").filter(function (index) {
                return currentBid === $(this).text();
            }).prop("selected", "selected");

            $("#showT2 #txtProvidingDevicesName").val(currentTitle);
            $("#HiddenNum3").val(currHDDID);
            $("#showT2").show();
            return false;
        }



        function showTable() {
            currentType = 1;
            $("#showT").show();
            $("#HDDID").val("");
            $("#HiddenNum2").val("");
            $("#HiddenNum3").val("");
            return false;
        }
        function showTable1() {
            currentType = 2;
            $("#showT1").show();
            $("#HDDID").val("");
            $("#HiddenNum2").val("");
            $("#HiddenNum3").val("");
            return false;
        }

        function showTable2() {
            currentType = 3;
            $("#showT2").show();
            $("#HDDID").val("");
            $("#HiddenNum2").val("");
            $("#HiddenNum3").val("");
            return false;
        }


    </script>

</asp:Content>
