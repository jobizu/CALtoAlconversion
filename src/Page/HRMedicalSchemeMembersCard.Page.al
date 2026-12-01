page 69265 "HR Medical Scheme Members Card"
{
    SourceTable = "HR Insurance Scheme Members";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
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
                }
                field("Scheme Join Date"; "Scheme Join Date")
                {
                }
                field("Scheme Anniversary"; "Scheme Anniversary")
                {
                }
                field("Out-Patient Limit"; "Out-Patient Limit")
                {
                }
                field("Cumm.Amount Spent Out"; "Cumm.Amount Spent Out")
                {
                }
                field("Balance Out- Patient"; "Balance Out- Patient")
                {
                }
                field("In-patient Limit"; "In-patient Limit")
                {
                }
                field("Cumm.Amount Spent"; "Cumm.Amount Spent")
                {
                }
                field("Balance In- Patient"; "Balance In- Patient")
                {
                }
                field("Maximum Cover"; "Maximum Cover")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action2)
            {
                Caption = '&Functions';
                action(Action1)
                {
                    Caption = 'Medical Claims';
                    Promoted = true;
                    Image = PersonInCharge;
                    PromotedCategory = Category4;
                }
            }
        }
    }

    var
        objSchMembers: Record "HR Insurance Scheme Members";
        objScmDetails: Record "HR Medical Schemes";
        decInPatientBal: Decimal;
        Medscheme: Record "HR Medical Schemes";

    trigger OnInit()
    begin

        Medscheme.RESET;
        Medscheme.SETRANGE(Medscheme."Scheme No","Scheme No");
         IF Medscheme.FIND('-') THEN BEGIN
        "Out-Patient Limit":=Medscheme."Out-patient limit";
        "In-patient Limit":=Medscheme."In-patient limit";
        "Balance In- Patient":="In-patient Limit"-"Cumm.Amount Spent";
        "Balance Out- Patient":="Out-Patient Limit"-"Cumm.Amount Spent Out";
         END;
    end;

    trigger OnOpenPage()
    begin
        Medscheme.RESET;
        Medscheme.SETRANGE(Medscheme."Scheme No","Scheme No");
         IF Medscheme.FIND('-') THEN BEGIN
        "Out-Patient Limit":=Medscheme."Out-patient limit";
        "In-patient Limit":=Medscheme."In-patient limit";
        "Balance In- Patient":="In-patient Limit"-"Cumm.Amount Spent";
        "Balance Out- Patient":="Out-Patient Limit"-"Cumm.Amount Spent Out";
         END;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        Medscheme.RESET;
        Medscheme.SETRANGE(Medscheme."Scheme No","Scheme No");
         IF Medscheme.FIND('-') THEN BEGIN
        "Out-Patient Limit":=Medscheme."Out-patient limit";
        "In-patient Limit":=Medscheme."In-patient limit";
        "Balance In- Patient":="In-patient Limit"-"Cumm.Amount Spent";
        "Balance Out- Patient":="Out-Patient Limit"-"Cumm.Amount Spent Out";
         END;
    end;
}
