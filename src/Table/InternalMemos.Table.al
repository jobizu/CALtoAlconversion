table 56048 "Internal Memos"
{

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; RE; Text[250])
        {
        }
        field(3; "Employee UserID"; Code[100])
        {
            Caption = 'UserID';
        }
        field(4; From; Text[200])
        {
        }
        field(5; "No. Series"; Code[10])
        {
        }
        field(6; "To CEO"; Text[250])
        {
            Caption = 'To';
        }
        field(7; Through; Text[250])
        {
        }
        field(8; "Paragraph 1"; Text[250])
        {
        }
        field(9; "Paragraph 2"; Text[250])
        {
        }
        field(10; "Prepared By Date"; Date)
        {
        }
        field(11; "Approved By"; Code[250])
        {
        }
        field(12; "CEO Approval"; Code[250])
        {
        }
        field(13; "Approved By Date"; Date)
        {
        }
        field(14; "CEO Approval Date"; Date)
        {
        }
        field(15; Status; Option)
        {
            OptionCaption = 'Pending,Pending Approval,CEO Approval,Approved,Rejected,CEO Rejected';
            OptionMembers = Pending,"Pending Approval","CEO Approval",Approved,Rejected,"CEO Rejected";
        }
        field(16; Title; Text[250])
        {
        }
        field(17; Date; Date)
        {
        }
        field(18; "CEO Comments"; Text[250])
        {
        }
        field(19; "HOD ID"; Code[100])
        {
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        NoSetup: Record "Copyright Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Employees: Record Employee;
        Employees2: Record Employee;

    trigger OnInsert()
    begin
        IF Code = '' THEN
        BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Internal Memo Nos");
          if Code = '' then begin
              "No. Series" := NoSetup."Internal Memo Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Internal Memo Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Internal Memo Nos");
        END;

        Employees.RESET;
        Employees.SETFILTER(Employees."User ID",UPPERCASE(USERID));
        IF Employees.FIND('-') THEN
        BEGIN
          "Employee UserID":=USERID;
          From:=Employees."Job Title";
          "To CEO":='Executive Director';
          //HODID:=Employees."HOD ID";
          Date:=TODAY;

          Employees2.RESET;
          //Employees2.SETFILTER(Employees2."EMPL. No.",HODID);
          IF Employees2.FIND('-') THEN
          BEGIN
            Through:=Employees2."Job Title";
          END;

        END;
    end;
}
