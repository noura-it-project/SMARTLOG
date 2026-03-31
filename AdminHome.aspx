<%@ Page Title="Admin Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="HR_Attendance_web.AdminHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


<style>
    .adminhome-page {
        background: #e7e7ea;
        min-height: 100vh;
        padding: 30px 20px 50px 20px;
    }

    .adminhome-wrap {
        max-width: 980px;
        margin: 0 auto;
    }

    .top-row {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        margin-bottom: 28px;
        flex-wrap: wrap;
        gap: 15px;
    }

   .hello-box {
    background: #111;
    color: #fff;
    border-radius: 18px;
    padding: 16px 24px;
    font-size: 32px;
    font-weight: 800;
    display: inline-block;
    box-shadow: 0 8px 20px rgba(0,0,0,0.16);
    letter-spacing: .3px;
}

.lang-btn {
    background: #1f2a44;
    color: #ffffff;
    border-radius: 14px;
    padding: 10px 14px;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    box-shadow: 0 6px 14px rgba(0,0,0,0.15);
    transition: all 0.2s ease;
}

.lang-btn:hover {
    background: #31406a;
    transform: translateY(-2px);
}

  .home-card {
    border-radius: 18px;
    padding: 28px 28px 34px 28px;
    margin-bottom: 22px;
    position: relative;
    overflow: hidden;
    box-shadow: 0 8px 22px rgba(0,0,0,0.08);
    min-height: 170px;

    background-image:
        linear-gradient(rgba(255,255,255,0.08) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.18) 1px, transparent 1px);
    background-size: 32px 32px;
}

.card-blue {
    background:
        linear-gradient(rgba(255,255,255,0.08) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.18) 1px, transparent 1px),
        linear-gradient(135deg, #8ec5ff, #b9d8ff);
    background-size: 32px 32px, 32px 32px, auto;
}

.card-orange {
    background:
        linear-gradient(rgba(255,255,255,0.08) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.18) 1px, transparent 1px),
        linear-gradient(135deg, #f6b26b, #f9c38e);
    background-size: 32px 32px, 32px 32px, auto;
}

.card-light {
    background:
        linear-gradient(rgba(255,255,255,0.08) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.18) 1px, transparent 1px),
        linear-gradient(135deg, #d8f3e8, #eefaf4);
    background-size: 32px 32px, 32px 32px, auto;
}

.card-purple {
    background:
        linear-gradient(rgba(255,255,255,0.08) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.18) 1px, transparent 1px),
        linear-gradient(135deg, #d8b4fe, #eadcff);
    background-size: 32px 32px, 32px 32px, auto;
}

  .card-icon {
    font-size: 44px;
    margin-bottom: 16px;
    opacity: .95;
}
  .card-title {
    display: inline-block;
    background: #111;
    color: #fff;
    padding: 10px 18px;
    font-size: 26px;
    line-height: 1.15;
    margin-bottom: 14px;
    border-radius: 4px;
    font-family: Georgia, "Times New Roman", serif;
    font-weight: 700;
}

  .card-desc {
    max-width: 720px;
    font-size: 17px;
    line-height: 1.8;
    color: rgba(255,255,255,0.95);
    font-weight: 600;
}

   .card-light .card-desc,
.card-green .card-desc {
    color: #444;
}

   .card-link {
    text-decoration: none;
    display: block;
    transition: transform .2s ease, opacity .2s ease;
}

.card-link:hover {
    transform: translateY(-4px);
    opacity: .98;
    text-decoration: none;
}

@media (max-width: 700px) {
    .hello-box {
        font-size: 24px;
    }

    .lang-btn {
        font-size: 18px;
        min-width: 68px;
    }

    .card-title {
        font-size: 22px;
    }

    .card-desc {
        font-size: 14px;
        line-height: 1.7;
    }

    .card-icon {
        font-size: 40px;
    }

    .home-card {
        min-height: 150px;
        padding: 22px;
    }
}
    header,
.navbar,
.navbar-default,
.navbar-fixed-top,
.navbar-collapse,
ul.nav,
nav {
    display: none !important;
}

.body-content,
.container.body-content,
main {
    padding-top: 0 !important;
    margin-top: 0 !important;
}
</style>

<div class="adminhome-page">
    <div class="adminhome-wrap">

        <div class="top-row">
            <div class="hello-box" id="helloText">
                Hello <asp:Label ID="lblAdminName" runat="server" Text="Noura" />
            </div>

            <div class="lang-btn" id="langBtn" onclick="toggleLanguage()">AR/<br />EN</div>
        </div>

       <a href="AdminDashboard.aspx" class="card-link">
    <div class="home-card card-blue card-grid">
        <div class="card-icon">📖</div>
        <div class="card-title" id="titleDashboard">Admin Dashboard</div>
        <div class="card-desc" id="descDashboard">
            View attendance records, daily activity, filters, and employee performance summary.
        </div>
    </div>
</a>

        <a href="ManageEmployees.aspx" class="card-link">
    <div class="home-card card-orange">
        <div class="card-icon">📑</div>
        <div class="card-title" id="titleEmployees">Manage Employees</div>
        <div class="card-desc" id="descEmployees">
            Add, edit, delete, and search employee records and account details.
        </div>
    </div>
</a>

<a href="SuspiciousLogs.aspx" class="card-link">
    <div class="home-card card-purple">
        <div class="card-icon">👀</div>
        <div class="card-title" id="titleSuspicious">Suspicious Logs</div>
        <div class="card-desc" id="descSuspicious">
            Review blocked login attempts and detect suspicious device usage.
        </div>
    </div>
</a>
<a href="About.aspx" class="card-link">
    <div class="home-card card-light">
        <div class="card-icon">🟢</div>
        <div class="card-title" id="titleAbout">About Us</div>
        <div class="card-desc" id="descAbout">
            Learn about the SmartLog project, its purpose, and the team members.
        </div>
    </div>
</a>

<script>
    let isArabic = false;

    function toggleLanguage() {
        isArabic = !isArabic;

        document.getElementById("helloText").innerHTML = isArabic
            ? 'مرحبًا <%= lblAdminName.Text %>'
            : 'Hello <%= lblAdminName.Text %>';

        document.getElementById("titleDashboard").innerText = isArabic ? "لوحة التحكم" : "AdminDashboard";
        document.getElementById("descDashboard").innerText = isArabic
            ? "افتح لوحة تحكم الأدمن لمراجعة حضور الموظفين، السجلات اليومية، الفلاتر، ومؤشرات الأداء."
            : "Open the main admin dashboard to review employee attendance, daily logs, filters, and key performance indicators.";

        document.getElementById("titleEmployees").innerText = isArabic ? "إدارة الموظفين" : "Manage Employees";
        document.getElementById("descEmployees").innerText = isArabic
            ? "إضافة وتعديل وحذف والبحث عن الموظفين، مع إدارة الأدوار والأقسام وبيانات الحسابات."
            : "Add, update, delete, and search employee records, manage roles, departments, and user account details.";


        document.getElementById("titleAbout").innerText = isArabic ? "حول النظام" : "About us";
        document.getElementById("descAbout").innerText = isArabic
            ? "تعرّف على نظام SmartLog، هدف المشروع، أعضاء الفريق، والفكرة العامة خلف المنصة."
            : "Learn more about the SmartLog system, project purpose, team members, and the overall idea behind the platform.";
        // Suspicious Logs
        document.getElementById("titleSuspicious").innerText = isArabic
            ? "سجل الأجهزة المشبوهة"
            : "Suspicious Logs";

        document.getElementById("descSuspicious").innerText = isArabic
            ? "مراقبة محاولات تسجيل الدخول المرفوضة واكتشاف استخدام الأجهزة المرتبطة بموظفين آخرين."
            : "Monitor blocked login attempts and detect suspicious device activity.";
        document.getElementById("langBtn").innerHTML = isArabic ? "EN/<br>AR" : "AR/<br>EN";
    }
</script>

</asp:Content>








