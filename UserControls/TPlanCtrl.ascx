<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TPlanCtrl.ascx.cs" Inherits="NEWDMS.UserControls.TPlanCtrl" %>

<script type="text/javascript">
    function SelectTreatment(id, code, TreatName, price, LapOperationPrice , LabID) {
        if ($('#PtdNo'))
            $('#PtdNo').html(id);

        if ($('#PtdCode'))
            $('#PtdCode').html(code);

        if ($('#PtdEnName'))
            $('#PtdEnName').html(TreatName);

        if ($('#PtdPrice'))
            $('#PtdPrice').html(price + LapOperationPrice);

        if ($('#PtdTotal'))
            $('#PtdTotal').html( ( price + LapOperationPrice ) * $("#txtQty").val());

       
        if ($('#PLabID'))
            $('#PLabID').val(LabID);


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
                            <asp:BoundField DataField="LapOperationPrice" HeaderText="Lab Price" />
                            <asp:BoundField DataField="LapOperationName" HeaderText="Lap Operation" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <button class="btn" type="button" onclick='<%# "SelectTreatment(" + Eval("ID") + ", \"" + Eval("Code") + "\",\"" + Eval("name_en") + "\"," + Eval("price") + ","+Eval("LapOperationPrice")  +", " + Eval("LabID") + ", \"" + Eval("LapOperationName") + "\")" %>' data-dismiss="modal">
                                        <i class="icon-thumbs-up"></i>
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
