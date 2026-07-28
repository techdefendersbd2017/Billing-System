<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="companySetupForm.aspx.cs" Inherits="Billing_System.Master.companySetupForm" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Company Setup Form</title>

    <!-- tailwind css link -->
    <script src="https://cdn.tailwindcss.com"></script>

</head>
<body>
    <form id="form1" runat="server" class="min-h-screen p-2 mt-2">
        <div class="max-w-[1320px] w-full m-auto rounded-lg border">

            <div class="bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white rounded-t-lg px-4 py-2">
                <p class="text-xl mb-1 text-center font-medium">Company Setup Form</p>
            </div>

            <div class="bg-gradient-to-br from-slate-100 via-white to-blue-100 shadow-xl rounded-b-lg px-4 py-4 pt-6">
                <asp:HiddenField ID="hfUserId" runat="server" />

                <%-- main container --%>
                <div class="grid grid-cols-12 gap-x-3 gap-y-1 h-full max-w-[1024px] block mx-auto">


                    <div class="col-span-12">
                        <div class="grid grid-cols-12 gap-3 w-full">
                            <div class="flex flex-col gap-y-2 h-full col-span-10 w-full">

                                <div class="flex flex-col gap-0.5 w-full">
                                    <label class="whitespace-nowrap text-sm font-medium">Company Name*</label>
                                    <asp:TextBox ID="txtPlanBoardName" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                                </div>
                                <div class="flex flex-col gap-0.5 w-full">
                                    <label class="whitespace-nowrap text-sm font-medium">Address*</label>
                                    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" CssClass="w-full border rounded outline-none border-gray-400 px-2 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                                </div>

                            </div>

                            <%-- for logo --%>
                            <div class="flex flex-col gap-y-1.5 items-center col-span-2 mt-1">
                                <div class="w-32 h-32  border border-gray-400  rounded-full overflow-hidden">
                                    <asp:Image ID="Image1" runat="server" CssClass="object-cover w-full h-full" />
                                </div>
                                <asp:FileUpload
                                    ID="imgLogo"
                                    runat="server"
                                    CssClass="hidden" />

                                <label for="imgLogo"
                                    class="rounded bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white px-4 py-1 cursor-pointer hover:bg-blue-700 w-full text-center w-full text-sm font-medium">
                                    Upload Logo
                                </label>

                            </div>
                        </div>
                    </div>

                    <div class="col-span-12 mt-1">
                        <div class="grid grid-cols-2 gap-x-3 gap-y-2">

                            <div class="flex flex-col gap-0.5 w-full">
                                <label class="whitespace-nowrap text-sm font-medium">Phone No*</label>
                                <asp:TextBox ID="txtPhoneNo" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                            </div>
                            <div class="flex flex-col gap-0.5 w-full">
                                <label class="whitespace-nowrap text-sm font-medium">Email*</label>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                            </div>

                            <div class="flex flex-col gap-0.5 w-full">
                                <label class="whitespace-nowrap text-sm font-medium">Website*</label>
                                <asp:TextBox ID="txtWebsite" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                            </div>
                            <div class="flex flex-col gap-0.5 w-full">
                                <label class="whitespace-nowrap text-sm font-medium">BIN/TIN No*</label>
                                <asp:TextBox ID="txtBinNo" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                            </div>
                            <div class="flex flex-col gap-0.5 w-full">
                                <label class="whitespace-nowrap text-sm font-medium">Default Currency*</label>
                                <asp:TextBox ID="txtDefaultCurrency" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                            </div>
                            <div class="flex flex-col gap-0.5 w-full">
                                <label class="whitespace-nowrap text-sm font-medium">Invoice No Prefix*</label>
                                <asp:TextBox ID="txtInvoiceNoPrefix" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                            </div>
                        </div>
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















