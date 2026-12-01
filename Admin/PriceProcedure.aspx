<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="PriceProcedure.aspx.cs" Inherits="NEWDMS.Admin.PriceProcedure" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script type="text/javascript">

        $(document).ready(function () {

            InfoInsurComp();

            BringCompID();

            $("#Copy").click(function () {

                if ($('#Copy').is(':checked')) {
                    $("#Copy").prop('checked', true);
                    //alert("hhhhhhhhhhhh");
                } else {
                    $("#Copy").prop('checked', false);
                  //  alert("eeeeee");
                }

            });

        });


        function InfoInsurComp() {
            $.ajax({
                type: "POST",
                url: "PriceProcedure.aspx/InfoInsurComp",
                data: '{"id":"' + getQuerystring('ID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#Category").val(data.d[0].CATEGORY);
                    $("#name_en").val(data.d[0].name_en);
                    $("#name_ar").val(data.d[0].name_ar);

                }
            });
        }



       



        function BringCompID() {
            $.ajax({
                type: "POST",
                url: "PriceProcedure.aspx/BringCompID",
                data: '{"CatID":"' + $("#Category").val() + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    var allids = [];
                    for (var i = 0; i < data.d.length; i++) {

                        allids.push(data.d[i].ID);

                        $("#CatALL").val(allids.join(', '));


                    }

                }
            });

        }

       


        function Treatmentpopup() {
            var w = 900;
            var h = 500;
            var left = Number((screen.width / 2) - (w / 2));
            var tops = Number((screen.height / 2) - (h / 2));
            window.open("Treatmentspopup.aspx?ID=" + getQuerystring('ID') , "V", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=500, top=' + tops + ', left=' + left);
            return false;
        }

    </script>



    <asp:HiddenField ID="CompID" ClientIDMode="Static" runat="server"  />
    <asp:HiddenField ID="CatALL" ClientIDMode="Static" runat="server"  />

    <div class="row-fluid">
        <article class="span12 sortable-grid ui-sortable">
            <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">
                <header role="heading">
                </header>
                <!-- wrap div -->
                <div class="inner-spacer">
                    <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                        <br />

                       
                        <asp:TextBox ID="Category" ClientIDMode="Static" runat="server" class="span3"></asp:TextBox>
                        &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp
                        <asp:CheckBox ID="Copy" runat="server" ClientIDMode="Static" Checked="true" />&nbsp Copy For The Whole Category
                        <br />
                        <asp:TextBox ID="name_en" ClientIDMode="Static" runat="server" class="span3"></asp:TextBox>
                        <asp:TextBox ID="name_ar" ClientIDMode="Static" runat="server" class="span3"></asp:TextBox>


                     

                        <asp:Button OnClientClick="Treatmentpopup();return false;" ID="NewVisit_btn" runat="server" ClientIDMode="Static" Text="Add Treatment"
                            CssClass="btn medium btn-success" />
                        <asp:Button ID="Update" ClientIDMode="Static" runat="server" Text=" Update" class="btn medium btn-primary" OnClick="Update_Click" />
                        <br />
                        <br />
                        <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None" Style="border-top: 1px solid #E7E7E7;"
                            CssClass="table table-bordered table-striped responsive ">
                            <Columns>
                                <asp:BoundField DataField="TREATMENT_ID" HeaderText="Treat ID" />
                                <asp:BoundField DataField="TCODE" HeaderText="Code" />
                                <asp:TemplateField HeaderStyle-Width="300" HeaderText="Name">
                                    <ItemTemplate>
                                        <%# Eval("TreatNameEn") + " <br /> " + Eval("TreatNameAr") %>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField ControlStyle-ForeColor="Red" HeaderText="Insur Price">
                                    <ItemTemplate>
                                        <asp:TextBox ID="INSU_PRICE" runat="server" ClientIDMode="Static" Value='<%# Eval("INSU_PRICE") %>' CssClass="span4 Amount"></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>


                            </Columns>
                        </asp:GridView>

                    </div>

                </div>
            </div>
        </article>

    </div>


</asp:Content>
