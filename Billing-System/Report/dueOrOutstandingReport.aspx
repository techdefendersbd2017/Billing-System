<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dueOrOutstandingReport.aspx.cs" Inherits="Billing_System.Report.dueOrOutstandingReport" %>



<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Due/Outstanding Report</title>

    <!-- tailwind css link -->
    <script src="https://cdn.tailwindcss.com"></script>

</head>
<body>
    <form id="form1" runat="server" class="min-h-screen p-2 mt-2">
        <div class="max-w-[1320px] w-full m-auto rounded-lg border">

            <div class="bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white rounded-t-lg px-4 py-2">
                <p class="text-xl mb-1 text-center font-medium">Due/Outstanding Report</p>
            </div>

            <div class="bg-gradient-to-br from-slate-100 via-white to-blue-100 shadow-xl rounded-b-lg px-4 py-4 pt-6">
                <asp:HiddenField ID="hfUserId" runat="server" />

                <%-- main container --%>

                <div class="grid grid-cols-12 gap-x-3 gap-y-2 h-full max-w-[1024px] block mx-auto">

                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Customer Name*</label>
                        <asp:TextBox ID="txtCustomerName" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Total Amount*</label>
                        <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Total Paid*</label>
                        <asp:TextBox ID="txtTotalPaid" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Total Due*</label>
                        <asp:TextBox ID="txtTotalDue" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap font-medium text-sm">Last Payment Date*</label>
                        <asp:TextBox ID="txtLastPaymentDate" runat="server" TextMode="Date" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>



                    <!--below  btn -->

                    <div class="col-span-12 flex gap-3 mt-3 justify-end items-end w-full pb-4">

                        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="rounded bg-[#16A34A] hover:bg-[#15803D] text-white px-4 py-1 shadow-sm cursor-pointer transition delay-150 duration-300 ease-in-out text-sm font-medium" />

                    </div>

                </div>
            </div>

        </div>
    </form>
</body>
</html>
















