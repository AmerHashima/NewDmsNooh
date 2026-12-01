<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="ResetAdvancePatien.aspx.cs" Inherits="NEWDMS.Manager.ResetAdvancePatien" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        .control-group
        {
            padding: 0px 0px !important;
        }
    </style>
    <script type="text/javascript">

      
        function Clear() {
            $('#txt_FileNo').val('');
            $("#txtname_en").val('');
            $("#txtmob1").val('');
            $("#txtclivilid").val('');
            $("#txtBalance").val('');
            $("#txtCreationDate").val('');
            $("#ResetAmount").val('');
          
            return false;
        }


        $(function () {
            $("#txtCreationDate").datepicker().on('changeDate', function (e) { });
            $("#txtCreationDate").datepicker('setDate', new Date());

        });
       

        $(document).ready(function () {
            $('#txt_FileNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    GetpatientsName($('#txt_FileNo').val());
                    return false;
                }
            });
        });



        function GetpatientsName(fileNo) {
            $.ajax(
                {
                    type: "POST",
                    url: "ResetAdvancePatien.aspx/GetpatientsName",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#txtname_en").val(data.d[0].name_en);
                        $("#txtmob1").val(data.d[0].Mobile);
                        $("#txtclivilid").val(data.d[0].CIVILID);
                      
                        Advancebypatient(fileNo);
                    }
                });
        }


        function Advancebypatient(fileNo) {

            $.ajax(
                {
                    type: "POST",
                    url: "ResetAdvancePatien.aspx/Advancebypatient",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#txtBalance").val(data.d[0].ACCOUNT_BALANCE);
                        $("#PAA_SEQ").val(data.d[0].PAA_SEQ);
                    }
                });
        }

       

        function SaveUpdate() {

            var conf = confirm('Are you sure you want to Reset this Account');
            if (!conf)
                return false;

            $.ajax({
                type: "POST",
                url: "ResetAdvancePatien.aspx/SaveInsert",
                data: '{"PAA_SEQ":"' + $('#PAA_SEQ').val() + '","PF_SEQ":"' + $('#txt_FileNo').val() + '","BALANCE_BEFORE":"' + $('#txtBalance').val() + '","BALANCE_AFTER":"' + $('#ResetAmount').val()+'","TRX_DATE":"' + $('#txtCreationDate').val() +'"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    alert('Save Sucessfully');
                    Clear();
                }
            });
        }
      
       


    </script>

    <input type="hidden" id="PAA_SEQ" />
    <!-- main content -->
    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header id="statusdiv" role="heading">
                                 <asp:Label ID="Label15" runat="server" Text="Reset Voucher"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="row-fluid">
                                            <div class="well span8 dataTables_wrapper form-inline">
                                                <table style="width: 100%">
                                                    <tr>
                                                        <td>
                                                            <div class="control-group">
                                                                <asp:Label ID="Label1" CssClass="control-label" for="input01" runat="server" Text="File No"></asp:Label>
                                                                <div class="controls">
                                                                    <asp:TextBox ID="txt_FileNo"  AutoCompleteType="Disabled" autofocus="" ClientIDMode="Static" runat="server" class="span12 allownumericwithoutdecimal"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                            <div class="control-group">
                                                                <asp:Label ID="Label2" class="control-label" runat="server" Text="English Name "></asp:Label>
                                                                <div class="controls">
                                                                    <asp:TextBox ID="txtname_en" runat="server" ClientIDMode="Static" class="span8" ReadOnly="True"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <div class="control-group">
                                                                <asp:Label ID="Label6" class="control-label" runat="server" Text="Mobile "></asp:Label>
                                                                <div class="controls">
                                                                    <asp:TextBox ID="txtmob1" ClientIDMode="Static" runat="server" class="span8" ReadOnly="True"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                    
                                                    <tr>
                                                        <td>
                                                            <div class="control-group">
                                                                <asp:Label ID="Label5" class="control-label" runat="server" Text="Civil ID "></asp:Label>
                                                                <div class="controls">
                                                                    <asp:TextBox ID="txtclivilid" ClientIDMode="Static" runat="server" class="span8" ReadOnly="True"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </td>
                                                       <td>
                                                            <div class="control-group">
                                                                <asp:Label ID="Label9" class="control-label" runat="server" Text=" Creation Date "></asp:Label>
                                                                <div class="controls">
                                                                    <asp:TextBox ID="txtCreationDate" ClientIDMode="Static" runat="server" class="span8"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        
                                                        <td>
                                                            <div class="control-group">
                                                                <asp:Label ID="Label11" class="control-label" runat="server" Text="Balance" ></asp:Label>
                                                                <div class="controls">
                                                                    <asp:TextBox ID="txtBalance" ClientIDMode="Static" runat="server" class="span8" ReadOnly="True" ></asp:TextBox>
                                                                    <strong>K.D</strong>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        
                                                   <td>
                                                            <div class="control-group">
                                                                <asp:Label ID="Label12" class="control-label" runat="server" Text="Reset Amount "></asp:Label>
                                                                <div class="controls">
                                                                    <asp:TextBox ID="ResetAmount" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" class="span8"></asp:TextBox>
                                                                    <strong>K.D</strong>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        
                                                        
                                                    </tr>
                                                </table>
                                            </div>
                                        </div>
                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <input id="Rest" onclick="SaveUpdate();" class="btn medium btn-primary " value=" Save Reset" type="button" />
                                        </asp:Panel>
                                    </fieldset>
                                </div>
                            </div>
                            <%--<div class="inner-spacer">
                                <table id="dtable" class="table table-bordered table-striped responsive dataTable" aria-describedby="dtable_info">
                                    <thead>
                                        <tr>
                                            <th>Voucher No</th>
                                            <th>Date</th>
                                            <th>Paid Amount</th>
                                            <th>Show Data</th>
                                            <th>Print</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                            </div>--%>
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
