page 59095 "Record Creation"
{
    DeleteAllowed = false;
    SourceTable = "Record Creation";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = CorecOpen;
                field("File No"; "File No")
                {
                }
                field("File Type"; "File Type")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field(Description; Description)
                {
                }
                field("File Classification"; "File Classification")
                {
                }
                field("File Location"; "File Location")
                {
                }
                field("Registry Code"; "Registry Code")
                {
                }
                field("Creation date"; "Creation date")
                {
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
            }
            group(Control22)
            {
                Caption = 'Allocation Details';
                Visible = corec1;
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = false;
                }
                field(Custody; Custody)
                {
                    Editable = false;
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Assigned Employee"; "Assigned Employee")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control14; Notes)
            {
            }
            systempart(Control15; Links)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(DocAttach1)
            {
                Caption = 'Attach Documents';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                Promoted = true;
                Visible = true;
                PromotedIsBig = true;
                Image = Attach;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    DMSManagement.UploadFilesDoc("File No",'File',RECORDID);
                end;
            }
            action(Submit)
            {
                Promoted = true;
                Visible = CorecOpen;
                PromotedIsBig = true;
                Image = PostApplication;
                PromotedCategory = Category4;

                trigger OnAction()
                begin

                    TESTFIELD(Status,Status::Open);
                    Status:=Status::Submitted;
                    MESSAGE('File Submitted');
                end;
            }
            action(Assign)
            {
                Promoted = true;
                Visible = corec2;
                PromotedIsBig = true;
                Image = AllocatedCapacity;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    IF CONFIRM('Proceed to issue File ?',TRUE) THEN BEGIN
                    RegistryFileEntry.RESET;
                    RegistryFileEntry.SETRANGE("File No","File No");
                    RegistryFileEntry.SETRANGE(Posted,FALSE);
                    IF RegistryFileEntry.FINDFIRST THEN BEGIN
                          PAGE.RUN(59120,RegistryFileEntry);
                      END ELSE BEGIN
                        RegistryFileEntry.INIT;
                        RegistryFileEntry."Entry No":=RegistryFileEntry."Entry No"+1;
                        RegistryFileEntry."File No":=Rec."File No";
                        IF RegistryFileEntry.INSERT(TRUE) THEN BEGIN
                          PAGE.RUN(59120,RegistryFileEntry);
                          END;
                          END;
                    END;
                    //59120
                    // TESTFIELD(Status,Status::Submitted);
                    // Status:=Status::Assigned;
                    // MESSAGE('File Assigned Successfully');
                end;
            }
            action("View Folio")
            {
                RunObject = page "File Folio Registry";
                RunPageLink = "File No" = field("File No");
                Promoted = true;
                PromotedIsBig = true;
                Image = ViewWorksheet;
                PromotedCategory = Category4;
            }
        }
    }

    var
        DMSManagement: Codeunit "DMS Management";
        corec: Boolean;
        RegistryFileEntry: Record "Registry File  Entry";
        corec1: Boolean;
        corec2: Boolean;
        CorecOpen: Boolean;

    trigger OnOpenPage()
    begin
        corec:=FALSE;
        IF (Status=Status::Submitted) THEN BEGIN
          corec:=TRUE;
          END;
        corec1:=FALSE;
        IF (Status=Status::Assigned)  THEN BEGIN
          corec1:=TRUE;
          END;
          CorecOpen:=FALSE;
        IF (Status=Status::Open)  THEN BEGIN
          CorecOpen:=TRUE;
          END;
          corec2:=FALSE;
        IF (Status<>Status::Open)  THEN BEGIN
          corec2:=TRUE;
          END;
    end;

    trigger OnAfterGetRecord()
    begin
        corec:=FALSE;
        IF (Status=Status::Submitted) THEN BEGIN
          corec:=TRUE;
          END;
        corec1:=FALSE;
        IF (Status=Status::Assigned)  THEN BEGIN
          corec1:=TRUE;
          END;
          CorecOpen:=FALSE;
        IF (Status=Status::Open)  THEN BEGIN
          CorecOpen:=TRUE;
          END;
          corec2:=FALSE;
        IF (Status<>Status::Open)  THEN BEGIN
          corec2:=TRUE;
          END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Status:=Status::Open;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Created By":= USERID;
        "Creation date":=TODAY;
    end;
}
