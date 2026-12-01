page 69203 "HR Disciplinary Cases SF"
{
    SourceTable = "HR Disciplinary Cases";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Employee No"; "Employee No")
                {
                    Visible = false;
                }
                field("Case Number"; "Case Number")
                {
                }
                field("Date of Complaint"; "Date of Complaint")
                {
                }
                field(Status; Status)
                {
                }
                field(Selected; Selected)
                {
                }
                field("Type of Disciplinary Case"; "Type of Disciplinary Case")
                {
                    Caption = 'Type of Offense';
                }
                field("Case Description"; "Case Description")
                {
                }
                field("Case Discussion"; "Case Discussion")
                {
                }
                field("Mode of Lodging the Complaint"; "Mode of Lodging the Complaint")
                {
                }
                field("Accuser Is Staff"; "Accuser Is Staff")
                {
                }
                field(Accuser; Accuser)
                {
                }
                field("Witness #1"; "Witness #1")
                {
                }
                field("Witness #2"; "Witness #2")
                {
                }
                field("Recommended Action"; "Recommended Action")
                {
                }
                field("Action Taken"; "Action Taken")
                {
                }
                field("Support Documents"; "Support Documents")
                {
                }
                field("Policy Guidlines In Effect"; "Policy Guidlines In Effect")
                {
                }
                field(Recomendations; Recomendations)
                {
                }
                field("HR/Payroll Implications"; "HR/Payroll Implications")
                {
                    Caption = '% of HR/Payroll Implications';
                }
                field("Disciplinary Remarks"; "Disciplinary Remarks")
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
    }
}
