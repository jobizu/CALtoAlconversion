page 70017 "Procurement Plan Header"
{
    DeleteAllowed = false;
    SourceTable = "Procurement Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = true;
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Description; Description)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Department Filter"; "Department Filter")
                {
                }
                field(Status; Status)
                {
                }
                field("Budget Type"; "Budget Type")
                {
                }
                field("Budget Plan Posted"; "Budget Plan Posted")
                {
                }
                field("Archive Document"; "Archive Document")
                {
                    Editable = false;
                }
                field("Archived By"; "Archived By")
                {
                    Editable = false;
                }
                field("Archived Date"; "Archived Date")
                {
                    Editable = false;
                }
                field("Archived Time"; "Archived Time")
                {
                    Editable = false;
                }
            }
            part(Control21; "Procurement Plan Items")
            {
                SubPageLink = "Plan Year" = field(No);
            }
        }
        area(FactBoxes)
        {
            part(Control15; "Purchase Order Subform")
            {
            }
            part(Control16; "Purch. Invoice Subform")
            {
            }
            systempart(Control17; Outlook)
            {
            }
            systempart(Control18; Notes)
            {
            }
            systempart(Control19; MyNotes)
            {
            }
            systempart(Control20; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
        area(Navigation)
        {
            group(Action29)
            {
                Caption = 'Procurement Plan';
                action(Action28)
                {
                    Caption = 'Request for Approval';
                    Visible = true;

                    trigger OnAction()
                    begin
                        //SendForApproval() ;
                    end;
                }
                action("<Action1000000041>")
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        // IF ApprovalMgt.SendPrcmntPlanApprovalRequest(Rec) THEN;
                    end;
                }
                action("<Action1000000042>")
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //IF ApprovalMgt.CancelPrcmntPlaApprovalRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
                // BC29: Report 'Missing Report 57022' is missing
                // action(Action25)
                // {
                    // RunObject = report "Missing Report 57022";
                    // Caption = 'Copy Procurement Plan';
                // }
                action("Import Procurement Plan")
                {
                    RunObject = xmlport "Import Procurement Plan";
                    Promoted = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;
                    PromotedOnly = true;
                }
                action(Action31)
                {
                    Caption = 'Update Budget Entries';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = UpdateUnitCost;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                         ProcPlanItem.RESET;
                         ProcPlanItem.SETRANGE(ProcPlanItem."Plan Year",No);
                         //ProcPlanItem.SETRANGE(Type,ProcPlanItem.Type::"G/L Account");
                         ProcPlanItem.SETFILTER(ProcPlanItem."Estimated Cost",'<>%1',0);
                         IF ProcPlanItem.FIND('-') THEN BEGIN

                         REPEAT
                         BudgetEntries.RESET;
                         BudgetEntries.SETRANGE("Budget Name",ProcPlanItem."Plan Year");
                         BudgetEntries.SETRANGE("Procurement Item",ProcPlanItem."Plan Item No");
                         //BudgetEntries.SETRANGE("G/L Account No.",ProcPlanItem."No.");
                         IF BudgetEntries.FINDSET THEN BEGIN
                         BudgetEntries.Date:="Start Date";
                         BudgetEntries."Budget Name":=ProcPlanItem."Plan Year";

                         //Update G/L if Item
                         IF ProcPlanItem.Type=ProcPlanItem.Type::Item THEN
                         BEGIN

                         IF ItemRec.GET(ProcPlanItem."No.") THEN BEGIN
                          GenPostingSetup.RESET;
                          GenPostingSetup.SETRANGE(GenPostingSetup."Gen. Bus. Posting Group",'');
                          GenPostingSetup.SETRANGE(GenPostingSetup."Gen. Prod. Posting Group",ItemRec."Gen. Prod. Posting Group");
                          IF GenPostingSetup.FIND('+') THEN
                          BudgetEntries."G/L Account No.":=GenPostingSetup."Inventory Adjmt. Account";
                         END;
                         END;

                         //Update GL if FA
                         IF ProcPlanItem.Type=ProcPlanItem.Type::"Fixed Asset" THEN
                         BEGIN
                          FADepreciation.RESET;
                          FADepreciation.SETRANGE(FADepreciation."FA No.",ProcPlanItem."No.");
                          IF FADepreciation.FIND('-') THEN
                          IF FAPostingGp.GET(FADepreciation."FA Posting Group") THEN
                         IF ProcPlanItem.Type=ProcPlanItem.Type::"G/L Account" THEN
                         BudgetEntries."G/L Account No.":=FAPostingGp."Acquisition Cost Account";
                         END;

                         //Update GL if GL
                         IF ProcPlanItem.Type=ProcPlanItem.Type::"G/L Account" THEN
                         BudgetEntries."G/L Account No.":=ProcPlanItem."No.";

                         BudgetEntries.Description:=ProcPlanItem."Item Description";
                         BudgetEntries."Global Dimension 1 Code":=ProcPlanItem."Department Code";
                         //BudgetEntries."Global Dimension 2 Code":=ProcPlanItem."Global Dimension 2 Code";
                         BudgetEntries.Amount:=ProcPlanItem."Estimated Cost";
                         BudgetEntries."Procurement Item":=ProcPlanItem."Plan Item No";
                         IF BudgetEntries.Amount <> 0 THEN

                         BudgetEntries.MODIFY(TRUE);
                         END ELSE BEGIN

                         BudgetEntries.INIT;
                         BudgetEntries."Entry No.":=0;
                         BudgetEntries.Date:="Start Date";
                         BudgetEntries."Budget Name":=ProcPlanItem."Plan Year";
                         BudgetEntries."G/L Account No.":=ProcPlanItem."No.";
                         BudgetEntries.Description:=ProcPlanItem."Item Description";
                         BudgetEntries."Global Dimension 1 Code":=ProcPlanItem."Department Code";
                        // BudgetEntries."Global Dimension 2 Code":=ProcPlanItem."Global Dimension 2 Code";
                         BudgetEntries.Amount:=ProcPlanItem."Estimated Cost";
                         BudgetEntries."Procurement Item":=ProcPlanItem."Plan Item No";

                         //Update G/L if Item
                         IF ProcPlanItem.Type=ProcPlanItem.Type::Item THEN
                         BEGIN

                         IF ItemRec.GET(ProcPlanItem."No.") THEN BEGIN
                          GenPostingSetup.RESET;
                          GenPostingSetup.SETRANGE(GenPostingSetup."Gen. Bus. Posting Group",'');
                          GenPostingSetup.SETRANGE(GenPostingSetup."Gen. Prod. Posting Group",ItemRec."Gen. Prod. Posting Group");
                          IF GenPostingSetup.FIND('+') THEN
                          BudgetEntries."G/L Account No.":=GenPostingSetup."Inventory Adjmt. Account";
                         END;
                         END;

                         //Update GL if FA
                         IF ProcPlanItem.Type=ProcPlanItem.Type::"Fixed Asset" THEN
                         BEGIN
                          FADepreciation.RESET;
                          FADepreciation.SETRANGE(FADepreciation."FA No.",ProcPlanItem."No.");
                          IF FADepreciation.FIND('-') THEN
                          IF FAPostingGp.GET(FADepreciation."FA Posting Group") THEN
                         IF ProcPlanItem.Type=ProcPlanItem.Type::"G/L Account" THEN
                         BudgetEntries."G/L Account No.":=FAPostingGp."Acquisition Cost Account";
                         END;

                         //Update GL if GL
                         IF ProcPlanItem.Type=ProcPlanItem.Type::"G/L Account" THEN
                         BudgetEntries."G/L Account No.":=ProcPlanItem."No.";


                         BudgetEntries.INSERT(TRUE);
                         END;


                         UNTIL ProcPlanItem.NEXT = 0;

                         MESSAGE('Update Complete!');

                         END;
                    end;
                }
                action("Archive Doc Procurement Plan")
                {
                    Caption = 'Archive Document';
                    Promoted = true;
                    Image = Archive;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //dennison archive process
                        IF CONFIRM ('Are you sure you want to archive this Procurement Plan', TRUE) THEN BEGIN
                          IF Rec.Status <> Rec.Status::New THEN
                                ERROR('You can only archive documents with Status = New.\nCurrent Status: %1', Rec.Status);

                        IF NOT UserSetup.GET(USERID) THEN
                                ERROR('User Setup is missing for user %1.', USERID);

                        IF NOT UserSetup."Procurement officer" THEN
                                ERROR('Only Procurement Officers are allowed to archive documents.');
                         Rec."Archive Document" := TRUE;
                         "Archived By":=USERID;
                         "Archived Date":=TODAY;
                         "Archived Time":=TIME;
                            Rec.MODIFY(TRUE);

                            MESSAGE('Document has been archived successfully.');
                        END;
                    end;
                }
            }
        }
    }

    var
        ProcPlanItem: Record "Procurement Plan 1";
        BudgetEntries: Record "Procurement Plan Entry1";
        GenPostingSetup: Record "General Posting Setup";
        FAPostingGp: Record "FA Posting Group";
        FADepreciation: Record "FA Depreciation Book";
        ItemRec: Record Item;
        Window: Dialog;
        UserSetup: Record "User Setup";
}
