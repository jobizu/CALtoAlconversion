page 70112 "Disposal Bidders"
{
    SourceTable = "Disposal Bidders";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                Editable = EditableVar;
                field("Disposal No."; "Disposal No.")
                {
                    Visible = false;
                }
                field(Name; Name)
                {
                }
                field("Email Address"; "Email Address")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Contact Person"; "Contact Person")
                {
                }
                field("Physical Addess"; "Physical Addess")
                {
                }
                field(Award; Award)
                {

                    trigger OnValidate()
                    begin
                        DisposalBidders.RESET;
                        DisposalBidders.SETRANGE("Disposal No.",Rec."Disposal No.");
                        DisposalBidders.SETRANGE(Award,TRUE);
                        IF DisposalBidders.FINDFIRST THEN
                         IF DisposalBidders.COUNT=1 THEN
                           AwardEditable:=FALSE;
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action3)
            {
                action(Quotes)
                {
                    RunObject = page "Disposal Quotes per bidder";
                    RunPageLink = "Disposal No" = field("Disposal No.");
                }
            }
        }
    }

    var
        DisposalHeader: Record "Disposal Header";
        EditableVar: Boolean;
        DisposalBidders: Record "Disposal Bidders";
        AwardEditable: Boolean;

    local procedure FnDisposalBids()
    begin
        EditableVar:=TRUE;
        IF DisposalHeader.GET("Disposal No.") THEN
          IF DisposalHeader."Sales Order Created"=TRUE THEN
            EditableVar:=FALSE;
    end;

    trigger OnOpenPage()
    begin
        FnDisposalBids();
    end;

    trigger OnAfterGetRecord()
    begin
        FnDisposalBids();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        FnDisposalBids();
    end;
}
