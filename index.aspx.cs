using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Ass1
{
    public partial class index : System.Web.UI.Page
    {
        private const string SelectionsViewStateKey = "CarriageSelections";
        private const string CurrentCarriageKey = "CurrentCarriage";

        public string SelectedLocation => Loc.SelectedValue;

        // returns all selected carriage letters from the ListBox
        public List<string> SelectedCarriages
        {
            get
            {
                var list = new List<string>();
                foreach (ListItem li in CarriageList.Items)
                {
                    if (li.Selected)
                        list.Add(li.Value);
                }
                return list;
            }
        }

        // aggregate of all saved selections plus the current repeater selections
        public List<string> SelectedSeats
        {
            get
            {
                var dict = GetSelectionsDict();
                // include saved selections
                var all = new List<string>();
                foreach (var kvp in dict)
                    all.AddRange(kvp.Value);

                // include currently visible repeater items (in case user hasn't clicked Apply or switch)
                foreach (RepeaterItem item in RepeaterTop.Items)
                {
                    var cb = (CheckBox)item.FindControl("SeatCheck");
                    var hf = (HiddenField)item.FindControl("hfSeatNumber");
                    if (cb != null && cb.Checked && hf != null && !all.Contains(hf.Value))
                        all.Add(hf.Value);
                }
                foreach (RepeaterItem item in RepeaterBottom.Items)
                {
                    var cb = (CheckBox)item.FindControl("SeatCheck");
                    var hf = (HiddenField)item.FindControl("hfSeatNumber");
                    if (cb != null && cb.Checked && hf != null && !all.Contains(hf.Value))
                        all.Add(hf.Value);
                }

                return all;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string current = "A";

                // 2. Set the ViewState so the rest of the app knows we are looking at Carriage A
                ViewState[CurrentCarriageKey] = current;

                // 3. Populate the Repeater
                BindSeats(current);

                // 4. Build the tabs (this will be empty until the user selects carriages)
                EnsureCarriageTabs();
            }
        }

        // Called when the user changes selection in the CarriageList (no Apply required)
        protected void CarriageList_SelectedIndexChanged(object sender, EventArgs e)
        {
            SaveCurrentCarriageSelections();

            EnsureCarriageTabs();
            string first = SelectedCarriages.FirstOrDefault() ?? "A";
            ViewState[CurrentCarriageKey] = first;
            BindSeats(first);
        }
        protected void ApplyCarriages_Click(object sender, EventArgs e)
        {
            SaveCurrentCarriageSelections();
            EnsureCarriageTabs();

            string first = SelectedCarriages.FirstOrDefault() ?? "A";
            ViewState[CurrentCarriageKey] = first;
            BindSeats(first);
        }
        private void EnsureCarriageTabs()
        {
            phCarriageTabs.Controls.Clear();
            foreach (string car in SelectedCarriages)
            {
                var lb = new LinkButton
                {
                    ID = "tab_" + car,
                    Text = car,
                    CssClass = "carriage-tab",
                    CommandArgument = car
                };
                lb.Click += CarriageTab_Click;
                phCarriageTabs.Controls.Add(lb);
            }
        }

        private void CarriageTab_Click(object sender, EventArgs e)
        {
            SaveCurrentCarriageSelections();
            var lb = (LinkButton)sender;
            var car = lb.CommandArgument;
            ViewState[CurrentCarriageKey] = car;
            BindSeats(car);
        }

        private void SaveCurrentCarriageSelections()
        {
            var dict = GetSelectionsDict();
            var current = (string)(ViewState[CurrentCarriageKey] ?? SelectedCarriages.FirstOrDefault() ?? "A");
            var seats = new List<string>();

            foreach (RepeaterItem item in RepeaterTop.Items)
            {
                CheckBox cb = (CheckBox)item.FindControl("SeatCheck");
                HiddenField hf = (HiddenField)item.FindControl("hfSeatNumber");
                if (cb != null && cb.Checked && hf != null)
                    seats.Add(hf.Value);
            }
            foreach (RepeaterItem item in RepeaterBottom.Items)
            {
                CheckBox cb = (CheckBox)item.FindControl("SeatCheck");
                HiddenField hf = (HiddenField)item.FindControl("hfSeatNumber");
                if (cb != null && cb.Checked && hf != null)
                    seats.Add(hf.Value);
            }

            dict[current] = seats;
            ViewState[SelectionsViewStateKey] = dict;
        }

        // returns dictionary from ViewState: carriage -> selected seat ids
        private Dictionary<string, List<string>> GetSelectionsDict()
        {
            if (ViewState[SelectionsViewStateKey] is Dictionary<string, List<string>> d)
                return d;
            var newd = new Dictionary<string, List<string>>(StringComparer.OrdinalIgnoreCase);
            ViewState[SelectionsViewStateKey] = newd;
            return newd;
        }

        private void BindSeats(string carriageLetter)
        {
            RepeaterTop.DataSource = Enumerable.Range(1, 20)
                .Select(i => new { SeatNum = i, Carriage = carriageLetter })
                .ToList();
            RepeaterTop.DataBind();

            RepeaterBottom.DataSource = Enumerable.Range(21, 20)
                .Select(i => new { SeatNum = i, Carriage = carriageLetter })
                .ToList();
            RepeaterBottom.DataBind();
            var dict = GetSelectionsDict();
            List<string> saved;
            if (!dict.TryGetValue(carriageLetter, out saved))
                saved = new List<string>();

            foreach (RepeaterItem item in RepeaterTop.Items)
            {
                HiddenField hf = (HiddenField)item.FindControl("hfSeatNumber");
                CheckBox cb = (CheckBox)item.FindControl("SeatCheck");
                if (hf != null && cb != null)
                {
                    cb.Checked = saved.Contains(hf.Value);
                }
            }
            foreach (RepeaterItem item in RepeaterBottom.Items)
            {
                HiddenField hf = (HiddenField)item.FindControl("hfSeatNumber");
                CheckBox cb = (CheckBox)item.FindControl("SeatCheck");
                if (hf != null && cb != null)
                {
                    cb.Checked = saved.Contains(hf.Value);
                }
            }
        }

        protected void ButtonOnClick(object sender, EventArgs e)
        {
            if (Loc.SelectedValue == "Location" || CarriageList.SelectedValue == "Carriage")
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please select both a Location and a Carriage!');", true);
                return;
            }

            // 2. Seat Check (Optional: ensure they didn't pick 0 seats)
            var seats = SelectedSeats;
            if (seats.Count == 0)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please select at least one seat!');", true);
                return;
            }
            // save current visible selections first
            SaveCurrentCarriageSelections();

            Session["SelectedSeats"] = SelectedSeats;
            Session["Location"] = Loc.SelectedValue;
            Session["Carriages"] = SelectedCarriages; // store which carriages were booked
            Response.Redirect("~/Receipt.aspx");
        }
    }
}