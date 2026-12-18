<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Bill_control.aspx.cs" Inherits="NEWDMS.Accounting.Bill_control" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        input {
            color: blue;
        }
    </style>
    <script>

        $(function () {
            //$("#BillDate").datepicker().on('changeDate', function (e) { });
            //$("#PayDate").datepicker().on('changeDate', function (e) { });


        });

        $(document).ready(function () {
            GetAllPaymentTypes();
            GetBranch();
            GetAllInsCompany();

            $('#BIllNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetBillControl($('#BIllNo').val());
                    //$('#table_Bill tr:first-child').find('td:eq(1) a').trigger('click');


                    return false;
                }
            });
        });

        function PrintBills() {

            if ($("#BillType").val() == "OPEN FILE") {
                PrintOpFile();
            } else if ($("#BillType").val() == "LAB") {
                PrintLabBill();
            } else if ($("#BillType").val() == "ADVANCE") {
                PrintAdvanceBill();
            } else if ($("#BillType").val() == "RECHARGES") {
                PrintRechargeBill();
            } else if ($("#BillType").val() == "TREATMENT" && $("#insurance").val() == "") {
                PrintTreatmentBill();
            } else if ($("#BillType").val() == "TREATMENT" && $("#insurance").val() != "") {
                PrintTreatmentIsuranceBill();
            }
            
        }


        function PrintOpFile() {
            window.open("../../ReportViewer.aspx?type=PrintOpFile&fno=" + $("#PF_SEQ").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        function PrintLabBill() {
            window.open("../../ReportViewer.aspx?type=Printlabbill&BILLNO=" + $("#BIllNo").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        function PrintAdvanceBill() {
            window.open("../../ReportViewer.aspx?type=PrintAdvanceBill&BILLNO=" + $("#BIllNo").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }
        function PrintRechargeBill() {
            window.open("../../ReportViewer.aspx?type=PrintRechargeBill&BILLNO=" + $("#BIllNo").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintTreatmentBill() {
            window.open("../../ReportViewer.aspx?type=PrintTreatmentBill&BILLNO=" + $("#BIllNo").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }

        function PrintTreatmentIsuranceBill() {
            window.open("../../ReportViewer.aspx?type=PrintTreatmentIsuranceBill&BILLNO=" + $("#BIllNo").val() + "&Branch=<%=Session["UserBranch"]%>"
                , "", "status=no,statusbar=0,menubar=0, resizable= no, scrollbars= yes, toolbar= no,location= no, menubar= no, height=900, width=1300");
        }



        function GetAllPaymentTypes() {
            $.ajax(
                {
                    type: "POST",
                    url: "Bill_control.aspx/GetAllPaymentTypes",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#paymode").empty();
                        $("#paymode").append('<option value="" style="color:red"></option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $("#paymode").append("<option value=" + data.d[i].ID + ">" + data.d[i].textvalue + " </option>");

                        }

                    }
                });
        }

        function GetBranch() {
            $.ajax(
                {
                    type: "POST",
                    url: "Bill_control.aspx/GetBranch",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#branch").empty();
                        $("#branch").append('<option value="" style="color:red"></option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $("#branch").append("<option value=" + data.d[i].ID + ">" + data.d[i].BRANCHNAME + " </option>");
                        }

                    }
                });
        }

        function GetAllInsCompany() {
            $.ajax(
                {
                    type: "POST",
                    url: "Bill_control.aspx/GetAllInsCompany",
                    data: '{}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#insurance").empty();
                        $("#insurance").append('<option value="" style="color:red"></option>');
                        for (var i = 0; i < data.d.length; i++) {
                            $("#insurance").append("<option value=" + data.d[i].ID + ">" + data.d[i].name_en + " </option>");
                        }

                    }
                });
        }

        function GetBillControl(BIllNo) {
            $.ajax(
                {
                    type: "POST",
                    url: "Bill_control.aspx/GetBillControl",
                    data: '{"BillNo":"' + BIllNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        if (data.d[0].APPT_SEQ == "") {
                            $("#APPtSerial").val(0);
                        } else {
                            $("#APPtSerial").val(data.d[0].APPT_SEQ);
                        }
                       
                        $("#BillDate").val(data.d[0].BILL_DATE);
                        $("#PayDate").val(data.d[0].PAY_DATE);

                        if (data.d[0].TOTAL_PRICE == "") {
                            $("#BillAmount").val(0);
                        } else {
                            $("#BillAmount").val(data.d[0].TOTAL_PRICE);
                        }
                       


                        $("#DiscountBill").val(data.d[0].DISCOUNT_BILL);
                        $("#BillType").val(data.d[0].BILL_TYPE);
                        $("#Paidby").val(data.d[0].PAID_DONE_BY);
                        $("#DiscountBy").val(data.d[0].PAID_DONE_BY);
                        $("#paymode").val(data.d[0].PAY_MODE);
                        $("#insurance").val(data.d[0].IP_SEQ);
                        $("#branch").val(data.d[0].BRANCH_NO);
                        $("#reciptno").val(data.d[0].KNET_RECIPT);
                        $("#PF_SEQ").val(data.d[0].PF_SEQ);
                        $("#rechNo").val(data.d[0].rechNo);
                        $("#PARTIAL_PAY").val(data.d[0].PARTIAL_PAY);
                        if (data.d[0].LAB_REQUEST_NO == "") {
                            $("#LAB_REQUEST_NO").val(0);
                        } else {
                            $("#LAB_REQUEST_NO").val(data.d[0].LAB_REQUEST_NO);
                        }
                    }
                });
        }


        function SaveUpdate() {
            if ($("#PayDate").val() != "") {
            const dateTime = $("#PayDate").val();
            const parts = dateTime.split(/[/ :]/);

            var month = parts[1];
            var year = parts[2];

            var currentdate = new Date();
            var cur_month = currentdate.getMonth() + 1;
            var cur_year = currentdate.getFullYear();

            if (cur_month == month && year == cur_year) {
             
            } else {
                alert("This Bill is Submitted Not in this month");
                return false;
            }

            }

            var conf = confirm('Are you sure you want to Save this bill');
            if (!conf)
                return false;

            $.ajax({
                type: "POST",
                url: "Bill_control.aspx/SaveUpdate",
                data: '{"BILLNO":"' + $("#BIllNo").val() + '","BillDate":"' + $("#BillDate").val() + '","PFSEQ":"' + $("#PF_SEQ").val() + '","BillAmount":"' + $("#BillAmount").val() + '","PayDate":"' + $("#PayDate").val() + '","paymode":"' + $("#paymode").val() + '","insurance":"' + $("#insurance").val() + '","reciptno":"' + $("#reciptno").val() + '","branch":"' + $("#branch").val() + '","APPtSerial":"' + $("#APPtSerial").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    alert('Save Sucessfully');
                    //clear();
                },
                error: function (xhr) {
                    var message = xhr.responseJSON && xhr.responseJSON.Message
                        ? xhr.responseJSON.Message
                        : 'Save failed';
                    alert(message);
                }
            });
        }


        function Unpaid() {
            const dateTime = $("#PayDate").val();
            const parts = dateTime.split(/[/ :]/);

            var month = parts[1];
            var year = parts[2];

            var currentdate = new Date();
            var cur_month = currentdate.getMonth() + 1;
            var cur_year = currentdate.getFullYear();

            if (cur_month == month && year == cur_year) {

            } else {
                alert("This Bill is Submitted Not in this month");
                return false;
            }

            var conf = confirm('Are you sure you want to Unpaid this bill');
            if (!conf)
                return false;

            $.ajax({
                type: "POST",
                url: "Bill_control.aspx/SaveUnpaid",
                data: '{"BILLNO":"' + $("#BIllNo").val() + '","BillType":"' + $("#BillType").val() + '","PFSEQ":"' + $("#PF_SEQ").val() + '","BillAmount":"' + $("#BillAmount").val() + '","rechNo":"' + $("#rechNo").val() + '","PARTIAL_PAY":"' + $("#PARTIAL_PAY").val() + '","APPtSerial":"' + $("#APPtSerial").val() + '","paymode":"' + $("#paymode").val() + '","LAB_NO":"' + $("#LAB_REQUEST_NO").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                        alert('Unpaid Save Sucessfully');
                       // clear();
                },
                error: function (xhr) {
                    var message = xhr.responseJSON && xhr.responseJSON.Message
                        ? xhr.responseJSON.Message
                        : 'Unpaid failed';
                    alert(message);
                }
            });

        }



        function DeleteBIll() {
            //const dateTime = $("#PayDate").val();
            //const parts = dateTime.split(/[/ :]/);

            //var month = parts[1];
            //var year = parts[2];

            //var currentdate = new Date();
            //var cur_month = currentdate.getMonth() + 1;
            //var cur_year = currentdate.getFullYear();

            //if (cur_month == month && year == cur_year) {

            //} else {
            //    alert("This Bill is Submitted Not in this month");
            //    return false;
            //}

            if ($("#DeletedReason").val() != "") {
                var conf = confirm('Are you sure you want to Delete this bill');
                if (!conf)
                    return false;

                $.ajax({
                    type: "POST",
                    url: "Bill_control.aspx/SaveDelete",
                    data: '{"BILLNO":"' + $("#BIllNo").val() + '","DeletedReason":"' + $("#DeletedReason").val() + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        alert('Deleted Save Sucessfully');
                     //   clear();
                    }
                });
            } else {
                alert("Enter Delete Reason first");
            }

        }



        function Clear() {
            //debugger;
            //location.reload();
            $("#BIllNo").val("");
            $("#APPtSerial").val("");
            $("#BillDate").val("");
            $("#PayDate").val("");
            $("#BillAmount").val("");
            $("#DiscountBill").val("");
            $("#DiscountBill").val("");
            $("#BillType").val("");
            $("#Paidby").val("");
            $("#DiscountBy").val("");
            $("#paymode").val("");
            $("#insurance").val("");
            $("#reciptno").val("");
            $("#branch").val("");
            $("#DeletedReason").val("");
        }

    </script>

    <div id="page-content">
        <!-- page header -->
        <input type="hidden" id="PF_SEQ" />
        <input type="hidden" id="rechNo" />
        <input type="hidden" id="PARTIAL_PAY" />
        <input type="hidden" id="LAB_REQUEST_NO" />
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Bill Control"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>BIll No</label>
                                                <asp:TextBox ID="BIllNo" ClientIDMode="Static" autocomplete="off" Style="font-size: 18px;" autofocus="" runat="server" class="allownumericwithoutdecimal"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Appointment serial</label>
                                                <asp:TextBox ID="APPtSerial" runat="server" ClientIDMode="Static" Style="font-size: 18px;"></asp:TextBox>
                                            </div>

                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Bill issue Date</label>
                                                <asp:TextBox ID="BillDate" runat="server" ClientIDMode="Static" Style="font-size: 18px; color: chocolate;"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Pay Date</label>
                                                <asp:TextBox ID="PayDate" runat="server" ClientIDMode="Static" Style="font-size: 18px; color: chocolate;"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Bill Paid Amount</label>
                                                <asp:TextBox ID="BillAmount" runat="server" ReadOnly="true" ClientIDMode="Static" Style="font-size: 18px;"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Discount Bill</label>
                                                <asp:TextBox ID="DiscountBill" runat="server" ReadOnly="true" ClientIDMode="Static" Style="font-size: 18px;"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6">
                                                <label>Bill Type</label>
                                                <asp:TextBox ID="BillType" ReadOnly="true" runat="server" ClientIDMode="Static" Style="width: 430px; font-size: 18px;"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Paid by</label>
                                                <asp:TextBox ID="Paidby" ReadOnly="true" runat="server" ClientIDMode="Static" Style="font-size: 18px;"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Discount By</label>
                                                <asp:TextBox ID="DiscountBy" ReadOnly="true" runat="server" ClientIDMode="Static" Style="font-size: 18px;"></asp:TextBox>
                                            </div>
                                        </div>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Payment Mode</label>
                                                <asp:DropDownList ID="paymode" ClientIDMode="Static" Style="font-size: 18px;" runat="server"></asp:DropDownList>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>insurance Company</label>
                                                <asp:DropDownList ID="insurance" ClientIDMode="Static" Style="font-size: 18px;" runat="server"></asp:DropDownList>
                                            </div>
                                        </div>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>recipt no</label>
                                                <asp:TextBox ID="reciptno" ClientIDMode="Static" runat="server" Style="font-size: 18px;"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>branch</label>
                                                <asp:DropDownList ID="branch" ClientIDMode="Static" CssClass="" runat="server" Style="font-size: 18px;"></asp:DropDownList>
                                            </div>
                                        </div>


                                        <div class="control-group" style="padding: 0px 0px 5px;">
                                            <asp:TextBox ID="DeletedReason" ClientIDMode="Static" runat="server" TextMode="MultiLine" Style="font-size: 18px;" class="span8" placeholder="Deleted Reason"></asp:TextBox>
                                        </div>


                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <input id="Btn_Pay" onclick="SaveUpdate();" class="btn medium btn-primary " value=" Save" type="button" />
                                            <%--<input id="un_Paid" onclick="Unpaid();" class="btn medium btn-warning" value=" Un-paid" type="button" />--%>
                                            <input id="Refres" onclick="Clear();" class="btn medium btn-danger" value=" Refres" type="button" />
                                            <input id="Btn_Cancel" onclick="window.close();" class="btn btn-inverse" value=" Back" type="button" />



                                            <input id="PrintBill" style="float: right;" onclick="PrintBills();return false;" class="btn medium btn-danger" value=" Print Bill" type="button" />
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
