<%@ Page Title="Contact Supervisor" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SupervisorContact.aspx.cs" Inherits="HR_Attendance_web.SupervisorContact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.contact-page {
    max-width: 700px;
    margin: 40px auto;
    padding: 20px;
}

.contact-card {
    background: #eef6fb;
    border-radius: 24px;
    padding: 30px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
    text-align: center;
}

.contact-title {
    font-size: 32px;
    font-weight: 800;
    color: #0d5ea8;
    margin-bottom: 20px;
}

.contact-item {
    margin-bottom: 18px;
    font-size: 18px;
    color: #2f4d64;
}

.contact-label {
    font-weight: 700;
    display: block;
    margin-bottom: 5px;
}

.email-box {
    background: #fff;
    padding: 12px;
    border-radius: 12px;
    font-weight: 700;
    color: #0d5ea8;
}

.note {
    margin-top: 20px;
    font-size: 16px;
    color: #444;
}
.form-control{
    width:100%;
    padding:12px;
    border:1px solid #cfd9e3;
    border-radius:12px;
    font-size:16px;
    box-sizing:border-box;
}

.btn{
    border:none;
    border-radius:12px;
    padding:12px 22px;
    font-weight:800;
    cursor:pointer;
}

.btn-primary{
    background:#0d5ea8;
    color:#fff;
}
</style>

<div class="contact-page">
    <div class="contact-card">

        <div class="contact-title" id="titleContact">Contact Supervisor</div>

        <div class="contact-item">
            <span class="contact-label" id="lblSupervisor">Supervisor</span>
            HR Attendance Support
        </div>

        <div class="contact-item">
            <span class="contact-label" id="lblDepartment">Department</span>
            SmartLog Administration
        </div>

        <div class="contact-item">
            <span class="contact-label" id="lblEmail">Email</span>
            <div class="email-box">na1038292@gmail.com</div>
        </div>

        <div class="note" id="lblNote">
            For attendance issues, location errors, or record corrections, please contact the supervisor.
        </div>

    </div>
</div>
    <script>
let isArabic = false;

function toggleLanguage() {
    isArabic = !isArabic;

    document.getElementById("titleContact").innerText = isArabic ? "تواصل مع المشرف" : "Contact Supervisor";
    document.getElementById("lblSupervisor").innerText = isArabic ? "المشرف" : "Supervisor";
    document.getElementById("lblDepartment").innerText = isArabic ? "القسم" : "Department";
    document.getElementById("lblEmail").innerText = isArabic ? "البريد الإلكتروني" : "Email";
    document.getElementById("lblResponseTitle").innerText = isArabic ? "وقت الاستجابة:" : "Response Time:";
    document.getElementById("lblResponseText").innerText = isArabic ? "خلال 24 ساعة" : "Within 24 hours";

    document.getElementById("lblNote").innerText = isArabic
        ? "في حال وجود مشاكل في الحضور أو الموقع أو تعديل السجل، يرجى التواصل مع المشرف."
        : "For attendance issues, location errors, or record corrections, please contact the supervisor.";

}
        <div class="contact-card" style="margin-top:20px;">
            <div class="contact-title" id="titleSendMsg">Send Message</div>

            <div class="contact-item" style="text-align:left;">
                <span class="contact-label" id="lblSubject">Subject</span>
                <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="contact-item" style="text-align:left;">
                <span class="contact-label" id="lblMessageBody">Message</span>
                <asp:TextBox ID="txtMessageBody" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-control"></asp:TextBox>
            </div>

            <div style="margin-top:15px;">
                <asp:Button ID="btnSendMessage" runat="server" Text="Send" CssClass="btn btn-primary" OnClick="btnSendMessage_Click" />
            </div>

            <div style="margin-top:15px;">
                <asp:Label ID="lblSendResult" runat="server"></asp:Label>
            </div>
        </div>

</script>
    <br /><br />
<div style="background:#e8f0fe; padding:10px; border-radius:8px; display:inline-block;">
    <strong>Response Time:</strong> Within 24 hours
</div>
</asp:Content>