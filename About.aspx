<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="HR_Attendance_web.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
   <style>

.hero-section{
height:450px;
width:100%;

background:
linear-gradient(rgba(0,0,0,0.6),rgba(0,0,0,0.6)),
url('Images/IMG_9275.png');

background-size:cover;
background-position:center;

display:flex;
align-items:center;
justify-content:center;
}

.hero-title{
font-size:95px;
color:white;
font-weight:bold;
letter-spacing:8px;
text-shadow:3px 3px 10px rgba(0,0,0,0.7);
}

.about-container{
padding:60px;
text-align:center;
}

.about-text{
font-size:18px;
color:#444;
max-width:900px;
margin:auto;
line-height:1.8;
}

</style>


<div class="hero-section">

<div class="hero-title">
ABOUT US
</div>

</div>


<div class="about-container">

<p class="about-text">

SMARTLOG is a smart attendance system designed for employees of
King Fahad Medical City (KFMC). The system enables employees to
record their attendance, monitor working hours, and review their
attendance history through a secure and user-friendly platform.

The system allows employees to easily record their attendance,
track working hours, and review their attendance history through
a secure and user-friendly platform.

This project was developed as part of the HR Attendance Web System
to improve reliability, transparency, and efficiency in managing
employee attendance.

</p>

</div>
    <div style="margin-top:60px; text-align:center;">

<h2 style="margin-top:60px; margin-bottom:30px; font-weight:bold; font-size:32px;">
Project Team
</h2>

<table style="margin:auto; border-collapse:collapse; font-size:17px; text-align:center;">
<tr style="font-weight:bold; border-bottom:2px solid #ddd;">

<td style="padding:10px 30px;">Name</td>
<td style="padding:10px 30px;">File Number</td>
<td style="padding:10px 30px;">Email</td>
</tr>

<tr>
<td style="padding:10px 30px;">Noura Alharbi</td>
<td>12147</td>
<td>na1038292@gmail.com</td>
</tr>

<tr>
<td style="padding:10px 30px;">Salma Alqahtani</td>
<td>12143</td>
<td>salmaalqahtani266@gmail.com</td>
</tr>

<tr>
<td style="padding:10px 30px;">Salma Naif</td>
<td>11763</td>
<td>isalma.1ap@gmail.com</td>
</tr>

<tr>
<td style="padding:10px 30px;">Dana Mutlaq</td>
<td>12286</td>
<td>dana.moutlaq90@gmail.com</td>
</tr>

<tr>
<td style="padding:10px 30px;">Retal Awad</td>
<td>12178</td>
<td>Retalawad555@gmail.com</td>
</tr>

<tr>
<td style="padding:10px 30px;">Bayan</td>
<td>11821</td>
<td>Bnbasolan@gmail.com</td>
</tr>

<tr>
<td style="padding:10px 30px;">Taif</td>
<td>12118</td>
<td>taifmuj@gmail.com</td>
</tr>

</table>

</div>
</asp:Content>
