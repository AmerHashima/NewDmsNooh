<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TreatmentCtrlFavorit.ascx.cs" Inherits="NEWDMS.UserControls.TreatmentCtrlFavorit" %>



<script type="text/javascript">
    function SelectTreatment(id, code, TreatName, price, labID, labName) {
        var aa_labID = labID == null ? '-1' : labID;
        var bb_labName = labName == null ? '-1' : labName;
        if (labID != -1) {
            // var aa_labID = labID == null ? '-1' : labID;
            // var bb_labName = labName == null ? '-1' : labName;
            Check_Lab_Relate_To_Treadtment(id, code, TreatName, price, aa_labID, bb_labName);
        } else {
            if ($('#tdNo'))
                $('#tdNo').html(id);

            if ($('#tdCode'))
                $('#tdCode').html(code);

            if ($('#tdEnName'))
                $('#tdEnName').html(TreatName);

            if ($('#tdPrice'))
                $('#tdPrice').html(price);

            if ($('#tdTotal'))
                $('#tdTotal').html(price);
        }




    }



    function Check_Lab_Relate_To_Treadtment(id, code, TreatName, price, labID, labName) {
        if (labID == -1) {
            if ($('#tdNo'))
                $('#tdNo').html(id);

            if ($('#tdCode'))
                $('#tdCode').html(code);

            if ($('#tdEnName'))
                $('#tdEnName').html(TreatName);

            if ($('#tdPrice'))
                $('#tdPrice').html(price);

            if ($('#tdTotal'))
                $('#tdTotal').html(price);
        }
        else {
            $.ajax({
                type: "POST",
                url: "Consultation_Popup.aspx/Check_Lab_Relate_To_Treadtment",
                data: '{"Lab":"' + labID + '" ,"FileNo":"' + GetParameterByName("FileNo") + '"}',
                contentType: "application/json",
                dataType: "json",
                async: false,
                success: function (data) {

                    if (data.d != "[object Object]") {
                        toastr.error('You can not choose this treatment <span style="color:black;background: antiquewhite;font-weight: bold;">' + labName + '</span> because there is pre-lab requeset has to be requested ', 'Error!');
                        return;

                    } else if (data.d[0].REQUESTSTATUS != "READY") {
                        toastr.error('You can not choose this treatment <span style="color:black;background: antiquewhite;font-weight: bold;">' + labName + '</span> because there is pre-lab requeset has to be requested and to be <span style="color:black;background: antiquewhite;font-weight: bold;"> READY</span> before you be able to use this treatment', 'Error!');
                        return;

                        //} else if (labID != -1 && data.d[0].REQUESTSTATUS != "READY") {
                        //    toastr.error('You can not choose this treatment <span style="color:black;background: antiquewhite;font-weight: bold;">' + labName + '</span> because there is pre-lab requeset has to be requested and to be <span style="color:black;background: antiquewhite;font-weight: bold;"> READY</span> before you be able to use this treatment', 'Error!');
                        //    return;
                    } else {

                        if ($('#tdNo'))
                            $('#tdNo').html(id);

                        if ($('#tdCode'))
                            $('#tdCode').html(code);

                        if ($('#txtQty'))
                            $('#txtQty').val(data.d[0].QTY);
                            $('#txtQty').attr("disabled",true);

                        if ($('#tdEnName'))
                            $('#tdEnName').html(TreatName);


                        if ($('#tdPrice'))
                            $('#tdPrice').html(price);

                        if ($('#tdTotal'))
                            $('#tdTotal').html(price);

                        $('#LAbRequestNo').val(data.d[0].REQUESTNO);
                    }

                }
            });

        }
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
                            <asp:BoundField DataField="TREATMENT_ID" HeaderText="No" />
                            <asp:BoundField DataField="TREATMENT_CODE" HeaderText="Code" />
                            <asp:BoundField DataField="TREATMENT_DESC_ENG" HeaderText="English Description" />
                            <asp:BoundField DataField="TREATMENT_PRICE" HeaderText="Price" />
                            <asp:BoundField DataField="Lab" HeaderText="Lap Operation" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <button class="btn" type="button" onclick='<%# "SelectTreatment(" + Eval("TREATMENT_ID") + ", \"" + Eval("TREATMENT_CODE") + "\",\"" + Eval("TREATMENT_DESC_ENG") + "\"," + Eval("TREATMENT_PRICE") + ", " + Eval("LAB_OPERATION_ID") + ", \"" + Eval("Lab") + "\")" %>' data-dismiss="modal">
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