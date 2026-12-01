page 69263 "HR Medical Scheme Members List"
{
    SourceTable = "HR Insurance Scheme Members";
    SourceTableView = where("Employee Status" = const(Active), "Employee Type" = const(Normal));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Scheme No"; "Scheme No")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field(Designation; Designation)
                {
                }
                field(Department; Department)
                {
                    Visible = false;
                }
                field("Scheme Join Date"; "Scheme Join Date")
                {
                }
                field("Out-Patient Limit"; "Out-Patient Limit")
                {
                }
                field("In-patient Limit"; "In-patient Limit")
                {
                }
                field(Optical; Optical)
                {
                }
                field("Maternity CS"; "Maternity CS")
                {
                }
                field("Maternity Normal"; "Maternity Normal")
                {
                }
                field("Maximum Cover"; "Maximum Cover")
                {
                }
                field("Cumm.Amount Spent"; "Cumm.Amount Spent")
                {
                }
                field("No Of Dependants"; "No Of Dependants")
                {
                }
                field("Employee Status"; "Employee Status")
                {
                }
                field("Employee Type"; "Employee Type")
                {
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(Action1000000005)
            {
                RunObject = page "HR Employee Kin";
                Caption = 'Dependants';
                RunPageLink = "No." = field("Employee No");
                Promoted = true;
                PromotedIsBig = true;
                Image = Relatives;
                PromotedCategory = Category4;
            }
        }
    }
}
