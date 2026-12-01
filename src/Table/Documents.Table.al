table 69216 Documents
{
    LookupPageId = "HR Leave Documents";
    DrillDownPageId = "HR Leave Documents";

    fields
    {
        field(1; "Doc No."; Code[20])
        {
        }
        field(2; "Document Description"; Text[200])
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                CompanyDocs.RESET;
                CompanyDocs.SETRANGE("Document Description","Document Description");
                IF CompanyDocs.FINDFIRST THEN ERROR('Document already exists');
            end;
        }
        field(3; "Document Link"; Text[200])
        {
        }
        field(6; "Attachment No."; Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(7; "Language Code (Default)"; Code[10])
        {
            TableRelation = Language;
        }
        field(8; Attachment; Option)
        {
            OptionMembers = No,Yes;
            Editable = false;
        }
        field(9; "No. Series"; Code[20])
        {
        }
        field(10; Type; Option)
        {
            OptionCaption = 'Company,Leave,Payment Voucher,HrJobs,Employee,Discplinary';
            OptionMembers = Company,Leave,"Payment Voucher",HrJobs,Employee,Discplinary;
        }
    }
    keys
    {
        key(Key1; "Doc No.", "Document Description")
        {
            Clustered = true;
        }
    }

    var
        CompanyDocs: Record Documents;
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF "Doc No." = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD("Company Documents");
          if "Doc No." = '' then begin
              "No. Series" := HRSetup."Company Documents";
              if NoSeriesMgt.AreRelated(HRSetup."Company Documents", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Doc No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HRSetup."Company Documents");
        END;
    end;
}
