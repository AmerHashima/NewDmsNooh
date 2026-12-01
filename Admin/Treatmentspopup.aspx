<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="Treatmentspopup.aspx.cs" Inherits="NEWDMS.Admin.Treatmentspopup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script>
        $(document).ready(function () {
            InfoInsurComp();
            BringCompID();

        });

        function SelectTreatment(id, CodeNo, InsuPrice) {
            $.ajax({
                type: "POST",
                url: "Treatmentspopup.aspx/AddTreatmenttoInsurance",
                data: '{"TreatID" : "' + id + '","CodeNo" : "' + CodeNo + '","InsuPrice" : "' + InsuPrice + '","CatALL":"' + $("#CatALL").val()+'"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    toastr.success('Item saved successfully', 'Success');
                   
                }
            });

        }


        function InfoInsurComp() {
            $.ajax({
                type: "POST",
                url: "Treatmentspopup.aspx/InfoInsurComp",
                data: '{"id":"' + getQuerystring('ID') + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#Category").val(data.d[0].CATEGORY);
                }
            });
        }


        function BringCompID() {
            $.ajax({
                type: "POST",
                url: "Treatmentspopup.aspx/BringCompID",
                data: '{"CatID":"' + $("#Category").val()+ '"}',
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
    </script>
    <asp:HiddenField ID="CatALL" ClientIDMode="Static" runat="server"  />
    <div id="page-content">
        <!-- page header -->

        <div class="fluid-container">

            <section id="widget-grid" class="">

                <div class="row-fluid">
                    <article class="span12 sortable-grid ui-sortable">
                        <div class="jarviswidget jarviswidget-sortable">
                            <header role="heading">
                                 <asp:TextBox ID="Category" ClientIDMode="Static" runat="server" class="span3"></asp:TextBox>
                            </header>
                            <!-- wrap div -->
                            <div class="inner-spacer">
                                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                                    <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                                        CssClass="table table-bordered table-striped responsive dtable">
                                        <Columns>
                                            
                                            <asp:BoundField HeaderStyle-Width="30" DataField="ID" HeaderText=" TreatID" />
                                            <asp:BoundField HeaderStyle-Width="30" DataField="CodeNo" HeaderText="Code" />
                                            <%--  <asp:BoundField DataField="Cat" HeaderText="Cate" />--%>
                                            <asp:TemplateField HeaderStyle-Width="300" HeaderText="Name">
                                                <ItemTemplate>
                                                    <%# Eval("EnName") + " / " + Eval("ArName") %>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField HeaderStyle-Width="30" DataField="Price" HeaderText="Price" />
                                            <asp:BoundField HeaderStyle-Width="30" DataField="InsuPrice" HeaderText="Insu Price" />
                                            <asp:BoundField HeaderStyle-Width="30" DataField="IS_ACTIVE" HeaderText="Status" />

                                            <asp:TemplateField HeaderStyle-Width="30" HeaderText="Action">
                                                <ItemTemplate>
                                                    <button class="btn btn-success" type="button" onclick='<%# "SelectTreatment(" + Eval("ID") + "," + Eval("ID") + "," + Eval("InsuPrice") + ")" %>' data-dismiss="modal">
                                                        <i class="icon-ok"></i>
                                                    </button>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>
                    </article>
                </div>

            </section>
        </div>
    </div>


</asp:Content>
