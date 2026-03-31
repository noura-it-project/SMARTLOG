<%@ Page Title="Attendance" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Attendance.aspx.cs" Inherits="HR_Attendance_web.Attendance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .attendance-page {
        max-width: 1150px;
        margin: 25px auto;
        padding: 0 10px 30px 10px;
    }

    .top-logo-card {
        background: #ffffff;
        border-radius: 26px;
        padding: 28px 20px;
        text-align: center;
        box-shadow: 0 10px 24px rgba(0,0,0,0.08);
        margin-bottom: 18px;
    }

    .top-logo-card h1 {
        margin: 0;
        font-size: 64px;
        font-weight: 900;
        color: #0d5ea8;
        letter-spacing: 2px;
    }

    .top-logo-card .sub-ar {
        margin-top: 8px;
        font-size: 28px;
        font-weight: 700;
        color: #1b5f93;
    }

    .welcome-bar {
        background: linear-gradient(90deg, #08131f, #0d2237);
        border-radius: 22px;
        padding: 18px 22px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 14px;
        color: #fff;
        box-shadow: 0 10px 24px rgba(0,0,0,0.14);
        margin-bottom: 24px;
        flex-wrap: wrap;
    }

    .menu-btn {
        background: rgba(255,255,255,0.08);
        border: 1px solid rgba(255,255,255,0.18);
        color: #fff;
        width: 58px;
        height: 58px;
        border-radius: 14px;
        font-size: 28px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .welcome-center {
        flex: 1;
        min-width: 260px;
        text-align: center;
    }

    .welcome-chip {
        display: inline-block;
        background: #000;
        color: #fff;
        padding: 12px 24px;
        border-radius: 16px;
        font-size: 28px;
        font-weight: 800;
        box-shadow: 0 8px 18px rgba(0,0,0,0.18);
    }

    .lang-btn {
        background: #fff;
        color: #000;
        border: 2px solid rgba(255,255,255,0.3);
        border-radius: 18px;
        font-weight: 900;
        font-size: 24px;
        padding: 12px 24px;
        min-width: 120px;
        text-align: center;
    }

    .cards-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 20px;
        margin-bottom: 22px;
    }

    .info-card {
        background: #eef6fb;
        border: 1px solid #d7e7f3;
        border-radius: 24px;
        padding: 22px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.06);
    }

    .card-title {
        font-size: 28px;
        font-weight: 800;
        color: #0d5ea8;
        margin-bottom: 18px;
        text-align: center;
    }

    .mini-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 14px;
    }

    .mini-box {
        background: #fff;
        border: 1px solid #d7e7f3;
        border-radius: 18px;
        padding: 16px;
        min-height: 92px;
        box-shadow: inset 0 1px 0 rgba(255,255,255,0.5);
    }

    .mini-label {
        display: block;
        color: #4d6a82;
        font-size: 14px;
        font-weight: 700;
        margin-bottom: 8px;
    }

    .mini-value {
        color: #182f45;
        font-size: 22px;
        font-weight: 800;
        line-height: 1.4;
        word-break: break-word;
    }

    .actions-card {
        background: #0a1622;
        border-radius: 26px;
        padding: 30px 20px;
        box-shadow: 0 12px 28px rgba(0,0,0,0.15);
        text-align: center;
        margin-bottom: 22px;
    }

    .actions-title {
        color: #fff;
        font-size: 30px;
        font-weight: 800;
        margin-bottom: 22px;
    }

    .action-buttons {
        display: flex;
        justify-content: center;
        gap: 16px;
        flex-wrap: wrap;
    }

    .action-btn-main,
    .action-btn-secondary,
    .action-btn-light {
        border: none;
        border-radius: 18px;
        padding: 14px 30px;
        font-size: 22px;
        font-weight: 800;
        cursor: pointer;
        min-width: 170px;
    }

    .action-btn-main {
        background: #111;
        color: #fff;
    }

    .action-btn-secondary {
        background: #111;
        color: #fff;
    }

    .action-btn-light {
        background: #dff4ff;
        color: #1788df;
    }

    .history-card {
        background: #eef6fb;
        border: 1px solid #d7e7f3;
        border-radius: 24px;
        padding: 22px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.06);
    }

    .history-grid {
        width: 100%;
        border-collapse: collapse;
        margin-top: 16px;
        background: #fff;
        overflow: hidden;
        border-radius: 18px;
    }

    .history-grid th {
        background: #0d5ea8;
        color: #fff;
        padding: 12px;
        text-align: center;
        font-size: 14px;
    }

    .history-grid td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #e3eef6;
        color: #2f4d64;
        font-size: 14px;
    }

    .history-grid tr:nth-child(even) td {
        background: #f7fbfe;
    }

    .msg-label {
        display: block;
        margin: 0 0 16px 0;
        font-size: 16px;
        font-weight: 700;
        text-align: center;
    }

    @media (max-width: 900px) {
        .cards-grid {
            grid-template-columns: 1fr;
        }

        .mini-grid {
            grid-template-columns: 1fr;
        }

        .welcome-chip {
            font-size: 22px;
        }

        .lang-btn {
            font-size: 20px;
        }

        .top-logo-card h1 {
            font-size: 48px;
        }

        .top-logo-card .sub-ar {
            font-size: 22px;
        }
    }

    .side-menu{
    height:100%;
    width:0;
    position:fixed;
    z-index:9999;
    top:0;
    left:0;
    background:#0b1724;
    overflow-x:hidden;
    transition:0.3s;
    padding-top:70px;
}

.side-menu a{
    padding:14px 24px;
    text-decoration:none;
    font-size:22px;
    color:#fff;
    display:block;
}

.side-menu a:hover{
    background:#102338;
}

.side-menu .close-btn{
    position:absolute;
    top:10px;
    right:18px;
    font-size:36px;
}
</style>

<div class="attendance-page">

    <!-- Top Logo -->
    <div class="top-logo-card">
        <h1>KFMC</h1>
        <div class="sub-ar">مدينة الملك فهد الطبية</div>
    </div>
    
    <!-- Welcome Bar -->
    <div class="welcome-bar">
        <div class="menu-btn" onclick="toggleMenu()">☰</div>

        <div class="welcome-center">
            <div class="welcome-chip">
                Welcome
                <asp:Label ID="lblTopEmployeeName" runat="server" Text="Employee Name" />
                -
                <asp:Label ID="lblTopEmployeeCode" runat="server" Text="12147" />
            </div>
        </div>

        <div class="lang-btn" onclick="toggleLanguage()" id="langBtn">AR/EN</div>
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="msg-label" />
    <asp:HiddenField ID="hdnLat" runat="server" />
    <asp:HiddenField ID="hdnLng" runat="server" />
    

<div id="sideMenu" class="side-menu">
    <a href="javascript:void(0)" class="close-btn" onclick="toggleMenu()">×</a>

    <a href="About.aspx" id="menuAbout">About</a>
    <a href="SupervisorContact.aspx" id="menuSupervisor">Contact Supervisor</a>
    <a href="Login.aspx" id="menuLogout">Logout</a>
</div>

    <!-- Info + Today -->
    <div class="cards-grid">

        <!-- Employee Info -->
         <div class="info-card" id="employeeInfoSection">
            <div class="card-title" id="titleEmployeeInfo">Employee Info</div>

            <div class="mini-grid">
                <div class="mini-box">
                  <span class="mini-label" id="lblTitleFullName">Full Name</span>
                    <div class="mini-value">
                        <asp:Label ID="lblFullName" runat="server" Text="Salma Al-Qahtani" />
                    </div>
                </div>

                <div class="mini-box">
                  <span class="mini-label" id="lblTitleEmployeeCode">Employee Code</span>
                    <div class="mini-value">
                        <asp:Label ID="lblEmployeeCode" runat="server" Text="12143" />
                    </div>
                </div>

                <div class="mini-box">
                  <span class="mini-label" id="lblTitleDepartment">Department</span>
                    <div class="mini-value">
                        <asp:Label ID="lblDepartment" runat="server" Text="Marketing" />
                    </div>
                </div>

                <div class="mini-box">
                   <span class="mini-label" id="lblTitleWorkLocation">Work Location</span>
                    <div class="mini-value">
                        <asp:Label ID="lblWorkLocation" runat="server" Text="KFMC - Main Hospital" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Today Attendance -->
         <div class="info-card" id="todayAttendanceSection">
            <div class="card-title" id="titleTodayAttendance">Today Attendance</div>

            <div class="mini-grid">
                <div class="mini-box">
                   <span class="mini-label" id="lblTitleCheckIn">Check In Time</span>
                    <div class="mini-value">
                        <asp:Label ID="lblCheckInTime" runat="server" Text="--" />
                    </div>
                </div>

                <div class="mini-box">
                  <span class="mini-label" id="lblTitleCheckOut">Check Out Time</span>
                    <div class="mini-value">
                        <asp:Label ID="lblCheckOutTime" runat="server" Text="--" />
                    </div>
                </div>

                <div class="mini-box">
                  <span class="mini-label" id="lblTitleAttendanceStatus">Attendance Status</span>
                    <div class="mini-value">
                        <asp:Label ID="lblAttendanceStatus" runat="server" Text="No Record" />
                    </div>
                </div>

                <div class="mini-box">
                   <span class="mini-label" id="lblTitleWorkHours">Work Hours</span>
                    <div class="mini-value">
                        <asp:Label ID="lblWorkHours" runat="server" Text="0" />
                    </div>
                </div>
            </div>
        </div>

    </div>

    <!-- Actions -->
    <div class="actions-card">
    <div class="actions-title" id="titleActions">Actions</div>

        <div class="action-buttons">
            <asp:Button ID="btnCheckIn" runat="server" Text="Check In" CssClass="action-btn-main" OnClick="btnCheckIn_Click" />
            <asp:Button ID="btnCheckOut" runat="server" Text="Check Out" CssClass="action-btn-secondary" OnClick="btnCheckOut_Click" />
            <asp:Button ID="btnRefresh" runat="server" Text="Refresh" CssClass="action-btn-light" OnClick="btnRefresh_Click" CausesValidation="false" />
        </div>
    </div>

    <!-- History -->
        <div class="history-card" id="historySection">
        <div class="card-title" id="titleHistory">My Attendance History</div>

        <asp:GridView ID="gvMyAttendance" runat="server"
            AutoGenerateColumns="False"
            CssClass="history-grid"
            GridLines="None"
            EmptyDataText="No attendance history found.">
            <Columns>
                <asp:BoundField DataField="AttendanceDate" HeaderText="Date" />
                <asp:BoundField DataField="CheckInTime" HeaderText="Check In" />
                <asp:BoundField DataField="CheckOutTime" HeaderText="Check Out" />
                <asp:BoundField DataField="AttendanceStatus" HeaderText="Status" />
                <asp:BoundField DataField="WorkHours" HeaderText="Work Hours" />
            </Columns>
        </asp:GridView>
    </div>

</div>
    <script>
        function toggleMenu() {
            var menu = document.getElementById("sideMenu");
            if (menu.style.width === "280px") {
                menu.style.width = "0";
            } else {
                menu.style.width = "280px";
            }
        }

        let isArabic = false;

        function toggleLanguage() {
            isArabic = !isArabic;

            document.getElementById("titleEmployeeInfo").innerText = isArabic ? "بيانات الموظف" : "Employee Info";
            document.getElementById("titleTodayAttendance").innerText = isArabic ? "حضور اليوم" : "Today Attendance";
            document.getElementById("titleActions").innerText = isArabic ? "الإجراءات" : "Actions";
            document.getElementById("titleHistory").innerText = isArabic ? "سجل حضوري" : "My Attendance History";

            document.getElementById("lblTitleFullName").innerText = isArabic ? "الاسم الكامل" : "Full Name";
            document.getElementById("lblTitleEmployeeCode").innerText = isArabic ? "رقم الملف" : "Employee Code";
            document.getElementById("lblTitleDepartment").innerText = isArabic ? "القسم" : "Department";
            document.getElementById("lblTitleWorkLocation").innerText = isArabic ? "موقع العمل" : "Work Location";

            document.getElementById("lblTitleCheckIn").innerText = isArabic ? "وقت الحضور" : "Check In Time";
            document.getElementById("lblTitleCheckOut").innerText = isArabic ? "وقت الانصراف" : "Check Out Time";
            document.getElementById("lblTitleAttendanceStatus").innerText = isArabic ? "حالة الحضور" : "Attendance Status";
            document.getElementById("lblTitleWorkHours").innerText = isArabic ? "ساعات العمل" : "Work Hours";

            document.getElementById("menuEmployeeInfo").innerText = isArabic ? "بيانات الموظف" : "Employee Info";
            document.getElementById("menuTodayAttendance").innerText = isArabic ? "حضور اليوم" : "Today Attendance";
            document.getElementById("menuHistory").innerText = isArabic ? "سجل حضوري" : "My Attendance History";
            

            document.getElementById("langBtn").innerText = isArabic ? "EN/AR" : "AR/EN";

            document.getElementById("<%= btnCheckIn.ClientID %>").value = isArabic ? "تسجيل حضور" : "Check In";
    document.getElementById("<%= btnCheckOut.ClientID %>").value = isArabic ? "تسجيل انصراف" : "Check Out";
            document.getElementById("<%= btnRefresh.ClientID %>").value = isArabic ? "تحديث" : "Refresh";
            document.getElementById("menuAbout").innerText = isArabic ? "حول" : "About";
            document.getElementById("menuSupervisor").innerText = isArabic ? "تواصل مع المشرف" : "Contact Supervisor";
            document.getElementById("menuLogout").innerText = isArabic ? "تسجيل الخروج" : "Logout";
        }
        window.onload = function () {

            if (navigator.geolocation) {

                navigator.geolocation.getCurrentPosition(function (position) {

                    document.getElementById("<%= hdnLat.ClientID %>").value = position.coords.latitude;
                    document.getElementById("<%= hdnLng.ClientID %>").value = position.coords.longitude;
                    alert("Lat: " + position.coords.latitude + " | Lng: " + position.coords.longitude);

        }, function (error) {

            alert("Please allow location access.");

        });

            } else {

                alert("Geolocation is not supported.");

            }

        };
    </script>

</asp:Content>