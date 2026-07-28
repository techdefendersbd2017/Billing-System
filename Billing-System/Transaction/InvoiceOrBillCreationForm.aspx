<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InvoiceOrBillCreationForm.aspx.cs" Inherits="Billing_System.Transaction.InvoiceOrBillCreationForm" %>




<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Invoice/Bill Creation Form</title>

    <!-- tailwind css link -->
    <script src="https://cdn.tailwindcss.com"></script>

</head>
<body>
    <form id="form1" runat="server" class="min-h-screen p-2 mt-2">
        <div class="max-w-[1320px] w-full m-auto rounded-lg border">

            <div class="bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white rounded-t-lg px-4 py-2">
                <p class="text-xl mb-1 text-center font-medium">Invoice Entry</p>
            </div>

            <div class="bg-gradient-to-br from-slate-100 via-white to-blue-100 shadow-xl rounded-b-lg px-4 py-4 pt-6">
                <asp:HiddenField ID="hfUserId" runat="server" />

                <%-- Invoice information --%>

                <div class="max-w-[1024px] block mx-auto w-full mt-3 mb-1">
                    <p class="whitespace-nowrap text-sm font-medium bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white text-center italic py-1.5 rounded">Invoice Information</p>
                </div>
                <div class="grid grid-cols-12 gap-x-3 gap-y-2 h-full max-w-[1024px] block mx-auto">

                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Invoice No*</label>
                        <asp:TextBox ID="txtInvoiceNo" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Invoice Date*</label>
                        <asp:TextBox ID="txtInvoiceDate" runat="server" TextMode="Date" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Customer Name*</label>
                        <asp:TextBox
                            ID="txtCustomer"
                            runat="server"
                            list="categoryList"
                            placeholder="Search or Select Customer"
                            CssClass="w-full border border-gray-400 rounded px-2 h-10 outline-none focus:border-blue-500">
                        </asp:TextBox>

                        <datalist id="categoryList" class="w-full">

                            <%-- akhanei sob dropdown data thakbe nicher option er moto kore --%>

                            <%--<option value="Computer"></option>--%>
                        </datalist>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Phone No*</label>
                        <asp:TextBox ID="txtItemName" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap font-medium text-sm">Payment Method*</label>
                        <asp:TextBox
                            ID="txtpaymentMethod"
                            runat="server"
                            list="paymentMethod"
                            placeholder="Search or Select Customer"
                            CssClass="w-full border border-gray-400 rounded px-2 h-10 outline-none focus:border-blue-500">
                        </asp:TextBox>

                        <datalist id="paymentMethod" class="w-full">

                            <%-- akhanei sob dropdown data thakbe nicher option er moto kore --%>

                           <option value="Nagad"></option>
                           <option value="Bkash"></option>
                           <option value="Rocket"></option>
                           <option value="Card"></option>
                           <option value="Cash"></option>
                        </datalist>
                    </div>
                </div>








                <%-- Item Information --%>


                <div class="max-w-[1024px] block mx-auto w-full mt-3 mb-1">
                    <p class="whitespace-nowrap text-sm font-medium bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white text-center italic py-1.5 rounded">Item Information</p>
                </div>
                <div class="grid grid-cols-12 gap-x-3 gap-y-2 h-full max-w-[1024px] block mx-auto">

                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Product*</label>
                        <asp:TextBox
                            ID="txtProduct"
                            runat="server"
                            list="categoryList1"
                            placeholder="Search or Select Customer"
                            CssClass="w-full border border-gray-400 rounded px-2 h-10 outline-none focus:border-blue-500">
                        </asp:TextBox>

                        <datalist id="categoryList1" class="w-full">

                            <%-- akhanei sob dropdown data thakbe nicher option er moto kore --%>

                            <%--<option value="Computer"></option>--%>
                        </datalist>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Description*</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Quantity*</label>
                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Unit Price*</label>
                        <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Discount*</label>
                        <asp:TextBox ID="txtDiscount" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Vat/Tax*</label>
                        <asp:TextBox ID="txtVat" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap font-medium text-sm">Auto-Calculated*</label>
                        <asp:TextBox ID="txtAutoCalculated" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                </div>











                <%-- Summary Information --%>


                <div class="max-w-[1024px] block mx-auto w-full mt-3 mb-1">
                    <p class="whitespace-nowrap text-sm font-medium bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white text-center italic py-1.5 rounded">Summary Information</p>
                </div>
                <div class="grid grid-cols-12 gap-x-3 gap-y-2 h-full max-w-[1024px] block mx-auto">

                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Sub Total*</label>
                        <asp:TextBox ID="txtSubTotal" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Discount*</label>
                        <asp:TextBox ID="txtDiscount20" readOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Vat/Tax*</label>
                        <asp:TextBox ID="txtVatOrTax" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap text-sm font-medium">Grand Total*</label>
                        <asp:TextBox ID="txtGrandTotal" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Advanced Paid*</label>
                        <asp:TextBox ID="txtAdvancedPaid" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-6">
                        <label class="whitespace-nowrap font-medium text-sm">Due Amount*</label>
                        <asp:TextBox ID="txtDueAmount" ReadOnly="true" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>


                    <!--below  btn -->

                    <div class="col-span-12 flex gap-3 mt-3 justify-end items-end w-full pb-4">

                        <asp:Button ID="btnSaveOrPrint" runat="server" Text="Save/Save & Print" CssClass="rounded bg-[#16A34A] hover:bg-[#15803D] text-white px-4 py-1 shadow-sm cursor-pointer transition delay-150 duration-300 ease-in-out text-sm font-medium" />

                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="rounded bg-[#F43F5E] hover:bg-[#E11D48] text-white px-4 py-1 shadow-sm cursor-pointer transition delay-150 duration-300 ease-in-out text-sm font-medium" />
                    </div>

                </div>
            </div>

        </div>
    </form>
</body>
</html>















