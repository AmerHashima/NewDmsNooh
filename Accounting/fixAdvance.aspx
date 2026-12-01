<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="fixAdvance.aspx.cs" Inherits="NEWDMS.Accounting.fixAdvance" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



    <script>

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
                    url: "fixAdvance.aspx/GetpatientsName",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#txt_PatientName").val(data.d[0].name_en);
                        Advancebypatient(fileNo);
                    }
                });
        }


        function Advancebypatient(fileNo) {

            $.ajax(
                {
                    type: "POST",
                    url: "fixAdvance.aspx/Advancebypatient",
                    data: '{"fileNo":"' + fileNo + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#AccountBalance").val(data.d[0].ACCOUNT_BALANCE);
                        $("#txtcreatedate").val(data.d[0].ACCOUNT_CREATION_DATE);


                    }
                });
        }



        function SaveUpdate() {
           
            var conf = confirm('Are you sure you want to Fixed this Account');
            if (!conf)
                return false;

            $.ajax({
                type: "POST",
                url: "fixAdvance.aspx/SaveUpdate",
                data: '{"PFile":"' + $('#txt_FileNo').val() + '","Amount":"' + $("#AccountBalance").val() +'"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    alert('Save Sucessfully');
                    window.close();
                }
            });
        }

    </script>


    <div id="page-content">
        <!-- page header -->
        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Fixed Advance Account"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>File No</label>
                                                <asp:TextBox ID="txt_FileNo" ClientIDMode="Static" autocomplete="off" Style="font-size: 18px;" autofocus="" runat="server" class="allownumericwithoutdecimal"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Patient Name</label>
                                                <asp:TextBox ID="txt_PatientName" runat="server" ClientIDMode="Static" Style="font-size: 18px;width: 400px;"></asp:TextBox>
                                            </div>

                                           
                                          
                                        </div>

                                        <div class="form-row" style="display: flex;">
                                             <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Create Date</label>
                                                <asp:TextBox ID="txtcreatedate" runat="server" ClientIDMode="Static" Style="font-size: 18px; color: chocolate;"></asp:TextBox>
                                            </div>

                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Account Balance</label>
                                                <asp:TextBox ID="AccountBalance" runat="server" ClientIDMode="Static" Style="font-size: 18px;"></asp:TextBox>
                                            </div>
                                            
                                        </div>

                                        


                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <input id="Btn_Pay" onclick="SaveUpdate();" class="btn medium btn-primary " value=" Update" type="button" />
                                          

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
