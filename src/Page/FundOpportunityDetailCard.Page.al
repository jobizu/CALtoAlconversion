page 59056 "Fund Opportunity Detail Card"
{
    Editable = false;
    SourceTable = "Funding Oportunity";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                }
                field(Name; Name)
                {
                }
                field("Donor Type"; "Donor Type")
                {
                }
                field("Donor No"; "Donor No")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Date Awarded"; "Date Awarded")
                {
                }
                field("Total Amount Applied"; "Total Amount Applied")
                {
                }
                field(Closed; Closed)
                {
                }
                field(Open; Open)
                {
                }
                field(Status; Status)
                {
                }
                field("Donor Name"; "Donor Name")
                {
                }
                field("Eligibility Criteria"; "Eligibility Criteria")
                {
                }
            }
            part(Control15; "Grant Applicants subform")
            {
                SubPageLink = "Fund Opportunity" = field(No);
            }
        }
    }
}
