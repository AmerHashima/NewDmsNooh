/// <reference path="http://code.jquery.com/jquery-latest.min.js" />

function AddVars() {
    var res = 0;
    for (var i = 0; i < arguments.length; ++i) {
        var t = parseInt(arguments[i]);
        res = res + t;
    }
    return res;
}

String.prototype.trim = function () {
    return this.replace(/^\s+|\s+$/g, "");
}

function GetQueryStringParams() {
    var t = new Array();
    var ps = window.location.href.split('?');
    if (ps && ps.length > 1) {
        if (ps[1].indexOf("#") > -1)
            ps[1] = ps[1].split("#")[0];
        var all_ps = ps[1].split('&');
        for (var i = 0; i < all_ps.length; ++i) {
            var q = all_ps[i].split("=");
            var temp = new QueryParam();
            temp.Param = q[0];
            if (q.length > 1)
                temp.Value = q[1];
            t.push(temp);
        }
        return t;
    }
    return null;
}

function getQuerystring(key, default_) {

    if (default_ == null) default_ = "";
    key = key.replace(/[\[]/, "\\\[").replace(/[\]]/, "\\\]");
    key = key.toLowerCase();
    var regex = new RegExp("[\\?&]" + key + "=([^&#]*)");
    var qs = regex.exec(window.location.href.toString().toLowerCase());
    if (qs == null)
        return default_;
    else
        return qs[1];
}

function GetMyPageSize() {
    var xScroll, yScroll;
    if (window.innerHeight && window.scrollMaxY) {
        xScroll = window.innerWidth + window.scrollMaxX;
        yScroll = window.innerHeight + window.scrollMaxY;
    } else if (document.body.scrollHeight > document.body.offsetHeight) { // all but Explorer Mac
        xScroll = document.body.scrollWidth;
        yScroll = document.body.scrollHeight;
    } else { // Explorer Mac...would also work in Explorer 6 Strict, Mozilla and Safari
        xScroll = document.body.offsetWidth;
        yScroll = document.body.offsetHeight;
    }
    var windowWidth, windowHeight;
    if (self.innerHeight) {	// all except Explorer
        if (document.documentElement.clientWidth) {
            windowWidth = document.documentElement.clientWidth;
        } else {
            windowWidth = self.innerWidth;
        }
        windowHeight = self.innerHeight;
    } else if (document.documentElement && document.documentElement.clientHeight) { // Explorer 6 Strict Mode
        windowWidth = document.documentElement.clientWidth;
        windowHeight = document.documentElement.clientHeight;
    } else if (document.body) { // other Explorers
        windowWidth = document.body.clientWidth;
        windowHeight = document.body.clientHeight;
    }
    // for small pages with total height less then height of the viewport
    if (yScroll < windowHeight) {
        pageHeight = windowHeight;
    } else {
        pageHeight = yScroll;
    }
    // for small pages with total width less then width of the viewport
    if (xScroll < windowWidth) {
        pageWidth = xScroll;
    } else {
        pageWidth = windowWidth;
    }
    arrayPageSize = new Array(pageWidth, pageHeight, windowWidth, windowHeight);
    return arrayPageSize;
}

function GetMyPageScroll() {
    var xScroll, yScroll;
    if (self.pageYOffset) {
        yScroll = self.pageYOffset;
        xScroll = self.pageXOffset;
    } else if (document.documentElement && document.documentElement.scrollTop) {	 // Explorer 6 Strict
        yScroll = document.documentElement.scrollTop;
        xScroll = document.documentElement.scrollLeft;
    } else if (document.body) {// all other Explorers
        yScroll = document.body.scrollTop;
        xScroll = document.body.scrollLeft;
    }
    arrayPageScroll = new Array(xScroll, yScroll);
    return arrayPageScroll;
}

function RemoveElementFromArray(array, element) {
    for (var i = 0; i < array.length; i++) {
        if (array[i] == element) {
            array.splice(i, 1);
            break;
        }
    }
}

function CheckArrayContainsElement(array, element) {
    var exist = false;
    for (var i = 0; i < array.length; i++) {
        if (array[i] == element) {
            exist = true;
            break;
        }
    }
    return exist;
}

function readCookie(c_name) {
    var cookieValue = "";
    var i, x, y, ARRcookies = document.cookie.split(";");
    for (i = 0; i < ARRcookies.length; i++) {
        x = ARRcookies[i].substr(0, ARRcookies[i].indexOf("="));
        y = ARRcookies[i].substr(ARRcookies[i].indexOf("=") + 1);
        x = x.replace(/^\s+|\s+$/g, "");
        if (x == c_name) {
            cookieValue = unescape(y);
            break;
        }
    }
    return cookieValue;
}

function writeCookie(c_name, value, exdays) {
    var exdate = new Date();
    exdate.setDate(exdate.getDate() + exdays);
    var c_value = escape(value) + ((exdays == null) ? "" : "; expires=" + exdate.toUTCString());
    document.cookie = c_name + "=" + c_value;
}

function numeralsOnly(evt) {
    evt = (evt) ? evt : event;
    var charCode = (evt.charCode) ? evt.charCode : ((evt.keyCode) ? evt.keyCode :
           ((evt.which) ? evt.which : 0));
    if (charCode > 31 && (charCode < 48 || charCode > 57)) {
        alert("هذا الحقل يقبل أرقام فقط");
        return false;
    }
    return true;
}

function CompareDate(date1, date2, formate) {
    var separator;
    var dir;
    if (date1 != '' && date2 != '' && formate != '') {
        if (formate.indexOf('-') != -1)
            separator = '-';
        else if (formate.indexOf('/') != -1)
            separator = '/';
        else if (formate.indexOf('\\') != -1)
            separator = '\\';

        var dateArr = date1.split(separator);
        var l = dateArr.length;
        for (var i = 0; i < l; i++) {
            if (dateArr[i].length == 4) {
                dir = i;
                break;
            }
        }

        var date1Arr = date1.split(separator);
        var date2Arr = date2.split(separator);

        var day1 = parseInt(date1Arr[2].substring(0, 1) == "0" ? date1Arr[2].substring(1) : date1Arr[2]);
        var day2 = parseInt(date2Arr[2].substring(0, 1) == "0" ? date2Arr[2].substring(1) : date2Arr[2]);

        var mon1 = parseInt(date1Arr[1].substring(0, 1) == "0" ? date1Arr[1].substring(1) : date1Arr[1]);
        var mon2 = parseInt(date2Arr[1].substring(0, 1) == "0" ? date2Arr[1].substring(1) : date2Arr[1]);

        if (dir == 0) {
            var dt1 = new Date(parseInt(date1Arr[0]), parseInt(mon1) - 1, parseInt(day1));
            var dt2 = new Date(parseInt(date2Arr[0]), parseInt(mon2) - 1, parseInt(day2));
        } else {
            var dt1 = new Date(parseInt(date1Arr[2]), parseInt(mon1) - 1, parseInt(day1));
            var dt2 = new Date(parseInt(date2Arr[2]), parseInt(mon2) - 1, parseInt(day2));
        }
        if (dt2 > dt1)
            return 1;
        else if (dt2 < dt1)
            return -1;
        else if (dt1 == dt2)
            return 0;
    }
    return false;
}

function GetCurrentLanguage() {
    var lang = getQuerystring("lang") == null ? "en" : getQuerystring("lang");
    return lang;
}

function isNumberKey(evt) {
    var charCode = (evt.which) ? evt.which : event.keyCode
    if (charCode > 31 && (charCode < 48 || charCode > 57)) {
        return false;
    }
    return true;
}

function isNumberKey_(evt) {
    var charCode = (evt.which) ? evt.which : evt.keyCode;
    if (charCode == 110 || charCode == 190 || charCode == 46)
        return true;

    if (charCode > 31 && (charCode < 48 || charCode > 57))
        return false;

    return true;
}

function ConfirmDelete(el) {
    var lang = getQuerystring("lang", null);
    var msg = "";
    var callThis = $(el).attr("href");
    var F = new Function(callThis);
    if (lang == "ar")
        msg = "هل تريدإتمام الحذف ؟";
    else
        msg = "Are you sure that you want to delete?";
    bootbox.confirm(msg, function (result) {
        if (result)
            F();
    });
}


$(document).ready(function () {
    $.fn.datepicker.defaults.format = "dd/mm/yyyy";
    $('.datePicker').datepicker({ format: "dd/mm/yyyy" });
    $('.timePicker').timepicker();
});

function getcurrdate() {
    var currentDate = new Date()
    var day = currentDate.getDate()
    var month = currentDate.getMonth() + 1
    var year = currentDate.getFullYear()
    if (day < 10)
        day = "0" + day;
    if (month < 10)
        month = "0" + month;
    return day + "/" + month + "/" + year;
}


function getcurrdateFprmate() {
    var currentDate = new Date()
    var day = currentDate.getDate()
    var month = currentDate.getMonth() + 1
    var year = currentDate.getFullYear()
    if (day < 10)
        day = "0" + day;
    if (month < 10)
        month = "0" + month;
    return year + "/" + month + "/" + day;
}


//$(document).ready(function () {
  
//    var warn_on_unload = "";
//    $('input:text,input:checkbox,input:radio,textarea,select').one('change', function () {
//        warn_on_unload = "Leaving this page will cause any unsaved data to be lost.";

//        $('input[type=submit],input[type=button],input:text,input:checkbox,input:radio,textarea,select').click(function (e) {
//            warn_on_unload = "";
//        });

//        window.onbeforeunload = function () {
//            if (warn_on_unload != '') {
//                return warn_on_unload;
//            }
//        }
//    });
//});






