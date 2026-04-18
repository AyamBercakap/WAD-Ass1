<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Receipt.aspx.cs" Inherits="Ass1.Receipt" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Receipt - Ticket Confirmation</title>
    <link rel="stylesheet" type="text/css" href="receipt.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="receipt-container">
            <div class="receipt-card">
                <div class="receipt-header">
                    <h2>RECEIPT</h2>
                </div>
                
                <div class="receipt-body">
                    <div class="dest-info">
                        <strong>Destination:</strong> 
                        <asp:Label ID="locHead" runat="server" />
                    </div>

                    <asp:Repeater ID="ReceiptRepeater" runat="server">
                        <HeaderTemplate>
                            <div class="ticket-row ticket-header-row">
                                <span>Seat Selection</span>
                                <span>Price</span>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="ticket-row">
                                <span>Seat <%# Eval("Seat") %></span>
                                <span>RM <%# Eval("Price", "{0:N2}") %></span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <div class="total-row">
                        <span>TOTAL</span>
                        <asp:Label ID="lblTot" runat="server" />
                    </div>

                    <div class="actions">
                        <a href="javascript:window.print()" class="btn-print">Print Ticket</a>
                        <a href="index.aspx" class="back-link">Return to Home</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>