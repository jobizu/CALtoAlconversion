table 50016 "Delegation Entries"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
        }
        field(2; "Delegation No"; Code[80])
        {
            TableRelation = "Document Approval Delegation";
        }
        field(3; "Current Approver ID"; Code[80])
        {
            TableRelation = "No. Series";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("Current Approver ID");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("Current Approver ID");
            end;
        }
        field(4; "New Approver ID"; Code[80])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("New Approver ID");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("New Approver ID");
            end;
        }
        field(5; "Start Date"; Date)
        {
        }
        field(6; Duration; DateFormula)
        {

            trigger OnValidate()
            begin
                "End Date":=CALCDATE(Duration,"Start Date");
            end;
        }
        field(7; "End Date"; Date)
        {
        }
        field(8; "Delegation Limits Approver ID"; Code[80])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("No. Series");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("No. Series");
            end;
        }
        field(9; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(10; Description; Text[250])
        {
        }
        field(11; "Entry Type"; Option)
        {
            OptionCaption = 'Delegation,Resumption';
            OptionMembers = Delegation,Resumption;
        }
        field(12; "Approval Code"; Code[20])
        {
        }
        field(14; "Alternate Approver ID"; Code[80])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("New Approver ID");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("New Approver ID");
            end;
        }
        field(15; Status; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Document Approval Delegation".Status where("Delegation No" = field("Delegation No")));
            OptionCaption = 'Open,Processed,Expired';
            OptionMembers = Open,Processed,Expired;
        }
    }
    keys
    {
        key(Key1; "Entry No")
        {
            Clustered = true;
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        LoginMgt: Codeunit "User Management";
        Text000: Label 'Processing Approval Delegation \From #1#########\ To   #2#########\ Delagated Authority #3#########';
        Text001: Label 'There is a current Delegation that is already open, Do u want to replace it?';
        NoSeriesMgt: Codeunit "No. Series";
        ApprovalSetup: Record "User Setup";

    procedure Delegate(Rec: Record "Document Approval Delegation")
    var
        UserSetup: Record "User Setup";
        CurrentDelegations: Record "Document Approval Delegation";
        Window: Dialog;
        ApprovalEntry: Record "Approval Entry";
    begin
        //Check if there is an already open delegation
        Window.OPEN(Text000,Rec."Current Approver ID",Rec."New Approver ID",Rec."Delegation Limits Approver ID");
        CurrentDelegations.RESET;
        CurrentDelegations.SETRANGE("Current Approver ID",Rec."Current Approver ID");
        CurrentDelegations.SETRANGE("New Approver ID",Rec."New Approver ID");
        CurrentDelegations.SETRANGE("Delegation Limits Approver ID",Rec."Delegation Limits Approver ID");
        CurrentDelegations.SETFILTER("Start Date",'>=%1',Rec."Start Date");
        CurrentDelegations.SETFILTER("End Date",'<=%1',"End Date");
        CurrentDelegations.SETFILTER("Delegation No",'<>%1',Rec."Delegation No");
         IF  CurrentDelegations.FIND('-') THEN BEGIN
              IF CONFIRM(Text001,FALSE) THEN BEGIN
                 REPEAT
                    CurrentDelegations."New Approver ID":=Rec."New Approver ID";
                    CurrentDelegations."Current Approver ID":=Rec."Current Approver ID";
                    CurrentDelegations."Start Date":=Rec."Start Date";
                    CurrentDelegations.Duration:=Rec.Duration;
                    CurrentDelegations."End Date":=Rec."End Date";
                    CurrentDelegations.MODIFY;
                  UNTIL CurrentDelegations.NEXT = 0
                 END
              ELSE
              EXIT;
           END ELSE BEGIN
               UserSetup.RESET;
               UserSetup.SETRANGE("Approver ID",Rec."Current Approver ID");
               IF UserSetup.FIND('-') THEN BEGIN
                  REPEAT
                  UserSetup."Approver ID":=Rec."New Approver ID";
                  UserSetup.MODIFY;
                  UNTIL
                  UserSetup.NEXT=0;
               END;

               //Modify all open approval entries other than Delagated Authority
               ApprovalEntry.RESET;
               ApprovalEntry.SETFILTER(Status,'%1|%2',ApprovalEntry.Status::Open,ApprovalEntry.Status::Created);
               ApprovalEntry.SETRANGE(ApprovalEntry."Approver ID",Rec."Current Approver ID");
               IF ApprovalEntry.FIND('-') THEN BEGIN
                  REPEAT
                  ApprovalEntry."Approver ID":=Rec."New Approver ID";
                  ApprovalEntry.MODIFY;
                  UNTIL
                  ApprovalEntry.NEXT=0;
               END;

               //Modify all open approval entries for Delagated Authority
               ApprovalEntry.RESET;
               ApprovalEntry.SETFILTER(Status,'%1|%2',ApprovalEntry.Status::Open,ApprovalEntry.Status::Created);
               ApprovalEntry.SETRANGE(ApprovalEntry."Approver ID",Rec."Delegation Limits Approver ID");
               IF ApprovalEntry.FIND('-') THEN BEGIN
                  REPEAT
                  ApprovalEntry."Approver ID":=Rec."Delegation Limits Approver ID";
                  ApprovalEntry.MODIFY;
                  UNTIL
                  ApprovalEntry.NEXT=0;
               END;

               Rec.Status:=Rec.Status::Processed;
               Rec.MODIFY;
           Window.UPDATE();
           SLEEP(2000);
           Window.CLOSE();
         END;
    end;
}
