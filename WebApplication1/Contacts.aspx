<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contacts.aspx.cs" Inherits="WebApplication1.Contacts" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

  <div class="container mt-4">
    <h2>Contact Us</h2>
    <form action="https://formspree.io/f/mldpdvjn" method="POST" class="contact-form">

      <div class="form-group">
        <label for="name">Name <span style="color:red;">*</span></label><br />
        <input type="text" id="name" name="name" class="form-control" required />
      </div>

      <div class="form-group">
        <label for="email">Email Address <span style="color:red;">*</span></label><br />
        <input type="email" id="email" name="_replyto" class="form-control" required />
      </div>

      <div class="form-group">
        <label for="phone">Contact Number <span style="color:red;">*</span></label><br />
        <input type="tel" id="phone" name="phone" class="form-control" required />
      </div>

      <div class="form-group">
        <label for="message">Message / Query (optional)</label><br />
        <textarea id="message" name="message" rows="4" class="form-control"></textarea>
      </div>

      <button type="submit" class="btn btn-primary mt-3">Submit</button>

    </form>

    <asp:Button 
    ID="btnBack" 
    runat="server" 
    CssClass="btn btn-secondary mt-3" 
    Text="Back to Home" 
    OnClick="btnBack_Click" 
    UseSubmitBehavior="false" 
    CausesValidation="false" />

  </div>

</asp:Content>
