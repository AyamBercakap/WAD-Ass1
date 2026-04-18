using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Ass1
{
    public partial class Receipt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string location = null;
                List<string> selected = null;

                if (PreviousPage != null)
                {
                    var prev = PreviousPage as index;
                    location = prev?.SelectedLocation;
                    selected = prev?.SelectedSeats;
                }

                selected = selected ?? (Session["SelectedSeats"] as List<string>) ?? new List<string>();
                location = location ?? (Session["Location"] as string) ?? "Unknown";

                var rows = selected.Select(s =>
                {
                    // Extract carriage letter (last character of the seat string, e.g., "39A" -> "A")
                    var car = !string.IsNullOrEmpty(s) ? s[s.Length - 1].ToString() : "A";
                    var price = Calc(location, car);
                    return new { Seat = s, Price = price };
                }).ToList();

                decimal total = rows.Sum(r => r.Price);

                ReceiptRepeater.DataSource = rows;
                ReceiptRepeater.DataBind();
                locHead.Text = location;
                lblTot.Text = "RM " + total.ToString("N2");
            }
        }

        private decimal Calc(string loc, string car)
        {
            decimal p = 0;

            switch (loc)
            {
                case "Wordington Island": p += 5.0m; break;
                case "Bolehland": p += 5.0m; break;
                case "Lost": p += 7.0m; break;
                case "Clifford": p += 9.0m; break;
                case "Worcestershire Sauce": p += 12.0m; break;
                default: break;
            }

            switch (car)
            {
                case "A": p *= 1.5m; break;
                case "B": p *= 1.2m; break;
                default: break;
            }

            return p;
        }
    }
}