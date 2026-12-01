page 75012 "Procurement Plan Entry"
{
    SourceTable = "Procurement Plan Entry";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Procurement Plan ID"; "Procurement Plan ID")
                {
                    Visible = ProcurementPlanNoVisible;
                }
                field("Entry No."; "Entry No.")
                {
                    Visible = ProcurementPlanLineNoVisible;
                }
                field("Planning Category"; "Planning Category")
                {
                }
                field("Work Plan Project ID"; "Work Plan Project ID")
                {
                }
                field("Workplan Task No."; "Workplan Task No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Solicitation Type"; "Solicitation Type")
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
                field("Preference/Reservation Code"; "Preference/Reservation Code")
                {
                }
                field("Funding Source ID"; "Funding Source ID")
                {
                }
                field("Requisition Product Group"; "Requisition Product Group")
                {
                }
                field("Procurement Use"; "Procurement Use")
                {
                }
                field("Invitation Notice Type"; "Invitation Notice Type")
                {
                }
                field("Planning Date"; "Planning Date")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Line Budget Cost"; "Line Budget Cost")
                {
                }
                field("Total Actual Costs"; "Total Actual Costs")
                {
                }
                field("Available Procurement Budget"; "Available Procurement Budget")
                {
                }
                field("Total Purchase Commitments"; "Total Purchase Commitments")
                {
                }
                field(Region; Region)
                {
                }
                field(Directorate; Directorate)
                {
                }
                field(Department; Department)
                {
                }
                field(Constituency; Constituency)
                {
                }
                field("Road No."; "Road No.")
                {
                }
                field("Road Name"; "Road Name")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Procurement Start Date"; "Procurement Start Date")
                {
                }
                field("Procurement End Date"; "Procurement End Date")
                {
                }
                field("Procurement Duration (Days)"; "Procurement Duration (Days)")
                {
                }
                field("Business Unit Code"; "Business Unit Code")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                }
                field("Budget Control Job No"; "Budget Control Job No")
                {
                }
                field("Budget Control Job Task No."; "Budget Control Job Task No.")
                {
                }
                field("Section Length(Km)"; "Section Length(Km)")
                {
                }
                field("Transferred from Item Budget"; "Transferred from Item Budget")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control37; Outlook)
            {
            }
            systempart(Control38; Notes)
            {
            }
            systempart(Control39; MyNotes)
            {
            }
            systempart(Control40; Links)
            {
            }
        }
    }

    var
        ProcurementPlanNo: Code[20];
        ProcurementPlanNoVisible: Boolean;
        ProcurementPlanLineNoVisible: Boolean;

    procedure SetProcurementNo(No: Code[20])
    begin
        ProcurementPlanNo := No;
    end;

    procedure SetProcurementNoVisible(NewJobNoVisible: Boolean)
    begin
        ProcurementPlanNoVisible := NewJobNoVisible;
    end;

    procedure SetProcuremntLineNoVisible(NewJobTaskNoVisible: Boolean)
    begin
        ProcurementPlanLineNoVisible := NewJobTaskNoVisible;
    end;

    trigger OnInit()
    begin
        //ProcurementPlanNoVisible:=TRUE;
    end;
}
