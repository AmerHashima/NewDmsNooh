<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="NEWDMS.Login" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> Tijan Dental Center</title>
    <link rel="stylesheet" href="css/font.css" />
    <link href="css/bayanno.css" media="screen" rel="stylesheet" type="text/css" />
    
    <script>window.jQuery || document.write('<script src="js/libs/jquery.min.js"><\/script>')</script>
   
    <script type="text/javascript">
        $(document).ready(function () {
          //  $('#usernameTextBox').change(function () { GetUserBranch(); });

            $('#usernameTextBox').on("change blur", function () {
                GetUserBranch();
            })
        });
        
        function SaveBranch() {
            var t = $("#select_Branch option");
            if (t.length >= 1) {
                var x = $("#select_Branch option:selected").val();
                $("#hidBranch").val(x);
            }
            else {
                $("#hidBranch").val("");
                alert("select branch first");
                return false;
            }
        }
        function GetUserBranch() {
            //debugger;
            $.ajax(
                       {
                           type: "POST",
                           url: "Login.aspx/GetUserBranch",
                           data: '{"username":"' + $("#usernameTextBox").val() + '"}',
                           contentType: "application/json",
                           dataType: "json",
                           async: false,
                           success: function (data) {
                               $("#select_Branch").empty();
                               if (data.d != '') {
                                   $("#select_Branch").append("<option value=" + data.d.BranchID + ">" + data.d.BranchName + " </option>");
                               }
                           }
                       });
        }
    </script>
</head>
<body >
    <div class="container">
        <div class="span4 offset4">
            <div class="padded">
                <br /><br />

                <img src="img/tijan_login.png" style="height:170px;text-align:center;" />
               
                <div class="login box" style="margin-top: 10px;">
                    <div class="box-header">
                        <span  style="text-align:center;display: block;
    padding: 10px;
    font-size: 12px;
    font-weight: 600;">login - Tijan Dental Center</span>
                    </div>
                    <div class="box-content padded">
                        <i class="m-icon-swapright m-icon-white"></i>
                        <form id="form1" runat="server" class="separate-sections">
                        
                            <div class="input-prepend">
                                <span class="add-on"><img src="img/UserLog.png" width="20" height="20" /></span>
                                <asp:TextBox ID="usernameTextBox" CssClass="input-block-level" placeholder="Username" onkeyup="this.value = this.value.toUpperCase();"
                                required="required" runat="server" autofocus="" AutoCompleteType="Disabled" ClientIDMode="Static"></asp:TextBox>
                            </div>

                            <div class="input-prepend">
                                <span class="add-on"><img src="img/keys-512.png" width="20" height="20" /></span>
                                <asp:TextBox ID="passwordTextBox" CssClass="input-block-level" placeholder="Password" 
                                required="required" TextMode="Password" runat="server" ClientIDMode="Static"></asp:TextBox>
                            </div>


                            <div>
                            <select id="select_Branch" name="select_Branch" class="validate[required]" style="width:100%;">
                            </select>
                            </div>

                           

                            <div>
                                <asp:HiddenField ID="hidBranch" runat="server" ClientIDMode="Static" />
                                <asp:Button ID="loginButton" OnClientClick="return SaveBranch();" CssClass="btn btn-blue btn-block" runat="server" Text="Login" OnClick="loginButton_Click" />
                            </div>
                          
                        </form>                            <div>
                            
                        </div>
                    </div>
                </div>
                <div style="clear:both;color:#aaa; padding:20px;">
                    <hr /><center>System For Tijan Dental Center</center>
                </div>
            </div>
        </div>
    </div>



    <script src="js/include/bootbox.min.js"></script>
    
    <!-- REQUIRED: Bootstrap engine -->
    <script src="js/include/bootstrap.min.js"></script>
    
    <!-- DO NOT REMOVE: Theme Config file -->
    <script src="js/config.js"></script>
</body>
</html>
