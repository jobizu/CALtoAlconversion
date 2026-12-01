page 75060 "Procurement Plan Schedule"
{
    Editable = false;
    SourceTable = "PP Purchase Activity Schedule";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("PP Entry"; "PP Entry")
                {
                }
                field("Planning Category"; "Planning Category")
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
                field("Activity Code"; "Activity Code")
                {
                }
                field("Planned Days"; "Planned Days")
                {
                }
                field("Actual Days"; "Actual Days")
                {
                }
                field("Planned Dates"; "Planned Dates")
                {
                }
                field("Actual Dates"; "Actual Dates")
                {
                }
            }
        }
    }

    var
        PurchaseActivityPlanNo: Code[20];
        PurchaseActivityPlanNoVisible: Boolean;
        PurchaseActivityPlanLineNoVisible: Boolean;

    procedure SetPurchaseActivityNo(No: Code[20])
    begin
        PurchaseActivityPlanNo := No;
    end;

    procedure SetPurchaseActivityNoVisible(NewJobNoVisible: Boolean)
    begin
        PurchaseActivityPlanNoVisible := NewJobNoVisible;
    end;

    procedure SetPurchaseActivityLineNoVisible(NewJobTaskNoVisible: Boolean)
    begin
        PurchaseActivityPlanLineNoVisible := NewJobTaskNoVisible;
    end;
}
