<%@ Page Title="" Language="C#" MasterPageFile="~/PoPUP.Master" AutoEventWireup="true" CodeBehind="choosetreat.aspx.cs" Inherits="NEWDMS.Doctors.choosetreat" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script type="text/javascript">
        function SelectTreatment(id) {
            $.ajax({
                type: "POST",
                url: "choosetreat.aspx/AddTreatmentFav",
                data: '{"TreatID" : "' + id + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {
                    opener.GetFAVORITTREATMENT();

                }
            });

        }

    </script>


    <div class="row-fluid">
    <article class="span12 sortable-grid ui-sortable">
        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3">

            <div class="inner-spacer">
                <div id="dtable_wrapper" class="dataTables_wrapper form-inline" role="grid">
                    <asp:GridView ID="allGridView" runat="server" AutoGenerateColumns="False" GridLines="None"
                        CssClass="table table-bordered table-striped responsive dtable">
                        <Columns>
                            <asp:BoundField DataField="ID" HeaderText="No" />
                            <asp:BoundField DataField="Code" HeaderText="Code" />
                            <asp:BoundField DataField="name_en" HeaderText="English Description" />
                            <asp:BoundField DataField="price" HeaderText="Price" />
                            <asp:BoundField DataField="LapOperationName" HeaderText="Lap Operation" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <button class="btn" type="button" onclick='<%# "SelectTreatment(" + Eval("ID") + ")" %>' data-dismiss="modal">
                                        <i class="cus-star-2"></i>
                                    </button>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
            <!-- end wrap div -->
        </div>
    </article>
</div>
</asp:Content>
