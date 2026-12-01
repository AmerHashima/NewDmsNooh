function saveDesignation() {
    if (validateForm()) {
        var arName = $("#name_ar").val();
        var enName = $("#name_en").val();
        if (arName == "")
            arName = enName;
        if (enName == "")
            enName = arName;

        var currColor = $("#dropColors").val();
        var currAnnual = $("#txtAnnualLeaveDays").val();
        var currId = $("#HDDID").val();
        var result = $.ajax({
            url: encodeURI('/Handlers/saveDesignation.ashx?arName=' + arName + '&enName=' + enName + '&currColor=' + currColor + '&currAnnual=' + currAnnual + '&currId=' + currId + "&currentMajor=" + getCurrentMajorities()),
            async: false
        }).responseText;
        if (result == "-2") {
            if (GetCurrentLanguage() == "en")
                toastr.success('Select designation first');
            else
                toastr.success('اختر وظيفة أولا');
        }
        else if (result != "-1" && result != "-2") {
            if (GetCurrentLanguage() == "en")
                toastr.success('Saved Successfully');
            else
                toastr.success('تم الحفظ بنجاح');
            $("#HDDID").val(result);
            BindAllDesignations();                      
        }
        else {
            BindAllDesignations();
            GetCurrentLanguage() == "ar" ? toastr.error('حدث خطأ أثناء الحفظ') : toastr.error('Something went wrong');
            $("#HDDID").val("");
        }
    }
    return false;
}

function BindAllDesignations() {
    var currLang = GetCurrentLanguage();
    var result = $.ajax({
        url: encodeURI('/Handlers/BindAllDesignations.ashx?currLang=' + currLang),
        async: false
    }).responseText;
    if (result != "") {
        $("#tbDesigns").html(result);
    }
    else {
        $("#tbDesigns").html("<tr><td colspan='6'>" + currLang == 'ar' ? 'لاتوجد بيانات مسجلة مسبقا' : 'No Data Found' + "</td></tr>");
    }
    
}

function DeleteDesignation(el) {
    var currLang = GetCurrentLanguage();
    var msg = "";
    if (currLang == "ar")
        msg = "هل تريدإتمام الحذف ؟";
    else
        msg = "Are you sure that you want to delete?";
    bootbox.confirm(msg, function (result) {
        if (result) {
            var desId = $(el).attr("data-des_id");
            var result = $.ajax({
                url: encodeURI('/Handlers/DeleteDesignation.ashx?desId=' + desId),
                async: false
            }).responseText;
            if (result == "") {
                if (GetCurrentLanguage() == "en")
                    toastr.success('Deleted Successfully');
                else
                    toastr.success('تم الحذف بنجاح');
            }
            else {
                if (GetCurrentLanguage() == "en")
                    toastr.error(result);
                else
                    toastr.error('لا يمكن الحذف لانها مستخدمة');
            }
            BindAllDesignations();
            ClearData();
        }
    });
}

function ClearData() {
    $("#name_ar").val("");
    $("#name_en").val("");
    $("#dropColors").val("-1");
    $("#txtAnnualLeaveDays").val("");
    $("#HDDID").val("");
    $("#tblMajorities tr:not(:first)").remove();
}

function UpdateDesignation(el) {
    var desId = $(el).attr("data-des_id");
    $("#HDDID").val(desId);
    var currLang = GetCurrentLanguage();
    var result = $.ajax({
        url: encodeURI('/Handlers/UpdateDesignation.ashx?currLang=' + currLang + '&desId=' + desId),
        async: false
    }).responseText;
    if (result != "") {
        debugger;
        var allData = result.split("%^");
        $("#name_ar").val(allData[1]);
        $("#name_en").val(allData[2]);
        $("#dropColors").val(allData[3]);
        $("#txtAnnualLeaveDays").val(allData[4]);
        $("#HDDID").val(allData[0]);
        $("#tblMajorities tr:not(:first)").remove();
        $("#tblMajorities tr:last").after(allData[5]);

        
        if ($("#HDDID").val(desId) != "") {
            $("#SaveMajorities").attr("disabled", false);
        }

    } else { }
}

function addNewRow() {

    if ($("#dropMajorities option").length > 0) {
        var currentSelected = $("#dropMajorities option:selected");

        if ($(currentSelected).attr("data-x") != null)
            return;
        var ind = parseInt($("#tblMajorities tr").length);
        if (GetCurrentLanguage() == "en")
            var appendTxt = "<tr><td class='tdRowCount'>" + ind + "</td><td class='descText' id='" + currentSelected.val() + "'>" + currentSelected.text() + "</td><td><a style='cursor:pointer' onclick='Remove(this,\"" + currentSelected.val() + "\");' class='deletethisrow'>Delete</a></td></tr>";
        else 
            var appendTxt = "<tr><td class='tdRowCount'>" + ind + "</td><td class='descText' id='" + currentSelected.val() + "'>" + currentSelected.text() + "</td><td><a style='cursor:pointer' onclick='Remove(this,\"" + currentSelected.val() + "\");' class='deletethisrow'>حــذف</a></td></tr>";
        $("#tblMajorities tr:last").after(appendTxt);
        $(currentSelected).attr("data-x", "1");
    } else {
        if (GetCurrentLanguage() == "en")
            toastr.error('No Items Selected');
        else
            toastr.error('من فضلك اختر قيمة أولا');
    }
    return false;
}

function Remove(row, id) {
    debugger;
    $(row).parent().parent().remove();
    $("#dropMajorities option[value='" + id + "']").removeAttr("data-x");
}

function getCurrentMajorities() {
    var AllSelectedMajorities = "";
    if ($("#tblMajorities tbody tr").length > 0) {
        $("#tblMajorities tbody tr").each(function () {
            AllSelectedMajorities = AllSelectedMajorities + $(this).find("td.descText").attr("id") + ",";
        });
    }
    return AllSelectedMajorities;
}

function validateForm() {
    var lang = getQuerystring("lang") == null ? "en" : getQuerystring("lang");
    if (lang == "ar" && $("#name_ar").val().trim() == "") {
        toastr.error('من فضلك أدخل قيمة فى الإسم العربي أولا');
        return false;
    }
    if (lang == "en" && $("#name_en").val().trim() == "") {
        toastr.error('Please enter a valid value in english field first');
        return false;
    }
    return true;
}

$(document).ready(function () {
    $('.deletethisrow').click(function () {
        var ind = parseInt($("#tblMajorities tr").length) - 1;
        var currOptionId = $(this).parent().parent().find(".descText").attr("id");
        $("#dropMajorities option[value='" + currOptionId + "']").attr('disabled', '');
        $(this).parent().parent().remove();
        $("#tblMajorities tr").each(function () {
            $(this).find("td.tdRowCount").first().html($(this).index());
        });
    });
});