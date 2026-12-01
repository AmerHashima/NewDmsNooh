var pages_count, fun_to_call, position_id, pagerName, themeColor;

var Pager = {
    options: function (count, fun, poisition, name, theme) {
        pages_count = count;
        fun_to_call = fun;
        position_id = poisition;
        pagerName = name;
        themeColor = theme;
        Pager.init();
    },

    init: function () {
        var PagerHTML = '<div id="' + pagerName + '" class="pagination ' + themeColor + '">';
        PagerHTML += '<a id="' + pagerName + '_pre" class="disabled">سابق</a>';
        for (var page = 0; page < pages_count; page++) {
            PagerHTML += "<a id='" + pagerName + "_pg" + page + "' onclick=\"" + fun_to_call + "(" + page + ");Pager.upateNxtPrv(" + page + ");\">" + parseInt(page + 1) + "</a>";
        }
        PagerHTML += "<a id='" + pagerName + "_nxt' onclick=\"" + fun_to_call + "(1);Pager.upateNxtPrv(1);\">تالى</a>";
        PagerHTML += '</div>';
        document.getElementById(position_id).innerHTML = PagerHTML;
               
        $("#" + pagerName + "_pg0").addClass('current');
    },
    upateNxtPrv: function (currentPage) {       
        // update CSS
        var pager_ids = '#' + pagerName + ' > a';
        $(pager_ids).each(function () {
            $(this).removeClass('current');
        });

        var currentPager_id = '#' + pagerName + '_pg' + currentPage;
        $(currentPager_id).addClass('current');

        // Update Next Previous Btns
        if (currentPage != 0) {
            $('#' + pagerName + '_pre').removeClass('disabled');
            var clickhtml = fun_to_call + "(" + (parseInt(currentPage) - 1) + ");Pager.upateNxtPrv(" + (parseInt(currentPage) - 1) + ",'" + pagerName + "'," + pages_count + ",'" + fun_to_call + "');";
            document.getElementById(pagerName + '_pre').setAttribute('onclick', clickhtml);
        }
        else {
            $('#' + pagerName + '_pre').removeAttr('onclick');
            $('#' + pagerName + '_pre').addClass('disabled');
        }

        if (currentPage != parseInt(pages_count - 1)) {
            $('#' + pagerName + '_nxt').removeClass('disabled');
            var clickhtml = fun_to_call + "(" + (parseInt(currentPage) + 1) + ");Pager.upateNxtPrv(" + (parseInt(currentPage) + 1) + ",'" + pagerName + "'," + pages_count + ",'" + fun_to_call + "');";
            document.getElementById(pagerName + '_nxt').setAttribute('onclick', clickhtml);
        }
        else {
            $('#' + pagerName + '_nxt').removeAttr('onclick');
            $('#' + pagerName + '_nxt').addClass('disabled');
        }
    }
}