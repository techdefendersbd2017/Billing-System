<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LogIn.aspx.cs" Inherits="Billing_System.LogIn.LogIn" %>




<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Log In Form</title>

    <!-- tailwind css link -->
    <script src="https://cdn.tailwindcss.com"></script>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" />

</head>
<body>
    <form id="form1" runat="server" class="min-h-screen p-2 mt-2">
        <div class="max-w-[1320px] w-full m-auto rounded-lg border">

            <div class="bg-gradient-to-r from-blue-600 via-indigo-600 to-cyan-600 text-white rounded-t-lg px-4 py-2">
                <p class="text-xl mb-1 text-center font-medium">Billing System Log In</p>
            </div>

            <div class="bg-gradient-to-br from-slate-100 via-white to-blue-100 shadow-xl rounded-b-lg px-4 py-4 pt-4">
                <asp:HiddenField ID="hfUserId" runat="server" />

                <%-- Invoice information --%>

                <div class="max-w-[540px] block mx-auto w-full mt-3 mb-1 flex flex-col gap-y-4">

                    <%-- for logo --%>
                    <div class="flex flex-col gap-y-1.5 items-center col-span-2 mt-1">
                        <div class="w-28 h-28  border border-gray-400  rounded-full overflow-hidden">
                            <asp:Image ID="Image1" runat="server" CssClass="object-cover w-full h-full" />
                        </div>
                        <asp:FileUpload
                            ID="imgLogo"
                            runat="server"
                            CssClass="hidden" />

                        <%-- backend theke logo asbe nahole manually image dite hobe akhanei--%>
                    </div>

                    <p class="whitespace-nowrap text-xl font-medium  text-center py-1.5 rounded">User Log In</p>
                </div>
                <div class="grid grid-cols-12 gap-x-3 gap-y-2 h-full max-w-[540px] block mx-auto mt-3">

                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap text-sm font-medium">User Name/Email*</label>
                        <asp:TextBox ID="txtUserNameOrEmail" placeholder="Enter Name or Email" runat="server" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>
                    </div>
                    <div class="flex flex-col gap-0.5 w-full col-span-12">
                        <label class="whitespace-nowrap text-sm font-medium">Password*</label>

                        <div class="relative">
                            <asp:TextBox ID="txtPassword" runat="server" placeholder="Enter Password" TextMode="Password" CssClass="w-full border rounded outline-none border-gray-400 px-2 h-10 focus:border-blue-500 shadow-sm transition delay-150 duration-150 ease-in-out"></asp:TextBox>

                            <i id="togglePassword" class="fa-solid fa-eye absolute right-3 top-1/2 -translate-y-1/2 cursor-pointer text-gray-500"></i>
                        </div>
                    </div>
                    <div class="flex justify-between items-center w-full col-span-12">
                        <div class="flex items-center gap-1">
                            <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="cursor-pointer accent-[#198754]" />
                            <asp:Label for="chkRememberMe" AssociatedControlID="chkRememberMe" runat="server" Text="Remember Me" CssClass="cursor-pointer"></asp:Label>
                        </div>
                        <div>
                            <asp:HyperLink ID="HyperLink1" NavigateUrl="#" CssClass="underline" runat="server">Forgot Password?</asp:HyperLink>
                        </div>
                    </div>



                    <!--below  btn -->

                    <div class="col-span-12 flex gap-3 mt-3 justify-end items-end w-full pb-4">

                        <asp:Button ID="btnLogIn" runat="server" Text="LogIn" CssClass="w-full rounded bg-[#16A34A] hover:bg-[#15803D] text-white px-4 py-1.5 shadow-sm cursor-pointer transition delay-150 duration-300 ease-in-out font-medium" />
                       
                    </div>
                </div>



            </div>
        </div>
    </form>

    <script>

        const password = document.getElementById("<%= txtPassword.ClientID %>");
        const eye = document.getElementById("togglePassword");

        eye.addEventListener("click", function () {

            if (password.type === "password") {

                password.type = "text";
                eye.classList.remove("fa-eye");
                eye.classList.add("fa-eye-slash");

            }
            else {

                password.type = "password";
                eye.classList.remove("fa-eye-slash");
                eye.classList.add("fa-eye");

            }

        });

    </script>
</body>
</html>















