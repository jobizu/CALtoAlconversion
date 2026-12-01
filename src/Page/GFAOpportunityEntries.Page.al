page 65096 "GFA Opportunity Entries"
{
    Editable = false;
    Caption = 'Opportunity Entries';
    ApplicationArea = RelationshipMgmt;
    SourceTable = "GFA Opportunity Entry";
    DataCaptionFields = "Contact No.", "Campaign No.", "Salesperson Code", "Sales Cycle Code", "Sales Cycle Stage", "Close Opportunity Code";
    PageType = List;
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Opportunity No."; "Opportunity No.")
                {
                    ToolTip = 'Specifies the number of the opportunity to which this entry applies.';
                    ApplicationArea = All;
                }
                field("Action Taken"; "Action Taken")
                {
                    ToolTip = 'Specifies the action that was taken when the entry was last updated. There are six options:';
                    ApplicationArea = RelationshipMgmt;
                }
                field(Active; Active)
                {
                    ToolTip = 'Specifies that the opportunity entry is active.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Date of Change"; "Date of Change")
                {
                    ToolTip = 'Specifies the date this opportunity entry was last changed.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Date Closed"; "Date Closed")
                {
                    ToolTip = 'Specifies the date that the opportunity was closed.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Days Open"; "Days Open")
                {
                    ToolTip = 'Specifies the number of days that the opportunity entry was open.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Sales Cycle Code"; "Sales Cycle Code")
                {
                    ToolTip = 'Specifies the code of the sales cycle to which the opportunity is linked.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Sales Cycle Stage Description"; "Sales Cycle Stage Description")
                {
                    ToolTip = 'Specifies a description of the sales cycle that is related to the task. The description is copied from the sales cycle card.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Previous Sales Cycle Stage"; "Previous Sales Cycle Stage")
                {
                    ToolTip = 'Specifies the sales cycle stage of the opportunity before this entry.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Estimated Value (LCY)"; "Estimated Value (LCY)")
                {
                    ToolTip = 'Specifies the estimated value of the opportunity entry.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Calcd. Current Value (LCY)"; "Calcd. Current Value (LCY)")
                {
                    ToolTip = 'Specifies the calculated current value of the opportunity entry.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Completed %"; "Completed %")
                {
                    ToolTip = 'Specifies the percentage of the sales cycle that has been completed for this opportunity entry.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Chances of Success %"; "Chances of Success %")
                {
                    ToolTip = 'Specifies the chances of success of the opportunity entry.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Probability %"; "Probability %")
                {
                    ToolTip = 'Specifies the probability of the opportunity resulting in a sale.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Close Opportunity Code"; "Close Opportunity Code")
                {
                    ToolTip = 'Specifies the code for closing the opportunity.';
                    ApplicationArea = RelationshipMgmt;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action5)
            {
                RunObject = page "Opportunity Card";
                Caption = 'Show Opportunity Card';
                ToolTip = 'Open the card for the opportunity.';
                ApplicationArea = RelationshipMgmt;
                RunPageLink = "No." = field("Opportunity No.");
                Promoted = true;
                Image = Opportunity;
                PromotedCategory = Process;
                RunPageMode = View;
                Scope = Repeater;
            }
            action("Delete Closed")
            {
                RunObject = report "Delete Opportunities";
                Caption = 'Delete Closed Entries';
                ToolTip = 'Find and delete closed opportunity entries.';
                ApplicationArea = All;
                Image = Delete;
            }
        }
    }
}
