page 57002 "Approved Payment Vouchers"
{
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Payment Voucher"), Status = const(Released), Posted = const(false), banked = const(false), "Archive Document" = const(false));
    PageType = List;
    CardPageId = "Approved Payment Voucher";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Select; Select)
                {
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field(Type; Type)
                {
                    Editable = false;
                }
                field("Pay Mode"; "Pay Mode")
                {
                    Editable = false;
                }
                field("Cheque No"; "Cheque No")
                {
                    Editable = false;
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Editable = false;
                }
                field(Payee; Payee)
                {
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field(Posted; Posted)
                {
                    Editable = false;
                }
                field("Posted By"; "Posted By")
                {
                    Editable = false;
                }
                field("Posted Date"; "Posted Date")
                {
                    Editable = false;
                }
                field("Total Amount"; "Total Amount")
                {
                    Editable = false;
                }
                field("Total VAT Amount"; "Total VAT Amount")
                {
                    Editable = false;
                }
                field("Total Witholding Tax Amount"; "Total Witholding Tax Amount")
                {
                    Editable = false;
                }
                field("VAT Wthheld six %"; "VAT Wthheld six %")
                {
                    Editable = false;
                }
                field("Total Retention Amount"; "Total Retention Amount")
                {
                    Editable = false;
                }
                field("Total Net Amount"; "Total Net Amount")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                    Editable = false;
                }
                field("Petty Cash Amount"; "Petty Cash Amount")
                {
                    Editable = false;
                }
                field(Project; Project)
                {
                    Editable = false;
                }
                field("Project Description"; "Project Description")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Banked Payment Voucher")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = SendTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Payments.RESET;
                    Payments.SETRANGE(Select,TRUE);
                    Payments.SETRANGE("Payment Type",Payments."Payment Type"::"Payment Voucher");
                    IF Payments.FIND('-') THEN BEGIN
                      REPEAT
                         Payments.banked:=TRUE;
                         Payments.MODIFY;
                        UNTIL Payments.NEXT=0;
                    END;
                    MESSAGE('Banked Successfully');
                end;
            }
            action("Archieve Document")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = AddAction;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to Archieve this Document??',FALSE) =TRUE THEN BEGIN
                      "Archive Document":=TRUE;
                      MESSAGE('Action Complete!');
                      END;
                end;
            }
        }
    }

    var
        UserSetup: Record "User Setup";
        Payments: Record Payments;

    trigger OnOpenPage()
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID",USERID);
        IF UserSetup.FINDSET THEN BEGIN
        IF UserSetup."Accounts User"=FALSE THEN
        SETRANGE("Created By", USERID);
        //ERROR('You do not have permision to view Payment Vouchers');
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID",USERID);
        IF UserSetup.FINDSET THEN BEGIN
        IF UserSetup."Accounts User"=FALSE THEN
          SETRANGE("Created By", USERID);
        //ERROR('You do not have permision to view Payment Vouchers');
        END;
    end;
}
