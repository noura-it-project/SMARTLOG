<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="HR_Attendance_web.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

  <style>
    .kpi-title { font-size:16px; color:#4d6a82; font-weight:700; margin-bottom:10px; }
    .kpi-value { font-size:30px; font-weight:900; color:#1d3550; }
    .mt10 { margin-top:10px; }
    .mt15 { margin-top:15px; }

    .soft-panel {
        background:#eef6fb;
        border:1px solid #d7e7f3;
        border-radius:22px;
        padding:20px;
        box-shadow:0 8px 20px rgba(0,0,0,0.06);
        margin-bottom:20px;
    }

    .soft-heading {
        font-size:28px;
        font-weight:800;
        color:#0d5ea8;
        text-align:center;
        margin-bottom:18px;
    }

    .kpi-card {
        background:#fff;
        border:1px solid #d7e7f3;
        border-radius:18px;
        padding:18px;
        text-align:center;
        min-height:105px;
        box-shadow:0 5px 14px rgba(0,0,0,0.04);
    }

    .kpi-row-fix {
        margin-bottom:18px;
    }
</style>

    <script type="text/javascript">
        // Client-side validation (Criteria 6)
        function validateDates() {
            var f = document.getElementById('<%= txtFrom.ClientID %>').value;
            var t = document.getElementById('<%= txtTo.ClientID %>').value;

            if (f && t) {
                var from = new Date(f);
                var to = new Date(t);
                if (to < from) {
                    alert("To Date must be >= From Date");
                    return false;
                }
            }
            return true;
        }
    </script>

 <div style="text-align:center; margin:20px 0 30px 0;">
    <div style="font-size:52px; color:#777; font-weight:300; line-height:1.1;">Welcome</div>
    <div style="font-size:64px; color:#36461e; font-weight:500; line-height:1.05; font-family:Georgia, 'Times New Roman', serif;">
        <asp:Label ID="lblAdminWelcomeName" runat="server" Text="Noura Alharbi" />
    </div>
    <div style="font-size:22px; color:#7b765f; margin-top:12px;">Admin Control Panel</div>
</div>

    <!-- Filters Panel -->
    <div class="soft-panel">
    <div class="soft-heading"><b>Filters</b></div>  
        <div class="panel-body">

            <div class="row">
                <div class="col-md-3">
                    <label>From Date</label>
                    <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="form-control" />
                </div>

                <div class="col-md-3">
                    <label>To Date</label>
                    <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="form-control" />
                </div>

                <div class="col-md-3">
                    <label>Department</label>
                    <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-control" />
                </div>

                <div class="col-md-3">
                    <label>Check Type</label>
                    <asp:DropDownList ID="ddlCheckType" runat="server" CssClass="form-control">
                        <asp:ListItem Text="All" Value="" />
                        <asp:ListItem Text="IN" Value="IN" />
                        <asp:ListItem Text="OUT" Value="OUT" />
                    </asp:DropDownList>
                </div>
            </div>

            <div class="mt15">
                <asp:Button ID="btnApply" runat="server" Text="Apply Filter"
                    CssClass="btn btn-primary" Style="border-radius:14px; font-weight:800;"
                    OnClientClick="return validateDates();"
                    OnClick="btnApply_Click" />

                <asp:Button ID="btnClear" runat="server" Text="Clear"
                   CssClass="btn btn-default" Style="border-radius:14px; font-weight:800;"
                    OnClick="btnClear_Click" />

                <asp:Button ID="btnExportExcel" runat="server" Text="Export Excel"
                    CssClass="btn btn-success" Style="border-radius:14px; font-weight:800;"
                    OnClick="btnExportExcel_Click" />

                <asp:Button ID="btnNotify" runat="server" Text="Notify Admin (Email)"
                    CssClass="btn btn-danger" Style="border-radius:14px; font-weight:800;"
                    OnClick="btnNotify_Click" />

                <span style="margin-left:10px;">
                    <asp:Label ID="lblMsg" runat="server" Style="font-weight:700; margin-left:10px;" />
                </span>
            </div>

        </div>
    </div>

    <!-- KPI Row -->
    <div class="row mt15 kpi-row-fix">
        <div class="col-md-3">
            <div class="kpi-card">
                <div>
                    <div class="kpi-title">Total Employees</div>
                    <div class="kpi-value"><asp:Label ID="lblTotalEmployees" runat="server" Text="0" /></div>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="kpi-card">
                <div>
                    <div class="kpi-title">Today IN</div>
                    <div class="kpi-value"><asp:Label ID="lblTodayIn" runat="server" Text="0" /></div>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="kpi-card">
                <div>
                    <div class="kpi-title">Today OUT</div>
                    <div class="kpi-value"><asp:Label ID="lblTodayOut" runat="server" Text="0" /></div>
                </div>
            </div>
        </div>

        <div class="col-md-3">
           <div class="kpi-card">
                <div>
                    <div class="kpi-title">Repeated Device Fingerprints (Today)</div>
                    <div class="kpi-value"><asp:Label ID="lblRepeated" runat="server" Text="0" /></div>
                </div>
            </div>
        </div>
    </div>
    <div class="row mt15 kpi-row-fix">

<div class="col-md-3">
<div class="kpi-card">
    <div>
<div>Late Today</div>
<div class="kpi-value">
<asp:Label ID="lblLateToday" runat="server" Text="0"></asp:Label>
</div>
</div>
</div>
</div>

<div class="col-md-3">
<div class="panel panel-success text-center">
<div class="panel-body">
<div>On Time Today</div>
<div class="kpi-value">
<asp:Label ID="lblOnTimeToday" runat="server" Text="0"></asp:Label>
</div>
</div>
</div>
</div>

<div class="col-md-3">
<div class="panel panel-danger text-center">
<div class="panel-body">
<div>Overtime Today</div>
<div class="kpi-value">
<asp:Label ID="lblOvertimeToday" runat="server" Text="0"></asp:Label>
</div>
</div>
</div>
</div>

</div>

    <!-- Grid -->
<div class="soft-panel mt15">
<div class="soft-heading"><b>Attendance Logs</b></div>
    <div class="panel-body">

       <asp:GridView ID="gvLogs" runat="server"
    AutoGenerateColumns="False"
    AllowPaging="True"
    PageSize="20"
    OnPageIndexChanging="gvLogs_PageIndexChanging"
    OnRowDataBound="gvLogs_RowDataBound"
    CssClass="table table-bordered"
    HeaderStyle-BackColor="#0d5ea8"
    HeaderStyle-ForeColor="White"
    HeaderStyle-HorizontalAlign="Center"
    RowStyle-HorizontalAlign="Center">  
    <Columns>
        <asp:BoundField DataField="FullName" HeaderText="Employee Name" />
        <asp:BoundField DataField="EmployeeCode" HeaderText="File Number" />
        <asp:BoundField DataField="DepartmentName" HeaderText="Department" />
        <asp:BoundField DataField="AttendanceDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
        <asp:BoundField DataField="CheckInTime" HeaderText="Check In" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
        <asp:BoundField DataField="CheckOutTime" HeaderText="Check Out" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
        <asp:BoundField DataField="WorkHours" HeaderText="Work Hours" />
        <asp:BoundField DataField="AttendanceStatus" HeaderText="Attendance Status" />
        <asp:BoundField DataField="WorkStatus" HeaderText="Work Status" />
    </Columns>

</asp:GridView>

                
                  

        </div>
    </div>

</asp:Content>