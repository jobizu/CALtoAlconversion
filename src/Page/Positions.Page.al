page 69117 Positions
{
    Editable = false;
    SourceTable = "Company Jobs";
    PageType = List;
    CardPageId = Position;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Job ID"; "Job ID")
                {
                }
                field("Job Description"; "Job Description")
                {
                    Caption = 'Designation';
                }
                field(Grade; Grade)
                {
                }
                field("No of Posts"; "No of Posts")
                {
                }
                field("Occupied Positions"; "Occupied Positions")
                {
                }
                field("Vacant Positions"; "Vacant Positions")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Links)
            {
            }
            systempart(Control1000000009; Notes)
            {
            }
            systempart(Control1000000010; Outlook)
            {
            }
            systempart(Control1000000011; MyNotes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Job)
            {
                action(Action4)
                {
                    RunObject = page "Training Needs";
                    Caption = 'Training Needs';
                    RunPageLink = "No." = field("Job ID");
                    Promoted = true;
                    Image = TaskList;
                    PromotedCategory = Category5;
                }
                action(Action3)
                {
                    RunObject = page "Job Requirement Lines";
                    Caption = 'Requirements';
                    RunPageLink = "Job Id" = field("Job ID");
                    Promoted = true;
                    Image = Card;
                    PromotedCategory = Category5;
                }
                action(Action2)
                {
                    RunObject = page "Job Responsibilites";
                    Caption = 'Responsibilities';
                    RunPageLink = "Job ID" = field("Job ID");
                    Promoted = true;
                    Image = JobResponsibility;
                    PromotedCategory = Category5;
                }
                action(Action1)
                {
                    RunObject = page "Employee List-HR";
                    Caption = 'Occupants';
                    RunPageLink = "Job ID" = field("Job ID");
                    Promoted = true;
                    Image = ContactPerson;
                    PromotedCategory = Category5;
                }
                action(Action5)
                {
                    RunObject = page "Job Working Relationship";
                    Caption = 'Work Relationship';
                    RunPageLink = "Job ID" = field("Job ID");
                }
                action(Action8)
                {
                    RunObject = page "Hr Jobs Documents";
                    Caption = 'Attachments';
                    RunPageLink = "Doc No." = field("Job ID");
                    Promoted = true;
                    Visible = false;
                    Image = Attachments;
                    PromotedCategory = Category6;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        RESET;
         IF FIND('-') THEN BEGIN
          REPEAT
          CALCFIELDS("Occupied Positions");
          // MESSAGE('%1',"Occupied Position");
            "Vacant Positions":="No of Posts"-"Occupied Positions";
            IF ("Occupied Positions">"No of Posts") THEN
        "Vacant Positions":=0;
          MODIFY;
         UNTIL NEXT=0;
         END;
    end;
}
