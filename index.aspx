<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Ass1.index" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Train Tickets</title>
    <link rel="stylesheet" type="text/css" href="Main.css" />
    <style type="text/css">
        .auto-style1 { width: 100%; }
        .carriage-tabs { margin: 8px 0; }
        .carriage-tab { margin-right: 6px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td colspan="3" class="title-cell"><h2>Order Your Train Tickets Here</h2></td>
            </tr>
            <tr>
                <td class="list-cell">
                    <div class="custom-select-wrapper">
                        <label class="dropdown-label">Select Location</label>
                        <div class="custom-select">
                            <asp:DropDownList ID="Loc" runat="server">
                                <asp:ListItem Selected="True">Location</asp:ListItem>
                                <asp:ListItem>Wordington Island</asp:ListItem>
                                <asp:ListItem>Bolehland</asp:ListItem>
                                <asp:ListItem>Lost</asp:ListItem>
                                <asp:ListItem>Clifford</asp:ListItem>
                                <asp:ListItem>Worcestershire Sauce</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="custom-select-wrapper">
                        <label class="dropdown-label">Select Carriage</label>
                        <div class="custom-select">
                            <asp:DropDownList ID="CarriageList" runat="server"
                                AutoPostBack="true" OnSelectedIndexChanged="CarriageList_SelectedIndexChanged">
                                <asp:ListItem Selected="True">Carriage</asp:ListItem>
                                <asp:ListItem>A</asp:ListItem>
                                <asp:ListItem>B</asp:ListItem>
                                <asp:ListItem>C</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="carriage-tabs">
                        <asp:PlaceHolder ID="phCarriageTabs" runat="server" Visible="false"/>
                    </div>
                </td>
                <td></td>
                <td class="btn-cell">
                    <asp:Button ID="Submit" runat="server" OnClick="ButtonOnClick" Text="Order Tickets" CssClass="btn" />
                </td>
            </tr>

            <tr>
                <td colspan="3">
                    <div class="carriage">
                        <asp:Repeater ID="RepeaterTop" runat="server">
                            <ItemTemplate>
                                <label class="seat">
                                    <asp:HiddenField ID="hfSeatNumber" runat="server" Value='<%# Eval("SeatNum") + Eval("Carriage").ToString() %>' />
                                    <asp:CheckBox CssClass="hidden-check" ID="SeatCheck" runat="server" />
                                    <svg class="svg" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 91 89.3">
                                        <g>
                                            <path class="cls-1" d="M87.7,12.45a8.39,8.39,0,0,0-8.2-6.6H36.9a8.38,8.38,0,0,0-8.2,6.5h-17A6.77,6.77,0,0,0,5,19.05v61.7a6.62,6.62,0,0,0,6.7,6.6H28.6a8.28,8.28,0,0,0,8.2,6.8H79.5a8.35,8.35,0,0,0,8-5.8,8.26,8.26,0,0,0,7.5-8.2V20.55A8.29,8.29,0,0,0,87.7,12.45ZM36.9,8.75H79.6a5.4,5.4,0,0,1,5.2,3.8,8.34,8.34,0,0,0-6.3,6.8H36.9a5.3,5.3,0,1,1,0-10.6Zm-8.2,75.7h-17a3.78,3.78,0,0,1-3.8-3.7V19.05a3.71,3.71,0,0,1,3.8-3.7H28.6a8.29,8.29,0,0,0,8.2,7H78.2v55.5H36.9A8.11,8.11,0,0,0,28.7,84.45Zm50.8,6.9H36.9a5.3,5.3,0,1,1,0-10.6H78.4a8.21,8.21,0,0,0,6.2,7.4A5.75,5.75,0,0,1,79.5,91.35Zm12.6-11.2a5.4,5.4,0,0,1-10.8,0V20.55a5.4,5.4,0,0,1,10.8,0Z" transform="translate(-4.5 -5.35)"/>
                                            <polyline class="cls-2" points="3.4 79.1 45.5 62.9 45.5 61 45.5 26.8 45.5 26.8 2.6 11.3"/>
                                            <text class="cls-3" x="40" y="48">
                                                <%# Eval("SeatNum") %><tspan class="cls-4"><%# Eval("Carriage") %></tspan>
                                            </text>
                                        </g>
                                    </svg>
                                </label>
                            </ItemTemplate>
                        </asp:Repeater>

                        <div class="aisle"></div>

                        <asp:Repeater ID="RepeaterBottom" runat="server">
                            <ItemTemplate>
                                <label class="seat">
                                    <asp:HiddenField ID="hfSeatNumber" runat="server" Value='<%# Eval("SeatNum") + Eval("Carriage").ToString() %>' />
                                    <asp:CheckBox CssClass="hidden-check" ID="SeatCheck" runat="server" />
                                    <svg class="svg" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 91 89.3">
                                        <g>
                                            <path class="cls-1" d="M87.7,12.45a8.39,8.39,0,0,0-8.2-6.6H36.9a8.38,8.38,0,0,0-8.2,6.5h-17A6.77,6.77,0,0,0,5,19.05v61.7a6.62,6.62,0,0,0,6.7,6.6H28.6a8.28,8.28,0,0,0,8.2,6.8H79.5a8.35,8.35,0,0,0,8-5.8,8.26,8.26,0,0,0,7.5-8.2V20.55A8.29,8.29,0,0,0,87.7,12.45ZM36.9,8.75H79.6a5.4,5.4,0,0,1,5.2,3.8,8.34,8.34,0,0,0-6.3,6.8H36.9a5.3,5.3,0,1,1,0-10.6Zm-8.2,75.7h-17a3.78,3.78,0,0,1-3.8-3.7V19.05a3.71,3.71,0,0,1,3.8-3.7H28.6a8.29,8.29,0,0,0,8.2,7H78.2v55.5H36.9A8.11,8.11,0,0,0,28.7,84.45Zm50.8,6.9H36.9a5.3,5.3,0,1,1,0-10.6H78.4a8.21,8.21,0,0,0,6.2,7.4A5.75,5.75,0,0,1,79.5,91.35Zm12.6-11.2a5.4,5.4,0,0,1-10.8,0V20.55a5.4,5.4,0,0,1,10.8,0Z" transform="translate(-4.5 -5.35)"/>
                                            <polyline class="cls-2" points="3.4 79.1 45.5 62.9 45.5 61 45.5 26.8 45.5 26.8 2.6 11.3"/>
                                            <text class="cls-3" x="40" y="48">
                                                <%# Eval("SeatNum") %><tspan class="cls-4"><%# Eval("Carriage") %></tspan>
                                            </text>
                                        </g>
                                    </svg>
                                </label>
                            </ItemTemplate>
                        </asp:Repeater>
                    <div>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>