<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="FinishLab.aspx.cs" Inherits="NEWDMS.Accounting.FinishLab" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        $(document).ready(function () {



            $('#RequestNo').bind("keydown", function (e) {
                if (e.which == 13) {
                    e.preventDefault();
                    LoadLabRequest();
                    return false;
                }
            });

        });



        function LoadLabRequest() {
            $.ajax({
                type: "POST",
                url: "FinishLab.aspx/LoadLabRequest",
                data: '{"RequestNo":"' + $("#RequestNo").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    $("#DropDownStatus").val(data.d[0].REQUESTSTATUS);
                    $("#UpdateDate").val(data.d[0].DEAD_DATE);
                    $("#UpdateBy").val('<%=Session["Uname"]%>');

                }
            });
        }



        function SaveUpdate() {

            $.ajax({
                type: "POST",
                url: "FinishLab.aspx/SaveUpdate",
                data: '{"RequestNo":"' + $("#RequestNo").val() +'","Status":"' + $("#DropDownStatus").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    alert('Save Sucessfully');
                   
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
                                <asp:Label ID="Label8" runat="server" Text="FINISH LAB"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="form-row" style="display: flex;">
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Request No</label>
                                                <asp:TextBox ID="RequestNo" ClientIDMode="Static" autocomplete="off" Style="font-size: 18px;" autofocus="" runat="server" class="allownumericwithoutdecimal"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Lab Status</label>
                                                <asp:DropDownList ID="DropDownStatus" ClientIDMode="Static" Style="font-size: 18px;" runat="server">
                                                    <asp:ListItem Text="" Value=""></asp:ListItem>
                                                    <asp:ListItem Text="NEW" Value="N"></asp:ListItem>
                                                    <asp:ListItem Text="READY" Value="R"></asp:ListItem>
                                                    <asp:ListItem Text="In-Process" Value="P"></asp:ListItem>
                                                    <asp:ListItem Text="Try" Value="T"></asp:ListItem>
                                                    <asp:ListItem Text="After Try" Value="A"></asp:ListItem>
                                                    <asp:ListItem Text="FINISH" Value="F"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>

                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Update By</label>
                                                <asp:TextBox ID="UpdateBy" runat="server" ClientIDMode="Static" Style="font-size: 18px; color: chocolate;"></asp:TextBox>
                                            </div>
                                            <div class="form-group col-md-6" style="padding: 3px">
                                                <label>Date</label>
                                                <asp:TextBox ID="UpdateDate" runat="server" ClientIDMode="Static" Style="font-size: 18px; color: chocolate;"></asp:TextBox>
                                            </div>
                                        </div>



                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">
                                            <input id="Btn_Pay" onclick="SaveUpdate();" class="btn medium btn-primary " value=" Save" type="button" />
                                            <input id="Btn_Cancel" onclick="window.close();" class="btn btn-inverse" value=" Back" type="button" />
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
