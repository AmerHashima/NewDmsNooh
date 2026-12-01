<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Recharges_cashire.aspx.cs" Inherits="NEWDMS.Billing.Recharges_cashire" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script>

        $(document).ready(function () {
            Advancebypatient();

            $("#txtCurrentBalance").val(GetParameterByName('Balance'));



            document.getElementById('txtRechargeAmount').addEventListener('keyup', function () {

                var primaryincome = $("#txtCurrentBalance").val();
                var otherincome = $("#txtRechargeAmount").val();
                var totalincome = parseFloat(primaryincome) + parseFloat(otherincome);

                document.getElementById('txtnewbalance').value = totalincome;


            });

        });


        function Advancebypatient() {
            $.ajax(
                {
                    type: "POST",
                    url: "Recharges_cashire.aspx/Advancebypatient",
                    data: '{"fileNo":"' + GetParameterByName('FileNo') + '"}',
                    contentType: "application/json",
                    dataType: "json",
                    async: false,
                    success: function (data) {
                        $("#AccountValue").val(data.d[0].ACCOUNT_BASE);
                        $("#ACCOUNTNo").val(data.d[0].ACCOUNT_No);


                    }
                });
        }



        function InsertRechargecashier() {
            if ($("#txtRechargeAmount").val() != "") {
                $.ajax(
                    {
                        type: "POST",
                        url: "Recharges_cashire.aspx/InsertRechargecashier",
                        data: '{"FileNo":"' + GetParameterByName('FileNo') + '","AccountValue":"' + $("#AccountValue").val() + '","RechargeAmount":"' + $("#txtRechargeAmount").val() + '","ACCOUNTNo":"' + $("#ACCOUNTNo").val() + '","LastBalance":"' + $("#txtCurrentBalance").val() + '","branchID":"' + GetParameterByName('branchID')+'"}',
                        contentType: "application/json",
                        dataType: "json",
                        async: false,
                        success: function (data) {
                            alert("Saved Sucessfully");
                            Advancebypatient($("#txt_FileNo").val());
                            $("#AccountValue").attr("ReadOnly", true);
                            $("#Save").attr("disabled", true);

                            opener.opener.GetpatientsName(GetParameterByName('FileNo'));
                            window.close();
                           

                        }
                    });
            } else {
                alert("You Must put Recharge Amount ?");
            }


        }

       
    </script>


    <br />
      <div id="page-content">
        <!-- page header -->
      <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header role="heading">
                                 <asp:Label ID="Label4" runat="server" Text="Recharge"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer">
                                    <fieldset>
                                        <div class="control-group">
                                            <asp:Label ID="Label10" class="control-label" runat="server" Text="Current Balance"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtCurrentBalance" ClientIDMode="Static" runat="server" class="span6" Enabled="False"></asp:TextBox>
                                                <strong>K.D</strong>
                                            </div>
                                            <asp:Label ID="Label1" class="control-label" runat="server" Text="Recharge Info"></asp:Label>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label12" class="control-label" runat="server" Text="Recharge Amount"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtRechargeAmount" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server" class="span6"></asp:TextBox>
                                                <strong>K.D</strong>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <asp:Label ID="Label11" class="control-label" runat="server" Text="New Balance"></asp:Label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtnewbalance" ClientIDMode="Static" runat="server" class="span6" Enabled="False"></asp:TextBox>
                                                <strong>K.D</strong>
                                            </div>
                                        </div>
                                        <div class="form-actions">
                                            <input id="btnsaves"    onclick="InsertRechargecashier();"  class="btn medium btn-danger" value="Save" type="button" />
                                            <input id="Btn_Deletes" onclick="Delete();"  class="btn medium btn-danger" value="Delete" type="button" />
                                            <input id="Btn_Cancel"  onclick="window.close();"  class="btn medium btn-danger" value="Exit "type="button" />
                                            <asp:HiddenField ID="AccountValue" ClientIDMode="Static" runat="server" />
                                            <asp:HiddenField ID="ACCOUNTNo" ClientIDMode="Static" runat="server" />
                                        </div>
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
