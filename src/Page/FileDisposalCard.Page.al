page 59123 "File Disposal Card"
{
    SourceTable = "File Disposal Voucher";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Document Status"; "Document Status")
                {
                    Editable = false;
                }
                field(Posted; Posted)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
            part(Control14; "File Disposal Lines")
            {
                SubPageLink = "Document No" = field(No);
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(Approvals)
            {
                Caption = 'Approvals';
                Promoted = true;
                Image = Approvals;
                PromotedCategory = Category4;
            }
            action(Submit)
            {
                Caption = 'Submit Request';
                Promoted = true;
                Visible = true;
                Image = SendTo;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    TESTFIELD("Document Status","Document Status"::Open);
                    "Document Status":="Document Status"::Submitted;
                    MODIFY(TRUE);
                    MESSAGE('Document %1 has been submitted Successfully',No);
                end;
            }
            action("Process Disposal")
            {
                Caption = 'Process Disposal';
                Promoted = true;
                Visible = corec;
                PromotedIsBig = true;
                Image = ExecuteBatch;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD("Document Status","Document Status"::Submitted);
                    FileDisposalLines.RESET;
                    FileDisposalLines.SETRANGE("Document No",No);
                    IF FileDisposalLines.FIND('-') THEN BEGIN
                      REPEAT
                        RegistryFileCreation.RESET;
                        RegistryFileCreation.SETRANGE("File No",FileDisposalLines."File System No");
                        IF RegistryFileCreation.FIND('-') THEN BEGIN
                           RegistryFileCreation.Disposed:=TRUE;
                           RegistryFileCreation."Disposed By":=USERID;
                           RegistryFileCreation."Disposed Date":=TODAY;
                           RegistryFileCreation."Disposed Time":=TIME;
                           RegistryFileCreation.MODIFY;
                        END;
                      UNTIL FileDisposalLines.NEXT=0;
                    END;

                    Posted:=TRUE;
                    "Document Status":="Document Status"::Posted;
                    MODIFY(TRUE);
                    MESSAGE('Disposal for Document No %1, Processed Successfully',No);
                end;
            }
        }
    }

    var
        FileDisposalLines: Record "File Disposal Lines";
        RegistryFileCreation: Record "Record Creation";
        corec: Boolean;

    trigger OnOpenPage()
    begin
        corec:=FALSE;
        IF "Document Status"<>"Document Status"::Open THEN BEGIN
          corec:=TRUE;
          END;
    end;

    trigger OnAfterGetRecord()
    begin
        corec:=FALSE;
        IF "Document Status"<>"Document Status"::Open THEN BEGIN
          corec:=TRUE;
          END;
    end;
}
