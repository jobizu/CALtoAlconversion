codeunit 50018 "BC14 Compatibility"
{
    // Replacements for BC14 base-application functions that the converted objects call and that BC29 no longer has.

    procedure LookupUserID(var UserName: Code[50]): Boolean
    var
        User: Record User;
        UserSelection: Codeunit "User Selection";
    begin
        if not UserSelection.Open(User) then
            exit(false);
        UserName := User."User Name";
        exit(true);
    end;

    procedure ValidateUserID(UserName: Code[50])
    var
        UserSelection: Codeunit "User Selection";
    begin
        UserSelection.ValidateUserName(UserName);
    end;

    /// <summary>Returns true when the date is a non-working day in the base calendar.</summary>
    procedure CheckDateStatus(BaseCalendarCode: Code[10]; TargetDate: Date; var Description: Text[50]): Boolean
    var
        BaseCalendar: Record "Base Calendar";
        CustomizedCalendarChange: Record "Customized Calendar Change";
        CalendarManagement: Codeunit "Calendar Management";
        NonWorking: Boolean;
    begin
        Description := '';
        if not BaseCalendar.Get(BaseCalendarCode) then
            exit(false);
        CalendarManagement.SetSource(BaseCalendar, CustomizedCalendarChange);
        NonWorking := CalendarManagement.IsNonworkingDay(TargetDate, CustomizedCalendarChange);
        Description := CopyStr(CustomizedCalendarChange.Description, 1, MaxStrLen(Description));
        exit(NonWorking);
    end;

    /// <summary>Translates a BC14 Approval Entry "Document Type" ordinal to the BC29 enum value.</summary>
    procedure ApprovalDocumentType(BC14Ordinal: Integer): Enum "Approval Document Type"
    begin
        case BC14Ordinal of
            0 .. 5:
                exit(Enum::"Approval Document Type".FromInteger(BC14Ordinal));
            6 .. 27:
                exit(Enum::"Approval Document Type".FromInteger(50000 + BC14Ordinal - 6));
        end;
        exit(Enum::"Approval Document Type"::" ");
    end;

    /// <summary>Approval document type of a purchase document, including the custom purchase document types.</summary>
    procedure ApprovalDocumentType(PurchaseDocumentType: Enum "Purchase Document Type"): Enum "Approval Document Type"
    begin
        case PurchaseDocumentType of
            PurchaseDocumentType::"Store Requisition":
                exit(Enum::"Approval Document Type"::"Store Requisition");
            PurchaseDocumentType::"Purchase Requisition":
                exit(Enum::"Approval Document Type"::"Purchase Requisition");
        end;
        if PurchaseDocumentType.AsInteger() in [0 .. 5] then
            exit(Enum::"Approval Document Type".FromInteger(PurchaseDocumentType.AsInteger()));
        exit(Enum::"Approval Document Type"::" ");
    end;

    /// <summary>Uploads a file chosen by the user. Returns its temporary path on the server (the web client has no client paths), or '' when cancelled.</summary>
    procedure OpenFileDialog(WindowTitle: Text; DefaultFileName: Text; FileFilter: Text): Text
    var
        FileManagement: Codeunit "File Management";
        UploadedFile: File;
        InStr: InStream;
        OutStr: OutStream;
        ClientFileName: Text;
        ServerFileName: Text;
    begin
        if not UploadIntoStream(WindowTitle, '', FileFilter, ClientFileName, InStr) then
            exit('');
        ServerFileName := FileManagement.CombinePath(FileManagement.ServerCreateTempSubDirectory(), FileManagement.GetFileName(ClientFileName));
        UploadedFile.Create(ServerFileName);
        UploadedFile.CreateOutStream(OutStr);
        CopyStream(OutStr, InStr);
        UploadedFile.Close();
        exit(ServerFileName);
    end;

    /// <summary>Copies a file. Both paths are resolved on the server.</summary>
    procedure CopyClientFile(SourceFileName: Text; DestFileName: Text; Overwrite: Boolean)
    var
        FileManagement: Codeunit "File Management";
    begin
        FileManagement.CopyServerFile(SourceFileName, DestFileName, Overwrite);
    end;

    /// <summary>Moves a file. Both paths are resolved on the server.</summary>
    procedure MoveFile(SourceFileName: Text; DestFileName: Text)
    var
        FileManagement: Codeunit "File Management";
    begin
        if SourceFileName = DestFileName then
            exit;
        FileManagement.CopyServerFile(SourceFileName, DestFileName, false);
        FileManagement.DeleteServerFile(SourceFileName);
    end;

    /// <summary>BC14 "Customer Mgt.".ValidateOTP: compares the entry with the ID number of the employee linked to the user.</summary>
    procedure ValidateOTP(UserIDToCheck: Text; EnteredPassword: Text): Boolean
    var
        Employee: Record Employee;
        UserSetup: Record "User Setup";
    begin
        UserSetup.SetRange("User ID", UserIDToCheck);
        if not UserSetup.FindFirst() then
            exit(false);
        Employee.SetRange("No.", UserSetup."User Employee No.");
        if not Employee.FindFirst() then
            exit(false);
        if Employee."ID Number" <> EnteredPassword then
            Error('Invalid ID Number!!!');
        exit(true);
    end;
}
