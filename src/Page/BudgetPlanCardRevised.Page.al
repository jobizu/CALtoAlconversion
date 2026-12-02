page 65121 "Budget Plan Card-Revised"
{
    Caption = 'Project Budget Plan Card';
    SourceTable = "Project Budget Header";
    PageType = Document;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Prices';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("Project Budget ID"; "Project Budget ID")
                {
                    Editable = false;
                }
                field("Budget Type"; "Budget Type")
                {
                    Editable = false;
                }
                field("Project ID"; "Project ID")
                {
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("External Document No."; "External Document No.")
                {
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                    Editable = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Original Budget Cost"; "Original Budget Cost")
                {
                    Editable = false;
                }
                field("Original Budget Cost (LCY)"; "Original Budget Cost (LCY)")
                {
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Created On"; "Created On")
                {
                    Editable = false;
                }
            }
            part(Control11; "Revision Planning Lines")
            {
                SubPageLink = "Project Budget ID" = field("Project Budget ID"), "Job No." = field("Project ID");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action5)
            {
                Caption = '&Job';
                Image = Job;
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
                        /*TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                         IF CustomApprovalsMgmt.CheckGFAApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendGFAForApproval(Rec);*/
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
                        /*TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                        CustomApprovalsMgmt.OnCancelGFAApprovalRequest(Rec);*/
                    end;
                }
                separator(Action15)
                {
                }
                action("Post Budget")
                {
                    Promoted = true;
                    Image = Post;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin



                        LineN:=0;
                        BudgetLines.RESET;
                        BudgetLines.SETRANGE("Project Budget ID","Project Budget ID");
                        BudgetLines.SETRANGE("Job No.","Project ID");
                        BudgetLines.SETRANGE(Transferred,FALSE);
                        IF BudgetLines.FIND('-') THEN BEGIN
                          REPEAT
                            IF NOT ((BudgetLines.Quantity+BudgetLines."Destination Quantity")=0) THEN
                              //ERROR('Source Quantity and Destination Quantity should sum to zero');

                            JobPlanningLines.INIT;
                            JobPlanningLines."Job No.":=BudgetLines."Job No.";
                            JobPlanningLines."Job Task No.":=BudgetLines."Job Task No.";
                            JobPlanningLines.Type:=BudgetLines.Type;
                            JobPlanningLines."No.":=BudgetLines."No.";
                            JobPlanningLines.VALIDATE( JobPlanningLines."No.");
                            JobPlanningLines."Document No.":="Project Budget ID";
                            JobPlanningLines."Planning Date":=BudgetLines."Planning Date";
                            JobPlanningLines.Quantity:=BudgetLines.Quantity;
                            JobPlanningLines.VALIDATE( JobPlanningLines.Quantity);
                            JobPlanningLines."Job Budget Templates":=BudgetLines."Job Budget Templates";
                            JobPlanningLines."Budget Type":=BudgetLines."Budget Type";
                            JobPlanningLines.INSERT(TRUE);
                            //BudgetLines.Transferred:=TRUE;

                            JobPlanningLines.INIT;
                            JobPlanningLines."Job No.":=BudgetLines."Job No.";
                            JobPlanningLines."Job Task No.":=BudgetLines."Job Task No.";
                            JobPlanningLines.Type:=BudgetLines.Type;
                            JobPlanningLines."No.":=BudgetLines."No.";
                            JobPlanningLines.VALIDATE( JobPlanningLines."No.");
                            JobPlanningLines."Document No.":="Project Budget ID";
                            JobPlanningLines."Planning Date":=BudgetLines."Planning Date";
                            JobPlanningLines.Quantity:=BudgetLines."Destination Quantity";
                            JobPlanningLines.VALIDATE( JobPlanningLines.Quantity);
                            JobPlanningLines."Job Budget Templates":=BudgetLines."Job Budget Templates";
                            JobPlanningLines."Budget Type":=BudgetLines."Budget Type";
                            JobPlanningLines.INSERT(TRUE);
                            //BudgetLines.Transferred:=TRUE;


                            JobPlanningLines.INIT;
                            JobPlanningLines."Job No.":=BudgetLines."Job No.";
                            JobPlanningLines."Job Task No.":=BudgetLines."Destination job Task No.";
                            JobPlanningLines.Type:=BudgetLines.Type;
                            JobPlanningLines."No.":=BudgetLines."No.";
                            JobPlanningLines.VALIDATE( JobPlanningLines."No.");
                            JobPlanningLines."Document No.":="Project Budget ID";
                            JobPlanningLines."Planning Date":=BudgetLines."Planning Date";
                            JobPlanningLines.Quantity:=BudgetLines."Destination Quantity";
                            JobPlanningLines.VALIDATE( JobPlanningLines.Quantity);
                            JobPlanningLines."Job Budget Templates":=BudgetLines."Job Budget Templates";
                            JobPlanningLines."Budget Type":=BudgetLines."Budget Type";
                            JobPlanningLines.INSERT(TRUE);
                            //BudgetLines.Transferred:=TRUE;
                          UNTIL BudgetLines.NEXT=0;
                          END;

                          ProcurementHeader.RESET;
                          ProcurementHeader.SETRANGE("Financial Year Code","Financial Year Code");
                          IF ProcurementHeader.FIND('-') THEN BEGIN
                            BudgetLines.RESET;
                            BudgetLines.SETRANGE("Project Budget ID","Project Budget ID");
                            BudgetLines.SETRANGE("Job No.","Project ID");
                            BudgetLines.SETRANGE(Transferred,FALSE);
                            IF BudgetLines.FIND('-') THEN BEGIN
                               REPEAT
                                    LineN:=FnGetLastLineNo();
                                    ProcurementLine.INIT;
                                    ProcurementLine."Plan Year":=ProcurementHeader.No;
                                    ProcurementLine."Plan Item No":=FORMAT(LineN);
                                    ProcurementLine.Type:=BudgetLines.Type;
                                    ProcurementLine."No.":=BudgetLines."No.";
                                    ProcurementLine."Item Description":=BudgetLines.Description;
                                    ProcurementLine.Quantity:=BudgetLines.Quantity;
                                    ProcurementLine."Unit Cost":=BudgetLines."Unit Cost";
                                    ProcurementLine."Estimated Cost":=BudgetLines."Total Cost (LCY)";
                                    ProcurementLine.INSERT(TRUE);

                                    ProcurementEntry.INIT;
                                    ProcurementEntry."Budget Name":=ProcurementHeader.No;
                                    ProcurementEntry."Procurement Item":=FORMAT(LineN);
                                    ProcurementEntry.Date:=TODAY;
                                    ProcurementEntry."Budget Type":= ProcurementEntry."Budget Type"::Approved;
                                    ProcurementEntry.Description:=BudgetLines.Description;
                                    ProcurementEntry.Quantity:=BudgetLines.Quantity;
                                    ProcurementEntry."Unit Price":=BudgetLines."Unit Cost";
                                    ProcurementEntry.Amount:=BudgetLines."Total Cost (LCY)";
                                    ProcurementEntry.INSERT(TRUE);



                               UNTIL BudgetLines.NEXT=0;
                            END;
                         END;

                          MESSAGE('Bugdet Posted Successfully');
                    end;
                }
            }
        }
    }

    var
        FormatAddress: Codeunit "Format Address";
        JobSimplificationAvailable: Boolean;
        TotalBudgetCommitments: Decimal;
        AvailableFunds: Decimal;
        NoFieldVisible: Boolean;
        IsCountyVisible: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        JobPlanningLines: Record "Job Planning Line";
        BudgetHeader: Record "Project Budget Header";
        BudgetLines: Record "Project Budget Planning Line";
        ProcurementHeader: Record "Procurement Header";
        ProcurementLine: Record "Procurement Plan 1";
        ProcurementEntry: Record "Procurement Plan Entry1";
        LineNumber: Integer;
        LineN: Integer;

    local procedure BilltoCustomerNoOnAfterValidat()
    begin
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
    end;

    procedure FnGetLastLineNo() LineNumber: Integer
    begin
        JobPlanningLines.RESET;
        IF JobPlanningLines.FINDLAST THEN BEGIN
           LineNumber:=JobPlanningLines."Line No.";
          END;
        EXIT(LineNumber);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Budget Type":="Budget Type"::Revision;
    end;
}
