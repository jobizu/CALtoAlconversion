page 70051 "Contract Management"
{
    DeleteAllowed = false;
    SourceTable = "Contract Management Header";
    SourceTableView = where(Status = const(Open), "Assigned User" = filter(''));
    PageType = List;
    CardPageId = "Contract Management Header";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Date; Date)
                {
                }
                field("Contract Description"; "Contract Description")
                {
                }
                field("Tender No"; "Tender No")
                {
                }
                field("Contract Vol No"; "Contract Vol No")
                {
                }
                field(Supplier; Supplier)
                {
                }
                field("Supplier Name"; "Supplier Name")
                {
                }
                field("Contract Status"; "Contract Status")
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
            }
        }
        area(FactBoxes)
        {
            systempart(Control10; Links)
            {
                Visible = true;
            }
            systempart(Control9; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action13)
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
                    //IF (USERID = PurchSetup."DIRECTOR LEGAL") THEN BEGIN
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
                    /*IF (USERID <> PurchSetup."DIRECTOR LEGAL") THEN BEGIN
                       ERROR ('You do not have the right to this function');
                    END;*/
                end;
            }
        }
    }

    var
        PurchSetup: Record "Purchases & Payables Setup";
        UserRecID: Code[70];
        UserSetup: Record "User Setup";
        Text005: Label 'Are you sure you want to Assign this Contract to a Legal Officer?';
        contractrec: Record "Contract Management Header";
}
