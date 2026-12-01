table 69507 "Case Details"
{

    fields
    {
        field(1; "Case No"; Code[20])
        {
        }
        field(2; "Case Type"; Option)
        {
            OptionCaption = ' ,Enquiry,Request,Appreciation,Complaint,Criticism,Payment,Receipt,Loan Form,Housing';
            OptionMembers = " ",Enquiry,Request,Appreciation,Complaint,Criticism,Payment,Receipt,"Loan Form",Housing;
        }
        field(3; "Case Details"; Text[100])
        {
        }
    }
    keys
    {
        key(Key1; "Case No", "Case Type", "Case Details")
        {
            Clustered = true;
        }
    }
}
