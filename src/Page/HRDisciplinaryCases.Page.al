page 69200 "HR Disciplinary Cases"
{
    SourceTable = Employee;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1102755000)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field(EmpNames; EmpNames)
                {
                    Caption = 'Name';
                    Importance = Promoted;
                    Editable = false;
                }
                field("Job Title"; "Job Title")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field(Gender; Gender)
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field("Postal Address"; "Postal Address")
                {
                    Editable = false;
                }
                field("Post Code"; "Post Code")
                {
                    Editable = false;
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                    Editable = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Enabled = false;
                    Editable = false;
                }
            }
            part(Control1102755020; "HR Disciplinary Cases SF")
            {
                SubPageLink = "Employee No" = field("No.");
                Caption = 'Case Details';
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000001; Outlook)
            {
            }
            systempart(Control1000000002; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755021)
            {
                Caption = 'Functions';
                action(Action1102755022)
                {
                    Caption = '&Mark as Closed/Open';

                    trigger OnAction()
                    begin
                        HRDisciplinary.RESET;
                        HRDisciplinary.SETRANGE(HRDisciplinary.Selected,TRUE);
                        HRDisciplinary.SETRANGE(HRDisciplinary."Employee No","No.");
                        IF HRDisciplinary.FIND('-')THEN
                         BEGIN

                         //ENSURE SELECTED RECORDS DO NOT EXCEED ONE
                         Number:=0;
                         Number:=HRDisciplinary.COUNT;
                         IF Number > 1 THEN
                         BEGIN
                         ERROR('You cannot have more than one application selected');
                        // ERROR(FORMAT(Number)+' applications selected');

                         END;
                                IF HRDisciplinary.Status=HRDisciplinary.Status::Open THEN BEGIN
                                HRDisciplinary.Status:=HRDisciplinary.Status::Closed;
                                HRDisciplinary.MODIFY;
                                HRDisciplinary."Closed By":=USERID;
                                END ELSE BEGIN
                                HRDisciplinary.Status:=HRDisciplinary.Status::Open;
                                HRDisciplinary.MODIFY;
                                HRDisciplinary."Closed By":=USERID;
                                END;

                        END ELSE BEGIN
                        ERROR('No disciplinary case selected');
                        END;
                    end;
                }
                action(Action2)
                {
                    RunObject = page "Employee Discplinary Documents";
                    Caption = 'Attachments';
                    RunPageLink = "Doc No." = field("No.");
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

    var
        HREmp: Record Employee;
        EmpNames: Text[40];
        HRDisciplinary: Record "HR Disciplinary Cases";
        Number: Integer;

    trigger OnAfterGetRecord()
    begin
        HREmp.RESET;
        IF HREmp.GET("No.") THEN
        BEGIN
        EmpNames:=HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";
        END ELSE BEGIN
        EmpNames:='';
        END;
    end;
}
