page 65046 "Grant Funding Application Card"
{
    SourceTable = "Grant Funding Application";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Application No"; "Application No")
                {
                    Editable = false;
                }
                field("Document Date"; "Document Date")
                {
                }
                field("FOA ID"; "FOA ID")
                {
                }
                field("External Document No"; "External Document No")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                }
                field("Opportunity  Title"; "Opportunity  Title")
                {
                    Editable = false;
                }
                field("Call Type"; "Call Type")
                {
                    Editable = false;
                }
                field("Grant Type"; "Grant Type")
                {
                    Editable = false;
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
                field("Principal Investigator"; "Principal Investigator")
                {
                }
                field("Grant Admin Team Code"; "Grant Admin Team Code")
                {
                }
                field("Application Status"; "Application Status")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Created On"; "Created On")
                {
                    Editable = false;
                }
                field("Closed Date"; "Closed Date")
                {
                }
            }
            group("Award Info")
            {
                field("Posting Date"; "Posting Date")
                {
                }
                field("Currency Code"; "Currency Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.SAVERECORD;
                        //SalesCalcDiscountByType.ApplyDefaultInvoiceDiscount(0,Rec);
                    end;

                    trigger OnAssistEdit()
                    begin
                        CLEAR(ChangeExchangeRate);
                        IF "Posting Date" <> 0D THEN
                          ChangeExchangeRate.SetParameter("Currency Code","Currency Factor","Posting Date")
                        ELSE
                          ChangeExchangeRate.SetParameter("Currency Code","Currency Factor",WORKDATE);
                        IF ChangeExchangeRate.RUNMODAL = ACTION::OK THEN BEGIN
                          VALIDATE("Currency Factor",ChangeExchangeRate.GetParameter);
                          CurrPage.UPDATE;
                        END;
                        CLEAR(ChangeExchangeRate);
                    end;
                }
                field("Requested Grant Amount"; "Requested Grant Amount")
                {
                }
                field("Requested Grant Amount(LCY)"; "Requested Grant Amount(LCY)")
                {
                }
            }
            group("Deadlines && Dates")
            {
                field("Application Due Date"; "Application Due Date")
                {
                }
                field("Application Submitted Date"; "Application Submitted Date")
                {
                }
                field("Estimated Award Date"; "Estimated Award Date")
                {
                }
            }
            group("Grantor Information")
            {
                field("Grantor No."; "Grantor No.")
                {
                }
                field("Grantor Name"; "Grantor Name")
                {
                    Editable = false;
                }
                field(Address; Address)
                {
                }
                field(Address2; Address2)
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field("Phone No"; "Phone No")
                {
                }
                field("Mobile Phone No"; "Mobile Phone No")
                {
                }
                field("Grantor Research Contact ID"; "Grantor Research Contact ID")
                {
                }
                field("Grantor Research Reviewer"; "Grantor Research Reviewer")
                {
                    Editable = false;
                }
                field("Grantor Admin Contact ID"; "Grantor Admin Contact ID")
                {
                }
                field("Grantor Admin Name"; "Grantor Admin Name")
                {
                    Editable = false;
                }
                field("Grantor Finance Contact ID"; "Grantor Finance Contact ID")
                {
                }
                field("Grantor Finance Contact"; "Grantor Finance Contact")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control46; Outlook)
            {
            }
            systempart(Control47; Notes)
            {
            }
            systempart(Control48; MyNotes)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Grant Research Objectives")
            {
                RunObject = page "Grant Research Objectives List";
                RunPageLink = "Grant Application ID" = field("Application No");
                Promoted = true;
                Image = Production;
                PromotedCategory = Category4;
            }
            action("Proposed Grant Budget")
            {
                RunObject = page "Grant Budget Summary List";
                RunPageLink = "Grant Application ID" = field("Application No");
                Promoted = true;
                Image = CopyBudget;
                PromotedCategory = Category4;
            }
            separator(Action58)
            {
            }
            action("Research Teams")
            {
            }
            action("Administrative Tasks")
            {
                RunObject = page "Grant Admin Tasks List";
                RunPageLink = "Sourec Document No." = field("Application No");
                Promoted = true;
                Image = Task;
                PromotedCategory = Category4;
            }
            action("Secondary  Programs")
            {
                RunObject = page "Secondary Research Programs";
                RunPageLink = "GFA No" = field("Application No"), "Research Center" = field("Research Center");
                Promoted = true;
                Image = TeamSales;
                PromotedCategory = Category5;
            }
            separator(Action61)
            {
            }
            action(Approvals)
            {
                Promoted = true;
                Image = Approval;
                PromotedCategory = Category5;

                trigger OnAction()
                begin
                    ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                end;
            }
            action("Send Approval Request")
            {
                Promoted = true;
                Image = SendApprovalRequest;
                PromotedCategory = Category5;

                trigger OnAction()
                var
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                begin
                    TESTFIELD("Approval Status","Approval Status"::Open);//status must be open.
                    TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                     IF CustomApprovalsMgmt.CheckGFAApprovalsWorkflowEnabled(Rec) THEN
                      CustomApprovalsMgmt.OnSendGFAForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Promoted = true;
                Image = CancelApprovalRequest;
                PromotedCategory = Category5;

                trigger OnAction()
                begin
                    TESTFIELD("Approval Status","Approval Status"::"Pending Approval");//status must be open.
                    TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                    CustomApprovalsMgmt.OnCancelGFAApprovalRequest(Rec);
                end;
            }
            separator(Action65)
            {
            }
            action("Research Approval Committees")
            {
            }
            action(Attachments)
            {
                Caption = 'Attachments';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                ApplicationArea = All;
                Promoted = true;
                Image = Attach;
                PromotedCategory = Category9;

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
            separator(Action57)
            {
            }
            action("Print Grant Proposal")
            {
                Promoted = true;
                Image = Print;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    SETRANGE("Application No","Application No");
                    REPORT.RUN(65021,TRUE,TRUE,Rec)
                end;
            }
            action("Send Grant Proposal")
            {
                Promoted = true;
                Image = SendAsPDF;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    MESSAGE('Send Summary to research team');
                end;
            }
        }
    }

    var
        ChangeExchangeRate: Page "Change Exchange Rate";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
}
