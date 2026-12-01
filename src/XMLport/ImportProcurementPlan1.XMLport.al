xmlport 70003 "Import Procurement Plan1"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Procurement Plan Entry"; "Procurement Plan Entry")
            {
                XmlName = 'ProcurementPlan';
                fieldelement(Plan; "Procurement Plan Entry"."Procurement Plan ID")
                {
                }
                fieldelement(PlanningCategory; "Procurement Plan Entry"."Planning Category")
                {
                }
                fieldelement(ResponsibilityCenter; "Procurement Plan Entry".Region)
                {
                }
                fieldelement(ProcurementType; "Procurement Plan Entry"."Procurement Type")
                {
                }
                fieldelement(Solicitationtype; "Procurement Plan Entry"."Solicitation Type")
                {
                }
                fieldelement(ProcurementMethod; "Procurement Plan Entry"."Procurement Method")
                {
                }
                fieldelement(FundingSource; "Procurement Plan Entry"."Funding Source ID")
                {
                }
                fieldelement(Quantity; "Procurement Plan Entry".Quantity)
                {
                }
                fieldelement(UnitCost; "Procurement Plan Entry"."Unit Cost")
                {
                }
                fieldelement(preferenceReservation; "Procurement Plan Entry"."Preference/Reservation Code")
                {
                }
                fieldelement(Directorate; "Procurement Plan Entry".Directorate)
                {
                }
                fieldelement(Department; "Procurement Plan Entry".Department)
                {
                }
                fieldelement(Constituency; "Procurement Plan Entry".Constituency)
                {
                }
                fieldelement(Road; "Procurement Plan Entry"."Road No.")
                {
                }

                trigger OnAfterInsertRecord()
                begin



                    PPEntry.RESET;
                    PPEntry.SETRANGE("Procurement Plan ID","Procurement Plan Entry"."Procurement Plan ID");
                    IF PPEntry.FINDSET THEN BEGIN
                      REPEAT
                      ProcurementPlanLines.RESET;
                      ProcurementPlanLines.SETRANGE("Procurement Plan ID","Procurement Plan Entry"."Procurement Plan ID");
                      ProcurementPlanLines.SETRANGE("Planning Category","Procurement Plan Entry"."Planning Category");
                      IF NOT ProcurementPlanLines.FINDSET THEN BEGIN
                      ProcurementPlanLines.INIT;
                      ProcurementPlanLines.VALIDATE(ProcurementPlanLines."Procurement Plan ID","Procurement Plan Entry"."Procurement Plan ID");
                      ProcurementPlanLines."PP Line No":=LineNo+1;
                      ProcurementPlanLines.VALIDATE("Planning Category","Procurement Plan Entry"."Planning Category");
                      ProcurementPlanLines.VALIDATE("Procurement Type","Procurement Plan Entry"."Procurement Type");
                      ProcurementPlanLines.VALIDATE("Solicitation Type","Procurement Plan Entry"."Solicitation Type");
                      ProcurementPlanLines.VALIDATE("Procurement Method","Procurement Plan Entry"."Procurement Method");
                      ProcurementPlanLines.VALIDATE("Primary Source of Funds","Procurement Plan Entry"."Funding Source ID");
                       ProcurementPlanLines.INSERT(TRUE);
                       LineNo+=1;
                       END;
                       UNTIL PPEntry.NEXT=0;
                      END;

                end;
            }

            trigger OnAfterAssignVariable()
            begin
                ProcurementPlanLines.RESET;
                IF ProcurementPlanLines.FINDLAST THEN
                  LineNo:=ProcurementPlanLines."PP Line No"+1;
            end;
        }
    }

    var
        ProcurementPlanLines: Record "Procurement Plan Lines";
        PPEntry: Record "Procurement Plan Entry";
        PPActivity: Record "Procurement Activity Code";
        PPPlanActivity: Record "PP Purchase Activity Schedule";
        LineNo: Integer;

    trigger OnPostXMLport()
    begin
        MESSAGE('Procurement Plan Imported Successfully');
    end;
}
