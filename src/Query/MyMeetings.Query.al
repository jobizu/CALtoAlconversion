query 50040 "My Meetings"
{

    elements
    {
        dataitem(Vendor; Vendor)
        {
            column(No; "No.")
            {
            }
            dataitem(Committee_Board_Members; "Committee Board Members")
            {
                DataItemLink = "Director No" = Vendor."No.";
                column(Committee; Committee)
                {
                }
                dataitem(Board_Meetings; "Board Meetings")
                {
                    DataItemLink = "Meeting group Code" = Committee_Board_Members.Committee;
                    column(MeetingNo; No)
                    {
                    }
                    column(Title; Title)
                    {
                    }
                    column(Start_date; "Start date")
                    {
                    }
                    column(Start_time; "Start time")
                    {
                    }
                    column(End_Date; "End Date")
                    {
                    }
                    column(End_time; "End time")
                    {
                    }
                    column(Venue_Location; "Venue/Location")
                    {
                    }
                }
            }
        }
    }
}
