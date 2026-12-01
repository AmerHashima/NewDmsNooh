<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="NEWDMS._default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  

        <script>
          <%--  $(document).ready(function () {
                /// Reception
                if ('<%= Session["DESIGID"] %>' == "2") {
                    $('#HyperLink1').bind('click', false);
                    $('#HyperLink1').css({ opacity: 0.6 });
                    $('#HyperLink3').bind('click', false);
                    $('#HyperLink3').css({ opacity: 0.6 });
                    $('#HyperLink4').bind('click', false);
                    $('#HyperLink4').css({ opacity: 0.6 });
                    $('#HyperLink5').bind('click', false);
                    $('#HyperLink5').css({ opacity: 0.6 });
                    $('#HyperLink6').bind('click', false);
                    $('#HyperLink6').css({ opacity: 0.6 });
                    $('#HyperLink7').bind('click', false);
                    $('#HyperLink7').css({ opacity: 0.6 });
                    $('#HyperLink8').bind('click', false);
                    $('#HyperLink8').css({ opacity: 0.6 });
                    $('#HyperLink9').bind('click', false);
                    $('#HyperLink9').css({ opacity: 0.6 });
                    $('#HyperLink10').bind('click', false);
                    $('#HyperLink10').css({ opacity: 0.6 });

                    /// Call Center
                } else if ('<%= Session["DESIGID"] %>' == "58") {
                    $('#HyperLink38').bind('click', false);
                    $('#HyperLink38').css({ opacity: 0.6 });
                    $('#HyperLink1').bind('click', false);
                    $('#HyperLink1').css({ opacity: 0.6 });
                    $('#HyperLink4').bind('click', false);
                    $('#HyperLink4').css({ opacity: 0.6 });
                    $('#HyperLink5').bind('click', false);
                    $('#HyperLink5').css({ opacity: 0.6 });
                    $('#HyperLink6').bind('click', false);
                    $('#HyperLink6').css({ opacity: 0.6 });
                    $('#HyperLink7').bind('click', false);
                    $('#HyperLink7').css({ opacity: 0.6 });
                    $('#HyperLink8').bind('click', false);
                    $('#HyperLink8').css({ opacity: 0.6 });
                    $('#HyperLink9').bind('click', false);
                    $('#HyperLink9').css({ opacity: 0.6 });
                    $('#HyperLink10').bind('click', false);
                    $('#HyperLink10').css({ opacity: 0.6 });

                    /// Doctors
                } else if ('<%= Session["DESIGID"] %>' == "1") {

                    $('#HyperLink38').bind('click', false);
                    $('#HyperLink38').css({ opacity: 0.6 });
                    $('#HyperLink1').bind('click', false);
                    $('#HyperLink1').css({ opacity: 0.6 });
                    $('#HyperLink3').bind('click', false);
                    $('#HyperLink3').css({ opacity: 0.6 });
                    $('#HyperLink5').bind('click', false);
                    $('#HyperLink5').css({ opacity: 0.6 });
                    $('#HyperLink6').bind('click', false);
                    $('#HyperLink6').css({ opacity: 0.6 });
                    $('#HyperLink7').bind('click', false);
                    $('#HyperLink7').css({ opacity: 0.6 });
                    $('#HyperLink8').bind('click', false);
                    $('#HyperLink8').css({ opacity: 0.6 });
                    //$('#HyperLink9').bind('click', false);
                    //$('#HyperLink9').css({ opacity: 0.6 });
                    $('#HyperLink10').bind('click', false);
                    $('#HyperLink10').css({ opacity: 0.6 });

                    /// Manager
                } else if ('<%= Session["DESIGID"] %>' == "15" || '<%= Session["DESIGID"] %>'  == "43" || '<%= Session["DESIGID"] %>'  == "18") {
                    $('#HyperLink1').bind('click', false);
                    $('#HyperLink1').css({ opacity: 0.6 });
                    $('#HyperLink3').bind('click', false);
                    $('#HyperLink3').css({ opacity: 0.6 });
                    $('#HyperLink4').bind('click', false);
                    $('#HyperLink4').css({ opacity: 0.6 });
                    $('#HyperLink5').bind('click', false);
                    $('#HyperLink5').css({ opacity: 0.6 });
                    $('#HyperLink6').bind('click', false);
                    $('#HyperLink6').css({ opacity: 0.6 });
                    $('#HyperLink7').bind('click', false);
                    $('#HyperLink7').css({ opacity: 0.6 });
                    $('#HyperLink8').bind('click', false);
                    $('#HyperLink8').css({ opacity: 0.6 });
                    $('#HyperLink10').bind('click', false);
                    $('#HyperLink10').css({ opacity: 0.6 });

                /// Cashier
                }else if ('<%= Session["DESIGID"] %>' == "11") {
                    $('#HyperLink1').bind('click', false);
                    $('#HyperLink1').css({ opacity: 0.6 });
                    $('#HyperLink3').bind('click', false);
                    $('#HyperLink3').css({ opacity: 0.6 });
                    $('#HyperLink4').bind('click', false);
                    $('#HyperLink4').css({ opacity: 0.6 });
                    $('#HyperLink5').bind('click', false);
                    $('#HyperLink5').css({ opacity: 0.6 });
                    $('#HyperLink7').bind('click', false);
                    $('#HyperLink7').css({ opacity: 0.6 });
                    $('#HyperLink8').bind('click', false);
                    $('#HyperLink8').css({ opacity: 0.6 });
                    $('#HyperLink9').bind('click', false);
                    $('#HyperLink9').css({ opacity: 0.6 });
                    $('#HyperLink10').bind('click', false);
                    $('#HyperLink10').css({ opacity: 0.6 });
                    /// ACCOUNT
                }else if ('<%= Session["DESIGID"] %>' == "5") {
                    $('#HyperLink1').bind('click', false);
                    $('#HyperLink1').css({ opacity: 0.6 });
                    $('#HyperLink2').bind('click', false);
                    $('#HyperLink2').css({ opacity: 0.6 });
                    $('#HyperLink3').bind('click', false);
                    $('#HyperLink3').css({ opacity: 0.6 });
                    $('#HyperLink4').bind('click', false);
                    $('#HyperLink4').css({ opacity: 0.6 });
                    $('#HyperLink5').bind('click', false);
                    $('#HyperLink5').css({ opacity: 0.6 });
                    $('#HyperLink6').bind('click', false);
                    $('#HyperLink6').css({ opacity: 0.6 });
                    $('#HyperLink7').bind('click', false);
                    $('#HyperLink7').css({ opacity: 0.6 });
                    $('#HyperLink8').bind('click', false);
                    $('#HyperLink8').css({ opacity: 0.6 });
                    $('#HyperLink9').bind('click', false);
                    $('#HyperLink9').css({ opacity: 0.6 });
                    //$('#HyperLink10').bind('click', false);
                    //$('#HyperLink10').css({ opacity: 0.6 });

                } else {
                    $('#HyperLink38').bind('click', true);
                    $('#HyperLink1').bind('click', true);
                    $('#HyperLink3').bind('click', true);
                    $('#HyperLink4').bind('click', true);
                    $('#HyperLink5').bind('click', true);
                    $('#HyperLink6').bind('click', true);
                    $('#HyperLink7').bind('click', true);
                    $('#HyperLink8').bind('click', true);
                    $('#HyperLink9').bind('click', true);
                    $('#HyperLink10').bind('click', true);
                }

            });--%>

               








            

        </script>


        <div class="fluid-container">
           
            <!-- start icons -->
            <%--<div id="start">
							<ul>
								<li>
									<label>+548 </label>
									<a href="javascript:void(0)" title="">
										<img src="img/start-icons/add-user.png" alt="">
										<span>Add New User</span>
									</a>
								</li>
								<li>
									<label>246 </label>
									<a href="javascript:void(0)" title="">
										<img src="img/start-icons/orders.png" alt="">
										<span>View Orders</span>
									</a>
								</li>
								<li>
									<a href="javascript:void(0)" title="">
										<img src="img/start-icons/mass.png" alt="">
										<span>Broadcast</span>
									</a>
								</li>
								<li>
									<label>new</label>
									<a href="javascript:void(0)" title="">
										<img src="img/start-icons/stats.png" alt="">
										<span>Show Statistics</span>
									</a>
								</li>
								<li>
									<label>657</label>
									<a href="javascript:void(0)" title="">
										<img src="img/start-icons/pending-message.png" alt="">
										<span>Comments</span>
									</a>
								</li>
								<li>
									<a href="javascript:void(0)" title="">
										<img src="img/start-icons/upgrade.png" alt="">
										<span>Service Upgrade</span>
									</a>
								</li>
							</ul>

						</div>			--%>
            <!-- end start icons -->

            <br />
            <br />
            <br />

            <!-- widget grid -->
            <section id="widget-grid" class="">

                <div class="row-fluid">

                    <article class="span5 sortable-grid ui-sortable" style="margin-left: 100px;">

                        <!-- new widget -->

                        <!-- end widget -->

                        <div class="jarviswidget jarviswidget-sortable" style="margin-top: -13px" >
                            <div role="content">
                                <div class="inner-spacer chat-widget widget-content-padding">
                                    <ul id="myChat" class="nav nav-tabs chat-tabs"></ul>
                                    <div id="myChatTab" class="tab-content chat-content">
                                        <div class="tab-pane fade in active">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv" >
                                                <div class="chat-messages" >

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink38" ClientIDMode="Static" runat="server" NavigateUrl="~/Appointment/Registration.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/calendar.png" style="float:none" /> Appointment</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>

                                                    <p class="message-box CallCenter">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink3" ClientIDMode="Static" runat="server" NavigateUrl="~/CallCenter/C_Registration.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/CallCenter.jpg" style="float:none" /> Call Center Appointment</strong>
                                                            </asp:HyperLink>
                                                         </span>
                                                    </p>
                                                    
                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink4" ClientIDMode="Static" runat="server" NavigateUrl="~/Doctors/DoctorsAppointment.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/appointmentDoc.png" style="float:none" /> Dentist Appointment</strong>
                                                            </asp:HyperLink>

                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink5" ClientIDMode="Static" runat="server" NavigateUrl="~/Lab/LabModel.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/Lab.jpg" style="float:none" /> Lab Internal</strong>
                                                            </asp:HyperLink>

                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                             <asp:HyperLink ID="HyperLink6" ClientIDMode="Static" runat="server" NavigateUrl="~/Billing/CashierPage.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/images.png" style="float:none" /> Billing System</strong>
                                                            </asp:HyperLink>

                                                        </span>
                                                    </p>

                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                                <!-- end content -->

                            </div>
                            <!-- end widget div -->
                        </div>
                    </article>

                    <article class="span5 sortable-grid ui-sortable">

                      

                        <!-- end widget------------------------------------------------------------------------------------ -->

                         <div class="jarviswidget jarviswidget-sortable" style="margin-top: -13px">
                            <div ">
                                <div class="inner-spacer chat-widget widget-content-padding">
                                    <ul id="myChat" class="nav nav-tabs chat-tabs"></ul>
                                    <div id="myChatTab" class="tab-content chat-content">
                                        <div class="tab-pane fade in active" id="user1">
                                            <!-- chat messages -->
                                            <div class="slimScrollDiv" >
                                                <div class="chat-messages" >

                                                  
                                                    <p class="message-box">
                                                        <span class="message">
                                                             <asp:HyperLink ID="HyperLink7" ClientIDMode="Static" runat="server" NavigateUrl="">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/telemarckt.png" style="float:none" /> T-Markting</strong>
                                                            </asp:HyperLink>

                                                        </span>
                                                    </p>
                                                   
                                                    <p class="message-box">
                                                        <span class="message">
                                                              <asp:HyperLink ID="HyperLink8" ClientIDMode="Static" runat="server" NavigateUrl="">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/hr.png" style="float:none" /> Human Resources</strong>
                                                            </asp:HyperLink>
                                                            
                                                        </span>
                                                    </p>
                                                    
                                                    <p class="message-box">
                                                        <span class="message">
                                                               <asp:HyperLink ID="HyperLink9" ClientIDMode="Static" runat="server" NavigateUrl="~/Manager/ManagerModel.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/Manager.png" style="float:none" /> Manager</strong>
                                                            </asp:HyperLink>

                                                            
                                                            
                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink10" ClientIDMode="Static" runat="server" NavigateUrl="~/Accounting/AccountModel.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/Accounting.png" style="float:none" /> Accounting</strong>
                                                            </asp:HyperLink>

                                                        </span>
                                                    </p>

                                                    <p class="message-box">
                                                        <span class="message">
                                                            <asp:HyperLink ID="HyperLink1" ClientIDMode="Static" runat="server" NavigateUrl="~/Admin/AdminModel.aspx">
                                                            <strong style="color: red;font-size: 17px;"><img src="img/admin.png" style="float:none" /> Administration</strong>
                                                            </asp:HyperLink>
                                                        </span>
                                                    </p>

                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                            </div>
                        </div>

                         <span style="float: right;">
                              <asp:LinkButton runat="server" ID="Logout_Click2"  OnClick="Logout_Click2_Click">
                               <input class="btn  btn-small" value="Exit" style="font-weight: bold;color:black;width: 100px;margin-left: 50px;height: 30px;" />  
                            </asp:LinkButton>

                        </span>
                    </article>

                </div>

            </section>
           
        </div>
    


</asp:Content>
