codeunit 50002 "Email Helper"
{
    // Helpers used where the converted C/AL code relied on BC14 "SMTP Mail" features that
    // codeunit "Email Message" does not offer directly: attaching a file by server path and
    // adding a semicolon/comma-separated list of CC/BCC recipients.

    procedure AddFileAttachment(var EmailMessage: Codeunit "Email Message"; FilePath: Text; AttachmentName: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        FileMgt: Codeunit "File Management";
        AttachmentInStream: InStream;
    begin
        if AttachmentName = '' then
            AttachmentName := GetFileName(FilePath);
        FileMgt.BLOBImportFromServerFile(TempBlob, FilePath);
        TempBlob.CreateInStream(AttachmentInStream);
        EmailMessage.AddAttachment(
            CopyStr(AttachmentName, 1, 250),
            CopyStr(FileMgt.GetFileNameMimeType(AttachmentName), 1, 250),
            AttachmentInStream);
    end;

    procedure AddRecipients(var EmailMessage: Codeunit "Email Message"; RecipientType: Enum "Email Recipient Type"; Recipients: Text)
    var
        Recipient: Text;
    begin
        foreach Recipient in Recipients.Split(';', ',') do
            if Recipient.Trim() <> '' then
                EmailMessage.AddRecipient(RecipientType, Recipient.Trim());
    end;

    local procedure GetFileName(FilePath: Text): Text
    var
        Pos: Integer;
    begin
        Pos := StrLen(FilePath);
        while (Pos > 0) and not (FilePath[Pos] in ['\', '/']) do
            Pos -= 1;
        exit(CopyStr(FilePath, Pos + 1));
    end;
}
