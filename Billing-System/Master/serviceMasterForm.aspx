<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="serviceMasterForm.aspx.cs" Inherits="Billing_System.Master.serviceMasterForm" %>



<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product/Service Master Form</title>

    <!-- tailwind css link -->
    <script src="https://cdn.tailwindcss.com"></script>

</head>
<body>
    <form id="form1" runat="server" class="min-h-screen p-2 mt-2">
        <div class="max-w-[1320px] w-full m-auto rounded-lg border">

            <div class="bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white rounded-t-lg px-4 py-2">
                <p class="text-2xl mb-1 text-center font-medium">Product/Service Master Form</p>
            </div>

            <div class="bg-gradient-to-br from-slate-100 via-white to-blue-100 shadow-xl rounded-b-lg px-4 py-4 pt-6">
                <asp:HiddenField ID="hfUserId" runat="server" />

                <%-- main container --%>
                <div class="grid grid-cols-12 gap-x-3 gap-y-2 h-full max-w-[1024px] block mx-auto">

                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Item Code/SKU*</label>
                        <asp:TextBox ID="txtItemCode" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Category*</label>
                        <asp:TextBox
                            ID="txtCategory"
                            runat="server"
                            list="categoryList"
                            placeholder="Search or Select Category"
                            CssClass="w-full border border-gray-400 rounded px-2 h-10 outline-none focus:border-blue-500">
                        </asp:TextBox>

                        <datalist id="categoryList" class="w-full">

                           <%-- akhanei sob dropdown data thakbe nicher option er moto kore --%>

                                <%--<option value="Computer"></option>--%>

                        </datalist>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Item Name*</label>
                        <asp:TextBox ID="txtItemName" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Unit*</label>
                        <asp:TextBox ID="txtUnit" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Unit Price*</label>
                        <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Vat/Tax*</label>
                        <asp:TextBox ID="txtVat" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap text-sm font-medium">Stock*</label>
                        <asp:TextBox ID="txtStock" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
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















