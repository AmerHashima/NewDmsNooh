<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="LabCtrl1.ascx.cs" Inherits="NEWDMS.UserControls.LabCtrl1" %>

<script type="text/javascript">
    function SelectLab(code, name_en, price, toReady) {
        if ($('#tdLCode'))
            $('#tdLCode').html(code);

         
        if ($('#tdLName'))
            $('#tdLName').html(name_en);

        if ($('#tdLPrice'))
            $('#tdLPrice').html(price);

        if ($('#tdLTotal'))
            $('#tdLTotal').html(price);

        
        if ($('#tdLFinishDate'))
            $('#tdLFinishDate').html(new Date().addDays(parseInt(toReady)).toString('MM/dd/yyyy hh:mm:ss tt'));
        if ($('#tdLStatus'))
            $('#tdLStatus').html('New');

        if ($('#txtCode'))
            $('#txtCode').val(code);
        if ($('#txtName'))
            $('#txtName').val(name_en);
        if ($('#txtPrice'))
            $('#txtPrice').val(price);
        if ($('#txtTotal'))
            $('#txtTotal').val(price);
        if ($('#txtFDate'))
            $('#txtFDate').val(new Date().addDays(parseInt(toReady)).toString('MM/dd/yyyy dd/MM/yyyy hh:mm:ss tt'));

        if ($('#ddlStatus'))
            $('#ddlStatus').val('1');


        
        //if ($('#PtdNo'))
        //    $('#PtdNo').html(code);

        //if ($('#PtdCode'))
        //    $('#PtdCode').html(code);

        //if ($('#PtdEnName'))
        //    $('#PtdEnName').html(name_en);

        //if ($('#PtdPrice'))
        //    $('#PtdPrice').html(price);

        //if ($('#PtdTotal'))
        //    $('#PtdTotal').html(price);

        //if ($('#PLabID'))
        //    $('#PLabID').val('1050');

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
                            <asp:BoundField DataField="LAB_OPERATION_ID" HeaderText="Code" />
                            <asp:BoundField DataField="LAP_OPERATION_DESC_EN" HeaderText="EnglishDescription " />
                            <asp:BoundField DataField="LAP_OPERATION_FEES" HeaderText="Price " />
                            <asp:BoundField DataField="DAYS" HeaderText="ToReady" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <button class="btn" type="button" onclick='<%# "SelectLab(" + Eval("LAB_OPERATION_ID")+ ", \"" + Eval("LAP_OPERATION_DESC_EN") + "\"," + Eval("LAP_OPERATION_FEES") + ", "+ Eval("DAYS") + ")" %>'
                                        data-dismiss="modal">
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

