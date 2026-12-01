<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="DoctorSchedule.aspx.cs" Inherits="NEWDMS.Manager.DoctorSchedule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <script type="text/javascript">
          $(document).ready(function () {

              $(".CheckCerate").hide();

              $("#Open_Create").click(function () {

                  if ($("#select_Doctor").val() == "-1") {

                      alert("You Must Select Doctor First");
                  } else {

                      $(".CheckCerate").show();
                  }


              })

              $("#txt_Date1").datepicker().on('changeDate', function (e) { });
              $("#txt_Date2").datepicker().on('changeDate', function (e) { });
              $("#txt_Date3").datepicker().on('changeDate', function (e) { });
              $("#txt_Date4").datepicker().on('changeDate', function (e) { });
              $("#txt_Date5").datepicker().on('changeDate', function (e) { });
              $("#txt_Date6").datepicker().on('changeDate', function (e) { });
              $("#txt_Date7").datepicker().on('changeDate', function (e) { });
              $("#txt_Date8").datepicker().on('changeDate', function (e) { });
              $("#txt_Date9").datepicker().on('changeDate', function (e) { });
              $("#txt_Date10").datepicker().on('changeDate', function (e) { });
              $("#txt_Date11").datepicker().on('changeDate', function (e) { });
              $("#txt_Date12").datepicker().on('changeDate', function (e) { });
              $("#txt_Date13").datepicker().on('changeDate', function (e) { });
              $("#txt_Date14").datepicker().on('changeDate', function (e) { });
              $("#txt_Date15").datepicker().on('changeDate', function (e) { });
              $("#txt_Date16").datepicker().on('changeDate', function (e) { });
              $("#txt_Date17").datepicker().on('changeDate', function (e) { });
              $("#txt_Date18").datepicker().on('changeDate', function (e) { });
              $("#txt_Date19").datepicker().on('changeDate', function (e) { });
              $("#txt_Date20").datepicker().on('changeDate', function (e) { });
              $("#txt_Date21").datepicker().on('changeDate', function (e) { });
              $("#txt_Date22").datepicker().on('changeDate', function (e) { });
              $("#txt_Date23").datepicker().on('changeDate', function (e) { });
              $("#txt_Date24").datepicker().on('changeDate', function (e) { });
              $("#txt_Date25").datepicker().on('changeDate', function (e) { });
              $("#txt_Date26").datepicker().on('changeDate', function (e) { });
              $("#txt_Date27").datepicker().on('changeDate', function (e) { });
              $("#txt_Date28").datepicker().on('changeDate', function (e) { });
              $("#txt_Date29").datepicker().on('changeDate', function (e) { });
              $("#txt_Date30").datepicker().on('changeDate', function (e) { });




          });



          function ModifySchedule() {
              var w = 1200;
              var h = 750;
              var left = Number((screen.width / 2) - (w / 2));
              var tops = Number((screen.height / 2) - (h / 2));
              window.open("ModifyS_chedule.aspx?DocID=" + $("#select_Doctor").val(), "AS", 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + w + ', height=660, top=' + tops + ', left=' + left);
           }
      </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  

    <style>
        input.span2, textarea.span2, .uneditable-input.span2 {
            font-size: 15px;
            font-weight: bold;
        }

        #Time_From1, #Time_From2, #Time_From3, #Time_From4, #Time_From5, #Time_From6, #Time_From7, #Time_From8, #Time_From9, #Time_From10, #Time_From11, #Time_From12, #Time_From13, #Time_From14, #Time_From15, #Time_From16, #Time_From17, #Time_From18, #Time_From19, #Time_From20, #Time_From21, #Time_From22, #Time_From23, #Time_From24, #Time_From25, #Time_From26, #Time_From27, #Time_From28, #Time_From29, #Time_From30 {
            color: red
        }

        #Time_To1, #Time_To2, #Time_To3, #Time_To4, #Time_To5, #Time_To6, #Time_To7, #Time_To8, #Time_To9, #Time_To10, #Time_To11, #Time_To12, #Time_To13, #Time_To14, #Time_To15, #Time_To16, #Time_To17, #Time_To18, #Time_To19, #Time_To20, #Time_To21, #Time_To22, #Time_To23, #Time_To24, #Time_To25, #Time_To26, #Time_To27, #Time_To28, #Time_To29, #Time_To30 {
            color: green
        }
    </style>

    <!-- main content -->
    <div id="page-content">
        <!-- page header -->

        <div class="fluid-container">

            <section id="widget-grid" class="">
                <div class="row-fluid">
                    <article class="span12">
                        <div class="jarviswidget jarviswidget-sortable" id="widget-id-3" role="widget">
                            <header role="heading">
                                <asp:Label ID="Label8" runat="server" Text="Doctor schedule"></asp:Label>
                            </header>
                            <!-- wrap div -->

                            <div>
                                <div class="inner-spacer">
                                    <fieldset>

                                        <div class="control-group">
                                            Choose Doctor Name 
                                             <asp:DropDownList ID="select_Doctor" ClientIDMode="Static" CssClass="span3" runat="server" Style="font-size: 17px; font-weight: bold; color: #2d2dff; margin-left: 0;">
                                             </asp:DropDownList>
                                            
                                             <button id="Open_Create" class="btn btn-inverse" style="margin-top: -10px; font-weight: bold; width: 140px; font-size: 14px;">
                                               Create Schedule
                                            </button>

                                            <button class="btn btn-warning" onclick="ModifySchedule();return false;" style="margin-top: -10px; font-weight: bold; width: 140px; font-size: 14px;">
                                                Modify Schedule
                                            </button>
                                             

                                        </div>


                                        <hr />
                                        <br />
                                        <div class="CheckCerate">

                                            <div class="control-group">
                                                <span>01</span>
                                                <asp:TextBox ID="txt_Date1" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From1" TextMode="Time" AutoCompleteType="Disabled" required="required" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To1" TextMode="Time" AutoCompleteType="Disabled" required="required" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From1" TextMode="Time" AutoCompleteType="Disabled"  runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To1" TextMode="Time" AutoCompleteType="Disabled"  runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>

                                            <div class="control-group">
                                                <span>02</span>
                                                <asp:TextBox ID="txt_Date2"  AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From2" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To2" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From2" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To2" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>03</span>
                                                <asp:TextBox ID="txt_Date3"  AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From3" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To3" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From3" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To3" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>04</span>
                                                <asp:TextBox ID="txt_Date4"  AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From4" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To4" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From4" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To4" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>05</span>
                                                <asp:TextBox ID="txt_Date5" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From5" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To5" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From5" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To5" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>06</span>
                                                <asp:TextBox ID="txt_Date6"  AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From6" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To6" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From6" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To6" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>07</span>
                                                <asp:TextBox ID="txt_Date7" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From7" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To7" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From7" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To7" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>08</span>
                                                <asp:TextBox ID="txt_Date8" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From8" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To8" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From8" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To8" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>09</span>
                                                <asp:TextBox ID="txt_Date9" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From9" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To9" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From9" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To9" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>10</span>
                                                <asp:TextBox ID="txt_Date10" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From10" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To10" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From10" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To10" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>11</span>
                                                <asp:TextBox ID="txt_Date11" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From11" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To11" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From11" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To11" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>12</span>
                                                <asp:TextBox ID="txt_Date12" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From12" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To12" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From12" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To12" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>13</span>
                                                <asp:TextBox ID="txt_Date13" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From13" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To13" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From13" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To13" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>


                                            </div>
                                            <div class="control-group">
                                                <span>14</span>
                                                <asp:TextBox ID="txt_Date14" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From14" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To14" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From14" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To14" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>15</span>
                                                <asp:TextBox ID="txt_Date15" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From15" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To15" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From15" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To15"  TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>16</span>
                                                <asp:TextBox ID="txt_Date16" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From16" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To16" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From16" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To16" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>17</span>
                                                <asp:TextBox ID="txt_Date17" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From17" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To17" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From17" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To17" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>18</span>
                                                <asp:TextBox ID="txt_Date18" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From18" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To18" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From18" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To18" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>19</span>
                                                <asp:TextBox ID="txt_Date19" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From19" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To19" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From19" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To19" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>20</span>
                                                <asp:TextBox ID="txt_Date20" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From20" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To20" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From20" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To20" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>21</span>
                                                <asp:TextBox ID="txt_Date21" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From21" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To21" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From21" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To21" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>22</span>
                                                <asp:TextBox ID="txt_Date22" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From22" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To22" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From22" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To22" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>23</span>
                                                <asp:TextBox ID="txt_Date23" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From23" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To23" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From23" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To23" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>24</span>
                                                <asp:TextBox ID="txt_Date24" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From24" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To24" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From24" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To24" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>25</span>
                                                <asp:TextBox ID="txt_Date25" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From25" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To25" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From25" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To25" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>26</span>
                                                <asp:TextBox ID="txt_Date26" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From26" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To26" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From26" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To26" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>


                                            </div>
                                            <div class="control-group">
                                                <span>27</span>
                                                <asp:TextBox ID="txt_Date27" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From27" TextMode="Time" AutoCompleteType="Disabled"  runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To27" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From27" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To27" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>28</span>
                                                <asp:TextBox ID="txt_Date28" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From28" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To28" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From28" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To28" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                            </div>
                                            <div class="control-group">
                                                <span>29</span>
                                                <asp:TextBox ID="txt_Date29" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From29" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To29" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From29" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To29" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>
                                            </div>
                                            <div class="control-group">
                                                <span>30</span>
                                                <asp:TextBox ID="txt_Date30" AutoCompleteType="Disabled" ClientIDMode="Static" runat="server"  class="span2 " placeholder="Date"></asp:TextBox>
                                                <asp:TextBox ID="Time_From30" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Time_To30" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>

                                                <asp:TextBox ID="Shift2Time_From30" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time From"></asp:TextBox>
                                                <asp:TextBox ID="Shift2Time_To30" TextMode="Time" AutoCompleteType="Disabled" runat="server" ClientIDMode="Static" class="span2" placeholder="Time To"></asp:TextBox>


                                            </div>

                                        </div>



                                        <asp:Panel ID="FunPan" runat="server" CssClass="form-actions">

                                           
                                            <asp:Button ToolTip="4" ID="SaveSchedule" ClientIDMode="Static" runat="server" Text=" Save " class="btn btn-success medium"
                                                OnClick="SaveSchedule_Click" />
                                            <asp:HyperLink ID="HyperLink38" runat="server" NavigateUrl="~/Manager/ManagerModel.aspx">
                                                <input class="btn btn-inverse" value="Back" style="width: 50px;" />
                                            </asp:HyperLink>


                                            <asp:HiddenField ID="HDDID" ClientIDMode="Static" runat="server" />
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
