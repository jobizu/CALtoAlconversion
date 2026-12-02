page 70052 "Contract Management Header"
{
    SourceTable = "Contract Management Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Date; Date)
                {
                }
                field("Contract Description"; "Contract Description")
                {
                    MultiLine = true;
                }
                field("Tender No"; "Tender No")
                {
                }
                field("Contract Vol No"; "Contract Vol No")
                {
                }
                field("Serial No"; "Serial No")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Requires Milestone"; "Requires Milestone")
                {
                }
                field("GL Account"; "GL Account")
                {
                }
                field("Contract Type"; "Contract Type")
                {
                }
                field("Contract Status"; "Contract Status")
                {
                }
                field(Supplier; Supplier)
                {
                }
                field("Supplier Name"; "Supplier Name")
                {
                }
                field(Duration; Duration)
                {
                }
                field("Contract Currency"; "Contract Currency")
                {
                }
                field("Contract Amount"; "Contract Amount")
                {
                }
                field("Contract Price Amt(Words)"; "Contract Price Amt(Words)")
                {
                    Caption = 'Contract Amount in Words';
                    Editable = false;
                }
                field("Contract Award Date"; "Contract Award Date")
                {
                }
                field("Expirery Notice Date"; "Expirery Notice Date")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field(Ordered; Ordered)
                {
                    Visible = true;
                    Editable = false;
                }
                field("Total Sum LPO Posted"; "Total Sum LPO Posted")
                {
                    Caption = 'LPOs Posted:';
                }
                field(Status; Status)
                {
                }
                field(Expired; Expired)
                {
                    Editable = false;
                }
                field("Assigned User"; "Assigned User")
                {
                    Editable = false;
                }
                field("Amount in LPO"; "Amount in LPO")
                {
                    Caption = 'LPOs Not Posted';
                    Editable = false;
                }
            }
            group(Interaction)
            {
                Caption = 'Interaction';
                field("Language Code (Default)"; "Language Code (Default)")
                {
                }
                field("Subject (Default)"; "Subject (Default)")
                {
                }
                field("Attachment No."; "Attachment No.")
                {
                }
                field("Interaction Template Code"; "Interaction Template Code")
                {
                }
            }
            part(Control9; "Contract Manangement Lines")
            {
                SubPageLink = "Contract Header" = field(Code);
                Visible = false;
            }
        }
        area(FactBoxes)
        {
            systempart(Control11; Links)
            {
                Visible = true;
            }
            systempart(Control10; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action21)
            {
                RunObject = page "Contract Milestones";
                Caption = 'Contract Milestones';
                RunPageLink = "Contract Header" = field(Code);
                Promoted = true;
                Enabled = MilestoneEditable;
                PromotedIsBig = true;
                Image = MaintenanceRegistrations;
                PromotedCategory = Process;
            }
            group(Action25)
            {
                Caption = 'Attachment';
                Image = Attachments;
                action(Action24)
                {
                    ShortcutKey = 'Return';
                    Caption = 'Open';
                    Image = Edit;

                    trigger OnAction()
                    begin
                        TESTFIELD("Interaction Template Code");
                        OpenAttachment;
                    end;
                }
                action(Action23)
                {
                    Caption = 'Create';
                    Image = New;

                    trigger OnAction()
                    begin
                        TESTFIELD("Interaction Template Code");
                        CreateAttachment;
                    end;
                }
                action(Action20)
                {
                    Caption = 'Import';
                    Image = Import;

                    trigger OnAction()
                    begin
                        TESTFIELD("Interaction Template Code");
                        ImportAttachment;
                    end;
                }
                action(Action19)
                {
                    Caption = 'Export';
                    Image = Export;

                    trigger OnAction()
                    begin
                        TESTFIELD("Interaction Template Code");
                        ExportAttachment;
                    end;
                }
                action(Action17)
                {
                    Caption = 'Remove';
                    Image = Cancel;

                    trigger OnAction()
                    begin
                        TESTFIELD("Interaction Template Code");
                        RemoveAttachment(FALSE);
                    end;
                }
                action(Action16)
                {
                    Caption = 'E&xport File2';
                    Visible = false;
                    Image = ExportFile;

                    trigger OnAction()
                    var
                        SegLineLocal: Record "Segment Line";
                    begin
                        SegLineLocal.SETRANGE("Segment No.",Code);
                        XMLPORT.RUN(XMLPORT::"Export Segment Contact",FALSE,FALSE,SegLineLocal);
                    end;
                }
                action("Assign Users")
                {
                    Caption = '&Assign Users';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PurchRec: Record "Contract Management Header";
                        Text001: Label 'Are you sure you want to assign the selected requisition to a procurement officer';
                    begin
                        PurchSetup.GET;
                        //PurchSetup.TESTFIELD("DIRECTOR LEGAL");
                        ///IF (USERID = PurchSetup."DIRECTOR LEGAL") THEN BEGIN
                              IF CONFIRM(Text005)=TRUE THEN BEGIN
                                        //ProcPage.RUN;
                                        //ProcPage.SETSELECTIONFILTER(UserSetup);
                                         IF PAGE.RUNMODAL(51511952,UserSetup)=ACTION::LookupOK THEN BEGIN
                                             UserRecID:=UserSetup."User ID" ;
                                         END;
                                         IF UserRecID<>'' THEN BEGIN
                                            contractrec.RESET;
                                            contractrec.GET(Code);
                                            contractrec."Assigned User":=UserRecID;
                                            contractrec.MODIFY;
                                            MESSAGE('%1  Successfully Assigned',UserRecID);
                                         END;
                              END;
                        //END;
                        /*
                        IF (USERID <> PurchSetup."DIRECTOR LEGAL") THEN BEGIN
                           ERROR ('You do not have the right to this function');
                        END;*/
                    end;
                }
                action("Open RFP/Tender Documents")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = DocumentsMaturity;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        rfprec.RESET;
                        rfprec.SETFILTER(rfprec.No,"Tender No");
                        IF rfprec.FINDSET THEN BEGIN
                               Filerec2.RESET;
                               Filerec2.SETFILTER(Filerec2.No,"Tender No");
                               Filerec2.SETFILTER(Filerec2.Path,'%1',rfprec.minutesbeforeproceedtoaward);
                               IF NOT Filerec2.FINDSET THEN BEGIN
                                        Filerec.RESET;
                                        Filerec.SETFILTER(Filerec.No,"Tender No");
                                        IF Filerec.FINDLAST THEN BEGIN
                                           Filerec2.INIT;
                                           Filerec2.No:="Tender No";
                                           Filerec2."Line No":=Filerec2."Line No"+1;
                                           Filerec2.Path:=rfprec.minutesbeforeproceedtoaward;
                                           Filerec2.INSERT;

                                           Filerec2.INIT;
                                           Filerec2.No:="Tender No";
                                           Filerec2."Line No":=Filerec2."Line No"+2;
                                           Filerec2.Path:=rfprec.minutesafterproceedtoaward;
                                           Filerec2.INSERT;
                                        END;
                                        IF NOT Filerec.FINDLAST THEN BEGIN
                                           Filerec2.INIT;
                                           Filerec2.No:="Tender No";
                                           Filerec2."Line No":=1;
                                           Filerec2.Path:=rfprec.minutesbeforeproceedtoaward;
                                           Filerec2.INSERT;

                                           Filerec2.INIT;
                                           Filerec2.No:="Tender No";
                                           Filerec2."Line No":=2;
                                           Filerec2.Path:=rfprec.minutesafterproceedtoaward;
                                           Filerec2.INSERT;
                                        END;
                                  END;

                        END;

                        Filerec.RESET;
                        Filerec.SETFILTER(Filerec.No,"Tender No");
                        IF Filerec.FINDSET THEN BEGIN
                           PAGE.RUN(51511143,Filerec);
                        END;
                    end;
                }
            }
        }
    }

    var
        MilestoneEditable: Boolean;
        GenerateEditable: Boolean;
        PurchReq: Record "Requisition Header1";
        TenderRec: Record "Procurement Request";
        Text000: Label 'The Status has to be Released';
        Text001: Label 'A Purchase Order has already been created for this Requisition';
        Path: Text;
        ServerFileName: Text;
        FileInfo: DotNet "System.IO.FileInfo";
        PPSetup: Record "Purchases & Payables Setup";
        Emp: Record Employee;
        UserRec: Record "User Setup";
        Text002: Label 'The total LPO amount of %1 exceeds the contract amount %2 by %3, therefore the another LPO cannot be generated';
        AmnttobePaidtext: Text;
        AmnttobePaid: Decimal;
        Window: DotNet "Microsoft.VisualBasic.Interaction";
        Descriptiontext: Text[50];
        PurchSetup: Record "Purchases & Payables Setup";
        UserRecID: Code[70];
        UserSetup: Record "User Setup";
        Text005: Label 'Are you sure you want to Assign this Contract to a Legal Officer?';
        contractrec: Record "Contract Management Header";
        Filerec: Record "Files Path Management";
        rfprec: Record "Procurement Request";
        Filerec2: Record "Files Path Management";
        seedelete: Boolean;

    trigger OnOpenPage()
    begin
        IF "Requires Milestone" THEN BEGIN
        MilestoneEditable:=TRUE;
        GenerateEditable:=FALSE;
        END ELSE BEGIN
        MilestoneEditable:=FALSE;
        GenerateEditable:=TRUE;
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        IF "Requires Milestone" THEN BEGIN
        MilestoneEditable:=TRUE;
        GenerateEditable:=FALSE;
        END ELSE BEGIN
        MilestoneEditable:=FALSE;
        GenerateEditable:=TRUE;
        END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IF "Requires Milestone" THEN BEGIN
        MilestoneEditable:=TRUE;
        GenerateEditable:=FALSE;
        END ELSE BEGIN
        MilestoneEditable:=FALSE;
        GenerateEditable:=TRUE;
        END;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF "Requires Milestone" THEN BEGIN
        MilestoneEditable:=TRUE;
        GenerateEditable:=FALSE;
        END ELSE BEGIN
        MilestoneEditable:=FALSE;
        GenerateEditable:=TRUE;
        END;

        PPSetup.GET;
        PPSetup.TESTFIELD("Legal Dept Code");

        IF UserRec.GET(USERID)THEN
        IF Emp.GET(UserRec."User Employee No.")THEN
        IF UserRec."Global Dimension 1 Code" <> PPSetup."Legal Dept Code" THEN
        ERROR('You are not allowed to modify this record');

        /*IF "Assigned User ID" <> USERID THEN
        ERROR('You have not been assigned to work on this Contract');*/
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        IF "Assigned User"<>'' THEN BEGIN
            ERROR('You cannot Delete this Record!!!');
        END;
    end;
}
