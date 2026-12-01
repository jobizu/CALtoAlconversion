page 65090 "Submitted External Proposals"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Grant Funding Application";
    DelayedInsert = false;
    SourceTableView = where("Approval Status" = filter(Released), "Grant Class" = const(External), "Application Status" = filter(<> Won | Lost));
    PageType = List;
    CardPageId = "Grant Funding App Card-Award";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Application No"; "Application No")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("FOA ID"; "FOA ID")
                {
                }
                field(Description; Description)
                {
                }
                field("Opportunity  Title"; "Opportunity  Title")
                {
                }
                field("Call Type"; "Call Type")
                {
                }
                field("Grant Type"; "Grant Type")
                {
                }
                field("Justification for Application"; "Justification for Application")
                {
                }
                field("Research Center"; "Research Center")
                {
                }
                field("Primary Research Program ID"; "Primary Research Program ID")
                {
                }
                field("Primary Research Area"; "Primary Research Area")
                {
                }
                field("Requested Grant Amount(LCY)"; "Requested Grant Amount(LCY)")
                {
                }
                field("Awarded Grant Amount (LCY)"; "Awarded Grant Amount (LCY)")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Grant Admin Team Code"; "Grant Admin Team Code")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(Action19)
            {
                Caption = 'Close';
                ToolTip = 'Close all the actions that are related to your opportunities.';
                ApplicationArea = RelationshipMgmt;
                Promoted = true;
                Image = Close;
                PromotedCategory = Process;
                PromotedOnly = true;
                Scope = Repeater;

                trigger OnAction()
                begin
                    CloseOpportunity;
                end;
            }
        }
    }

    var
        OppNotStarted: Boolean;
        OppInProgress: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        CurrSalesCycleStage: Text;
}
