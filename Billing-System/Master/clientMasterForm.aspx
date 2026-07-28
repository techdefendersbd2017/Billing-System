<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="clientMasterForm.aspx.cs" Inherits="Billing_System.Master.clientMasterForm" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Master Form</title>

    <!-- tailwind css link -->
    <script src="https://cdn.tailwindcss.com"></script>

</head>
<body>
    <form id="form1" runat="server" class="min-h-screen p-2 mt-2">
        <div class="max-w-[1320px] w-full m-auto rounded-lg border">

            <div class="bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white rounded-t-lg px-4 py-2">
                <p class="text-xl mb-1 text-center font-medium">Customer Master Form</p>
            </div>

            <div class="bg-gradient-to-br from-slate-100 via-white to-blue-100 shadow-xl rounded-b-lg px-4 py-4 pt-6">
                <asp:HiddenField ID="hfUserId" runat="server" />

                <%-- main container --%>
                <div class="grid grid-cols-12 gap-x-3 gap-y-2 h-full max-w-[1024px] block mx-auto">

                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Customer Id*</label>
                        <asp:TextBox ID="txtCustomerId" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Customer Type*</label>
                        <asp:DropDownList ID="ddlCustomerType" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10">
                            <asp:ListItem Value="" class="">-- Select Customer Type --</asp:ListItem>
                            <asp:ListItem Value="Walking Customer">Walking Customer</asp:ListItem>
                            <asp:ListItem Value="Regular Customer">Regular Customer</asp:ListItem>
                            <asp:ListItem Value="Corporate Customer">Corporate Customer</asp:ListItem>
                            <asp:ListItem Value="Wholesale Customer">Wholesale Customer</asp:ListItem>
                            <asp:ListItem Value="Retail Customer">Retail Customer</asp:ListItem>
                            <asp:ListItem Value="Dealer">Dealer</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Customer Name*</label>
                        <asp:TextBox ID="txtCustomerName" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Phone No*</label>
                        <asp:TextBox ID="txtPhoneNo" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Email*</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Opening Banalce*</label>
                        <asp:TextBox ID="txtOpeningBalance" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap text-sm font-medium">Address*</label>
                        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="2" CssClass="w-full border rounded outline-none border-gray-400 px-2 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap text-sm font-medium">Remarks*</label>
                        <asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="2" CssClass="w-full border rounded outline-none border-gray-400 px-2 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>


                    <!--below  btn -->

                    <div class="col-span-12 flex gap-3 mt-3 justify-end items-end w-full pb-4">

                        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="rounded bg-[#16A34A] hover:bg-[#15803D] text-white px-4 py-1 shadow-sm cursor-pointer transition delay-150 duration-300 ease-in-out text-sm font-medium" />


                        <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="rounded bg-[#2563EB] hover:bg-[#1D4ED8] text-white px-4 py-1 shadow-sm cursor-pointer transition delay-150 duration-300 ease-in-out text-sm font-medium" />

                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="rounded bg-[#F43F5E] hover:bg-[#E11D48] text-white px-4 py-1 shadow-sm cursor-pointer transition delay-150 duration-300 ease-in-out text-sm font-medium" />
                    </div>

                </div>
            </div>
        </div>
    </form>
</body>
</html>















