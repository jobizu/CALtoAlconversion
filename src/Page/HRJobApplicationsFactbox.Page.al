page 69256 "HR Job Applications Factbox"
{
    SourceTable = "HR Job Applications";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            field(GeneralInfo; GeneralInfo)
            {
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Application No"; "Application No")
            {
            }
            field("Date Applied"; "Date Applied")
            {
            }
            field("First Name"; "First Name")
            {
            }
            field("Middle Name"; "Middle Name")
            {
            }
            field("Last Name"; "Last Name")
            {
            }
            field(Qualified; Qualified)
            {
            }
            field("Interview Invitation Sent"; "Interview Invitation Sent")
            {
            }
            field("ID Number"; "ID Number")
            {
            }
            field(PersonalInfo; PersonalInfo)
            {
                Style = Strong;
                StyleExpr = TRUE;
            }
            field(Status; Status)
            {
            }
            field(Age; Age)
            {
            }
            field("Marital Status"; "Marital Status")
            {
            }
            field(CommunicationInfo; CommunicationInfo)
            {
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Cell Phone Number"; "Cell Phone Number")
            {
                ExtendedDatatype = PhoneNo;
            }
            field("E-Mail"; "E-Mail")
            {
                ExtendedDatatype = EMail;
            }
            field("Work Phone Number"; "Work Phone Number")
            {
                ExtendedDatatype = PhoneNo;
            }
        }
    }

    var
        GeneralInfo: Label 'General Applicant Information';
        PersonalInfo: Label 'Personal Infomation';
        CommunicationInfo: Label 'Communication Information';
}
