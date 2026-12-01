<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="InsuranceBill.aspx.cs" Inherits="NEWDMS.Billing.InsuranceBill" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>

        $(document).ready(function () {
            INsurancePrinceBill();
            INsurancePrinceBill2();

            $('#insur_discount').keyup(function () {
                $("#DisKDinsurance").attr("readonly", true);
            });

            $('#DisKDinsurance').keyup(function () {
                $("#insur_discount").attr("readonly", true);
            });


            $(".btnsaves").click(function () {
                if ($("#insur_discount").val() > 100 || $("#insur_discount").val() < 0) {
                    alert("Discount should be less 100% ");
                    return false;
                }

                if ($(".Code").val() == "") {
                    alert("You Should Select Campany");
                    return false;
                }

                if ($("#insur_discount").val() != "0") {
                    UpdateInsuranceDiscount();
                    opener.GetTreatmentBillById(GetParameterByName('BillNo'));
                    window.close();
                } else if ($("#KDDiscount").val() != "0") {
                    UpdateInsuranceDiscountKD();
                    opener.GetTreatmentBillById(GetParameterByName('BillNo'));
                    window.close();
                }
                return false;
            });



        });




        function INsurancePrinceBill() {
            $.ajax({
                type: "POST",
                url: "InsuranceBill.aspx/INsurancePrinceBill",
                data: '{"ApptID":"' + GetParameterByName('ApptID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#BillTotalPrice").val(data.d[0].inPrice);
                }
            });
        }

        function INsurancePrinceBill2() {
            $.ajax({
                type: "POST",
                url: "InsuranceBill.aspx/INsurancePrinceBill2",
                data: '{"ApptID":"' + GetParameterByName('ApptID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    var allids = [];
                    var allPrice = [];
                    var allQty = [];
                    for (var i = 0; i < data.d.length; i++) {

                        allids.push(data.d[i].TREATMENT_ID);
                        allPrice.push(data.d[i].InsPrice);
                        allQty.push(data.d[i].TREATMENT_AMOUNT);



                        $("#TREATMENTID").val(allids.join(', '));
                        $("#TREATMENT_qty").val(allQty.join(', '));
                        $("#InsPrice").val(allPrice.join(', '));

                     


                    }
                    // alert($("#TREATMENTID").val());
                }
            });
        }




        function UpdateInsuranceDiscount() {
            debugger;
            $.ajax({
                type: "POST",
                url: "InsuranceBill.aspx/UpdateInsuranceDiscount",
                data: '{"BILLNO":"' + GetParameterByName('BillNo') + '","insur_discount":"' + $("#insur_discount").val() + '","ApptID":"' + GetParameterByName('ApptID') + '","IDCompany":"' + $(".Code").val() + '","COLLECTEDRATE":"' + $("#COLLECTEDRATE").val() + '","TREATMENTID":"' + $("#TREATMENTID").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });
        }


        function UpdateInsuranceDiscountKD() {
            var DisKD = $("#DisKDinsurance").val() / $("#BillTotalPrice").val() * 100;
            $.ajax({
                type: "POST",
                url: "InsuranceBill.aspx/UpdateInsuranceDiscountKD",
                data: '{"BILLNO":"' + GetParameterByName('BillNo') + '","DisKDinsurance":"' + DisKD + '","ApptID":"' + GetParameterByName('ApptID') + '","IDCompany":"' + $(".Code").val() + '","COLLECTEDRATE":"' + $("#COLLECTEDRATE").val() + '","TREATMENTID":"' + $("#TREATMENTID").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });
        }



        function OpenInsCompany() {
            window.open("InsuranceCompanies_popup.aspx", "A", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=500, width=1000");
        }


        function ChangeCompanyID(CompanyID, nameAr, nameEn, defaultdiscount, COLLECTED_RATE) {
            $(".Code").val(CompanyID);
            $("#COLLECTEDRATE").val(COLLECTED_RATE);
            $("#HidCompanyID").val(nameEn);
            $("#nameCompany").val(nameAr);
            if (defaultdiscount == "")
                $("#insur_discount").val(0);
            else
                $("#insur_discount").val(defaultdiscount);

            INsurancePrinceBillList(CompanyID);

        }


        function INsurancePrinceBillList(CompanyID) {
            $.ajax({
                type: "POST",
                url: "InsuranceBill.aspx/INsurancePrinceBillList",
                data: '{"CompanyID":"' + CompanyID + '","TREATMENTID":"' + $("#TREATMENTID").val() + '","ApptID":"' + GetParameterByName('ApptID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#BillTotalPrice").val(data.d[0].INSU_PRICE);
                }
            });
        }



    </script>


    <input type="hidden" id="COLLECTEDRATE" />

    <input type="hidden" id="TREATMENTID" />
    <input type="hidden" id="TREATMENT_qty" />
    <input type="hidden" id="InsPrice" />



    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header id="myheader" role="heading">
                                <asp:Label ID="Label4" runat="server" Text="insurance"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            Company Code
                                            <div class="controls">
                                                <asp:TextBox ID="code" Style="font-size: 18px;" ClientIDMode="Static" runat="server" AutoCompleteType="Disabled" class="span6 Code"></asp:TextBox>
                                                <img src="../img/amchart/btn.png" id="btn_Patients" onclick="OpenInsCompany();" />
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label10" class="control-label" runat="server" Text="insurance Type English"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="HidCompanyID" AutoCompleteType="Disabled" Style="font-size: 18px;" ClientIDMode="Static" runat="server" class="span6 CompanyID"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="Label1" class="control-label" runat="server" Text="Insurance Type Arabic"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="nameCompany" AutoCompleteType="Disabled" Style="font-size: 18px;" ClientIDMode="Static" runat="server" class="span6 nameCompany"></asp:TextBox>

                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label2" class="control-label" runat="server" Text="Bill Total Price"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="BillTotalPrice" ClientIDMode="Static" runat="server" class="span6" Enabled="False"></asp:TextBox>

                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <asp:Label ID="defaultDis" class="control-label" runat="server" Text="Discount"></asp:Label>
                                            <div class="controls">
                                                <input type="text" name="discount" autocomplete="off" id="insur_discount" value="0" class="" />&nbsp;&nbsp; <font style="color: red">%</font>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Discount" class="control-label" runat="server" Text="Discount"></asp:Label>
                                            <div class="controls">
                                                <input type="text" autocomplete="off" id="DisKDinsurance" value="0" class="" /><font style="color: red">K.D</font>
                                            </div>
                                        </div>



                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <asp:Button ToolTip="4" runat="server" CssClass="btn medium btn-danger btnsaves" Text="save" />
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
