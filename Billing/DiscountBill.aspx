<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="DiscountBill.aspx.cs" Inherits="NEWDMS.Billing.DiscountBill" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <script>

        $(document).ready(function () {
            $('#Dis').keyup(function () {
                $("#DisKD").attr("readonly", true);
            });

            $('#DisKD').keyup(function () {
                $("#Dis").attr("readonly", true);
            });
            

            $(".btnsaves").click(function () {

                if ($("#Dis").val() > 100 || $("#Dis").val() < 0) {
                    alert("Discount should be less 100% ");
                    return false;
                }


                if ($("#Dis").val() != "0") {
                    UpdatebillDiscount();
                    opener.GetTreatmentBillById(GetParameterByName('ID'));
                    window.close();
                } else {
                    UpdateKDDiscount();
                    opener.GetTreatmentBillById(GetParameterByName('ID'));
                    window.close();
                }

                
              



            });

            //$(".loginButton").click(function () {
            //    if ($("#usernameTextBox").val() == $("#Hidname").val() && $("#passwordTextBox").val() == $("#HidPass").val()) {
            //        $(".openDiscount").slideDown("show");
            //        $(".Save").show();
            //        $("#ContentPlaceHolder1_Login").hide();

            //    } else {
            //        alert("Mybe Have Wrong Username OR Password");
                    
            //    }
            //});

        });



        function UpdatebillDiscount() {
            $.ajax({
                type: "POST",
                url: "DiscountBill.aspx/UpdateDiscount",
                data: '{"BILLNO":"' + GetParameterByName('ID') + '","Discount":"' + $("#Dis").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });
        }


         function UpdateKDDiscount() {

             var DisKD = $("#DisKD").val() / GetParameterByName('Amount') * 100 ;

             

            $.ajax({
                type: "POST",
                url: "DiscountBill.aspx/UpdateKDDiscount",
                data: '{"BILLNO":"' + GetParameterByName('ID') + '","KDDiscount":"' + DisKD + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                }
            });
        }


     </script>

    <style type="text/css">
        /*.openDiscount {
            display: none;
        }
        .Save {
         display: none;
        }*/
   </style>
    <br /><br />
   <%-- <input type="hidden" id="Hidname" value="<%=Session["Uname"]%>" />
    <input type="hidden" id="HidPass" value="<%=Session["pass"]%>" />--%>
    <div id="page-content" style="margin-top:0px">
        <!-- page header -->
        <div class="fluid-container">
            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                            <header id="myheader" role="heading">
                                <asp:Label ID="Label4" runat="server" Text="Discount"></asp:Label>
                            </header>
                            <!-- wrap div -->
                            <div>
                                <div class="inner-spacer" style="background: blanchedalmond;">
                                   <%-- <div class="control-group">
                                        <asp:TextBox ID="usernameTextBox" CssClass="input-block-level" placeholder="Username" onkeyup="this.value = this.value.toUpperCase();"
                                            required="required" runat="server"  AutoCompleteType="Disabled" ClientIDMode="Static"></asp:TextBox>
                                    </div>
                                    <div class="control-group">
                                        <asp:TextBox ID="passwordTextBox" CssClass="input-block-level" placeholder="Password"
                                            required="required" TextMode="Password" runat="server" ClientIDMode="Static"></asp:TextBox>
                                    </div>--%>


                                    <div class="control-group openDiscount" >
                                        <input type="text" name="discount" autocomplete="off" id="Dis" value="0"  style="font-size:15px" />&nbsp;&nbsp; <font style="color: red">%</font>
                                        <br /><br />
                                        <input type="text" name="DisKD" id="DisKD" autocomplete="off" value="0" style="font-size:15px" />&nbsp;&nbsp; <font style="color: red">K.D</font>

                                    </div>

                                    <div class="control-group no-border">
                                        <div style="text-align: right;">
                                            <%--<asp:Button ID="loginButton" ClientIDMode="Static" CssClass="btn btn-primary" runat="server" Text="Login" OnClick="loginButton_Click" />--%>
                                          <%--  <input runat="server" class="btn medium btn-primary loginButton" id="Login" value="Login" type="button" />--%>
                                            <input runat="server" class="btn medium btn-danger btnsaves Save" value="save" type="button" />
                                        </div>
                                    </div>


                                </div>
                            </div>
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>
</asp:Content>
