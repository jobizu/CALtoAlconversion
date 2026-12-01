page 59129 "File Receiving Card"
{
    SourceTable = "File Receiving Header";
    PageType = Document;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                }
                field(Date; Date)
                {
                }
                field("Received From/Sent To"; "Received From/Sent To")
                {
                }
                field("Existing File"; "Existing File")
                {
                }
                field("File No"; "File No")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("File Type"; "File Type")
                {
                }
                field("File Classification"; "File Classification")
                {
                }
                field("Folio Name"; "Folio Name")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created On"; "Created On")
                {
                }
                field(Remarks; Remarks)
                {
                    MultiLine = true;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
            }
            group("Allocation Details")
            {
                Editable = false;
                field("Assigned To"; "Assigned To")
                {
                }
                field("Assigned To Name"; "Assigned To Name")
                {
                }
                field("Assigned to Employee No"; "Assigned to Employee No")
                {
                }
                field("Assigned Employee Email"; "Assigned Employee Email")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control20; Outlook)
            {
            }
            systempart(Control21; Notes)
            {
            }
            systempart(Control22; MyNotes)
            {
            }
            systempart(Control23; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Allocate File")
            {
                ToolTip = 'Approve the requested changes.';
                ApplicationArea = Suite;
                Promoted = true;
                PromotedIsBig = true;
                Image = ReceiveLoaner;
                PromotedCategory = Category4;
                PromotedOnly = true;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    IF Status=Status::Filed THEN BEGIN
                      ERROR('ERROR!, This file has been filed, Kindly request it from the Registry')

                    END;
                     IF DIALOG.CONFIRM('Are you sure you want to Allocate this File?',TRUE) THEN BEGIN
                     //Status := Status::Ongoing;
                      FileAllocationEntries.RESET;
                      FileAllocationEntries.SETFILTER("Entry No",'<>%1',0);
                      FileAllocationEntries.SETRANGE("Document No",No);
                      FileAllocationEntries.SETRANGE(Posted,FALSE);
                      IF FileAllocationEntries.FINDFIRST THEN BEGIN
                        PAGE.RUN(59131,FileAllocationEntries);
                        END ELSE BEGIN
                          FileAllocationEntries1.INIT;
                          FileAllocationEntries1."Entry No":=FileAllocationEntries1."Entry No"+1;
                          FileAllocationEntries1."Document No":=No;
                          FileAllocationEntries1."File No":="File No";
                          FileAllocationEntries1."File Name":="File Name";
                          FileAllocationEntries1."Folio No":="Folio No";
                          FileAllocationEntries1."Folio Name":="Folio Name";
                          IF FileAllocationEntries1.INSERT(TRUE) THEN BEGIN
                            PAGE.RUN(59131,FileAllocationEntries1);
                            END;
                          END;
                     END;
                end;
            }
            action("View File")
            {
                RunObject = page "Registry Files List";
                RunPageLink = "File No" = field("File No");
                Promoted = true;
                PromotedIsBig = true;
                Image = ViewPage;
                PromotedCategory = Category4;
            }
            action("Archive File")
            {
                Promoted = true;
                Enabled = Status = Status::Assigned;
                PromotedIsBig = true;
                Image = Archive;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    TESTFIELD(Status,Status::Assigned);
                    IF CONFIRM('Are you sure you want to file this File?',TRUE) THEN BEGIN
                    IF "Existing File"=TRUE THEN BEGIN
                      RecordCreation.RESET;
                      RecordCreation.SETRANGE("File No","File No");
                      IF RecordCreation.FINDSET THEN
                        SNO:=RecordCreation."Last Folio No"+1;
                        FileFolioRegistry.INIT;
                      FileFolioRegistry."Folio No":=RecordCreation."File No"+'/'+FORMAT(SNO);
                      FileFolioRegistry."File No":="File No";
                      FileFolioRegistry."File Name":="File Name";
                      FileFolioRegistry."Folio Name":="Folio Name";
                      FileFolioRegistry."Document No":=No;
                      IF FileFolioRegistry.INSERT(TRUE) THEN BEGIN
                        RecordLink.RESET;
                        RecordLink.SETRANGE("Record ID",Rec.RECORDID);
                        IF RecordLink.FINDSET THEN BEGIN
                          REPEAT
                          RecordLink2.INIT;
                          RecordLink2.TRANSFERFIELDS(RecordLink);
                          RecordLink3.RESET;
                          IF RecordLink3.FINDLAST THEN
                          RecordLink2."Link ID":=RecordLink3."Link ID"+1;
                          RecordLink2."Record ID":=FileFolioRegistry.RECORDID;
                          RecordLink2.URL1:=RecordLink.URL1;
                          RecordLink2.URL2:=RecordLink.URL2;
                          RecordLink2.URL3:=RecordLink.URL3;
                          RecordLink2.URL4:=RecordLink.URL4;
                          RecordLink2.Description:=RecordLink.Description;
                          RecordLink2.Type:=RecordLink.Type;
                          RecordLink2.Company:=RecordLink.Company;
                          RecordLink2."User ID":=USERID;
                          RecordLink2.INSERT(TRUE);
                          UNTIL RecordLink.NEXT=0;
                          END;
                        RecordCreation."Last Folio No":=SNO;
                        RecordCreation.MODIFY(TRUE);
                         Status:=Status::Filed;
                        MESSAGE('Folio Added to File Successfully');

                        END;
                    END;
                    IF "Existing File"=FALSE THEN BEGIN
                      RecordCreation.INIT;
                      RecordCreation."File No":=RecordCreation."File No";
                      RecordCreation."File Name":="File Name";
                      RecordCreation."File Type":="File Type";
                      RecordCreation."File Classification":="File Classification";
                      RecordCreation."Last Folio No":=1;
                      IF RecordCreation.INSERT(TRUE) THEN BEGIN
                         FileFolioRegistry.INIT;
                          FileFolioRegistry."Folio No":=RecordCreation."File No"+'/1';
                          FileFolioRegistry."File No":="File No";
                          FileFolioRegistry."File Name":="File Name";
                          FileFolioRegistry."Folio Name":="Folio Name";
                          FileFolioRegistry."Document No":=No;
                          IF FileFolioRegistry.INSERT(TRUE) THEN BEGIN
                        RecordLink.RESET;
                        RecordLink.SETRANGE("Record ID",Rec.RECORDID);
                        IF RecordLink.FINDSET THEN BEGIN
                          REPEAT
                          RecordLink2.INIT;
                         // RecordLink2.TRANSFERFIELDS(RecordLink);
                          RecordLink3.RESET;
                          IF RecordLink3.FINDLAST THEN
                          RecordLink2."Link ID":=RecordLink3."Link ID"+1;
                          RecordLink2."Record ID":=FileFolioRegistry.RECORDID;
                          RecordLink2.URL1:=RecordLink.URL1;
                          RecordLink2.URL2:=RecordLink.URL2;
                          RecordLink2.URL3:=RecordLink.URL3;
                          RecordLink2.URL4:=RecordLink.URL4;
                          RecordLink2.Description:=RecordLink.Description;
                          RecordLink2.Type:=RecordLink.Type;
                          RecordLink2.Company:=RecordLink.Company;
                          RecordLink2."User ID":=USERID;
                          RecordLink2.INSERT(TRUE);
                          UNTIL RecordLink.NEXT=0;
                          END;
                             Status:=Status::Filed;
                            MESSAGE('File and Folio Added Successfully');

                            END;


                    END;

                    END;
                    END;
                end;
            }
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
                    IF "File Classification"="File Classification"::"Confidential File" THEN BEGIN
                    DMSManagement.UploadFilesDocFolioConfidential("File No",'File',RECORDID);
                      END;
                    IF "File Classification"="File Classification"::"Top Secret File" THEN BEGIN
                    DMSManagement.UploadFilesDocFolioTopSecret("File No",'File',RECORDID);
                      END;
                      IF "File Classification"="File Classification"::"General File" THEN BEGIN
                    DMSManagement.UploadFilesDocFolio("File No",'File',RECORDID);
                      END;
                      IF "File Classification"="File Classification"::" " THEN BEGIN
                    ERROR('ERROR!, You have not specified the File Classification');
                      END;
                end;
            }
            action("View File Allocation Entries")
            {
                RunObject = page "File Allocation Entries Lst";
                RunPageLink = "Document No" = field(No);
                Promoted = true;
                PromotedIsBig = true;
                Image = JobLines;
                PromotedCategory = Category4;
            }
        }
    }

    var
        CrmGeneralSetup: Record "Crm General Setup.";
        legalEmail: Text;
        Email2: Text;
        CompanyInformation: Record "Company Information";
        UserSetup: Record "User Setup";
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        FileAllocationEntries: Record "File Allocation Entries";
        FileAllocationEntries1: Record "File Allocation Entries";
        FileFolioRegistry: Record "File Folio Registry";
        RecordCreation: Record "Record Creation";
        SNO: Integer;
        DMSManagement: Codeunit "DMS Management";
        RecordLink: Record "Record Link";
        RecordLink2: Record "Record Link";
        RecordLink3: Record "Record Link";
}
