table 70035 "Contract Interaction Language"
{
    Caption = 'Segment Interaction Language';
    LookupPageId = "Segment Interaction Languages";

    fields
    {
        field(1; "Segment No."; Code[20])
        {
            TableRelation = "Contract Management Header";
            Caption = 'Segment No.';
        }
        field(2; "Segment Line No."; Integer)
        {
            TableRelation = "Segment Line"."Line No." where("Segment No." = field("Segment No."));
            Caption = 'Segment Line No.';
        }
        field(3; "Language Code"; Code[10])
        {
            TableRelation = Language;
            Caption = 'Language Code';
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(5; "Attachment No."; Integer)
        {
            Caption = 'Attachment No.';
        }
        field(6; Subject; Text[50])
        {
            Caption = 'Subject';

            trigger OnValidate()
            var
                SegHeader: Record "Segment Header";
                SegLine: Record "Segment Line";
                UpdateLines: Boolean;
            begin
                SegHeader.GET("Segment No.");
                IF "Segment Line No." = 0 THEN
                  IF SegHeader.SegLinesExist('') THEN
                    UpdateLines := CONFIRM(STRSUBSTNO(Text005,FIELDCAPTION(Subject)),TRUE);

                IF SegHeader."Language Code (Default)" = "Language Code" THEN
                  IF SegHeader."Subject (Default)" = xRec.Subject THEN BEGIN
                    SegHeader."Subject (Default)" := Subject;
                    SegHeader.MODIFY;
                    MODIFY;
                  END;

                IF NOT UpdateLines THEN
                  EXIT;

                SegLine.SETRANGE("Segment No.","Segment No.");
                IF "Segment Line No." = 0 THEN
                  SegLine.SETRANGE("Interaction Template Code",SegHeader."Interaction Template Code")
                ELSE BEGIN
                  SegLine.GET("Segment No.","Segment Line No.");
                  SegLine.SETRANGE("Interaction Template Code",SegLine."Interaction Template Code");
                END;
                SegLine.SETRANGE("Language Code","Language Code");
                SegLine.SETRANGE(Subject,xRec.Subject);
                SegLine.MODIFYALL(Subject,Subject);
            end;
        }
    }
    keys
    {
        key(Key1; "Segment No.", "Language Code")
        {
            Clustered = true;
        }
    }

    var
        Text000: Label 'You have canceled the create process.';
        Text001: Label 'Replace existing attachment?';
        Text002: Label 'The import was canceled or the specified file could not be accessed. The import failed.';
        Text003: Label 'Inherited';
        Text004: Label 'Unique';
        Text005: Label 'You have modified %1.\\Do you want to update the segment lines with the same Interaction Template Code and Language Code?';

    procedure CreateAttachment()
    var
        SegInteractLanguage: Record "Segment Interaction Language";
        // BC29: Codeunit 'WordManagement' is missing
        // WordManagement: Codeunit WordManagement;
        NewAttachmentNo: Integer;
    begin
        IF "Attachment No." <> 0 THEN BEGIN
          IF NOT CONFIRM(Text001,FALSE) THEN
            EXIT;
          RemoveAttachment(FALSE);
        END;

        // BC29: Codeunit WordManagement was removed
        // NewAttachmentNo := WordManagement.CreateWordAttachment("Segment No." + ' ' + Description,"Language Code");
        IF NewAttachmentNo <> 0 THEN BEGIN
          "Attachment No." := NewAttachmentNo;
          IF SegInteractLanguage.GET("Segment No.","Segment Line No.","Language Code") THEN
            MODIFY
          ELSE
            INSERT(TRUE);
          UpdateSegLineAttachment(0);
        END ELSE
          ERROR(Text000);
    end;

    procedure OpenAttachment()
    var
        Attachment: Record Attachment;
    begin
        IF "Attachment No." = 0 THEN
          EXIT;
        Attachment.GET("Attachment No.");
        Attachment.OpenAttachment("Segment No." + ' ' + Description,FALSE,"Language Code");
    end;

    procedure CopyFromAttachment()
    var
        SegInteractLanguage: Record "Segment Interaction Language";
        AttachmentManagement: Codeunit AttachmentManagement;
        NewAttachNo: Integer;
    begin
        IF "Attachment No." <> 0 THEN BEGIN
          IF NOT CONFIRM(Text001,FALSE) THEN
            EXIT;
          RemoveAttachment(FALSE);
          COMMIT;
        END;

        SegInteractLanguage.SETRANGE("Segment No.","Segment No.");
        SegInteractLanguage.SETFILTER("Attachment No.",'<>%1&<>%2',0,"Attachment No.");
        IF PAGE.RUNMODAL(0,SegInteractLanguage) = ACTION::LookupOK THEN BEGIN
          NewAttachNo := AttachmentManagement.InsertAttachment(SegInteractLanguage."Attachment No.");
          IF NewAttachNo <> 0 THEN BEGIN
            "Attachment No." := NewAttachNo;
            MODIFY;
            UpdateSegLineAttachment(0);
          END;
        END;
    end;

    procedure ImportAttachment()
    var
        Attachment: Record Attachment;
    begin
        IF "Attachment No." <> 0 THEN BEGIN
          IF NOT CONFIRM(Text001,FALSE) THEN
            EXIT;
          RemoveAttachment(FALSE);
        END;

        IF Attachment.ImportAttachmentFromClientFile('',FALSE,FALSE) THEN BEGIN
          "Attachment No." := Attachment."No.";
          MODIFY;
          UpdateSegLineAttachment(0);
        END ELSE
          ERROR(Text002);
    end;

    procedure ExportAttachment()
    var
        Attachment: Record Attachment;
        FileName: Text[1024];
    begin
        IF Attachment.GET("Attachment No.") THEN BEGIN
          IF Attachment."Storage Type" = Attachment."Storage Type"::Embedded THEN
            Attachment.CALCFIELDS("Attachment File");
          Attachment.ExportAttachmentToClientFile(FileName);
        END;
    end;

    procedure RemoveAttachment(Prompt: Boolean)
    var
        Attachment: Record Attachment;
        OldAttachmentNo: Integer;
    begin
        OldAttachmentNo := "Attachment No.";
        IF Attachment.GET("Attachment No.") AND (NOT Attachment."Read Only") THEN
          IF Attachment.RemoveAttachment(Prompt) THEN BEGIN
            "Attachment No." := 0;
            MODIFY;
          END;
        UpdateSegLineAttachment(OldAttachmentNo);
    end;

    procedure UpdateSegLineAttachment(OldAttachmentNo: Integer)
    var
        SegLine: Record "Segment Line";
        SegHeader: Record "Segment Header";
    begin
        /*IF "Segment Line No." = 0 THEN BEGIN
          SegHeader.GET("Segment No.");
          SegLine.SETRANGE("Segment No.","Segment No.");
          SegLine.SETRANGE("Interaction Template Code",SegHeader."Interaction Template Code");
          SegLine.SETRANGE("Language Code","Language Code");
          SegLine.SETRANGE("Attachment No.",OldAttachmentNo);
          SegLine.MODIFYALL("Attachment No.","Attachment No.");
        END ELSE BEGIN
          SegLine.SETRANGE("Segment No.","Segment No.");
          SegLine.SETRANGE("Line No.","Segment Line No.");
          SegLine.SETRANGE("Attachment No.",OldAttachmentNo);
          IF SegLine.FINDFIRST THEN BEGIN
            SegLine."Attachment No." := "Attachment No.";
            SegLine.MODIFY;
          END;
        END;
        */
    end;

    procedure AttachmentText(): Text[30]
    begin
        IF "Attachment No." = 0 THEN
          EXIT('');

        IF "Segment Line No." = 0 THEN
          EXIT(Text003);

        EXIT(Text004);
    end;

    procedure Caption() CaptionText: Text[260]
    var
        SegHeader: Record "Segment Header";
        SegLine: Record "Segment Line";
        Cont: Record Contact;
    begin
        SegHeader.GET("Segment No.");
        CaptionText := FORMAT("Segment No.") + ' ' + SegHeader.Description;
        IF "Segment Line No." <> 0 THEN BEGIN
          SegLine.GET("Segment No.","Segment Line No.");
          IF Cont.GET(SegLine."Contact No.") THEN;
          CaptionText := CaptionText + ' ' + FORMAT(SegLine."Contact No.") + ' ' + Cont.Name;
        END;
    end;

    trigger OnInsert()
    var
        Cont: Record Contact;
        SegHeader: Record "Segment Header";
        SegLine: Record "Segment Line";
        SegInteractLanguage: Record "Segment Interaction Language";
        FirstSegIntLanguage: Boolean;
    begin
        /*IF "Segment Line No." = 0 THEN BEGIN
          SegInteractLanguage.SETRANGE("Segment No.","Segment No.");
          SegInteractLanguage.SETRANGE("Segment Line No.",0);
          FirstSegIntLanguage := NOT SegInteractLanguage.FINDFIRST;

          SegLine.SETRANGE("Segment No.","Segment No.");
          SegHeader.GET("Segment No.");
          SegLine.SETRANGE("Interaction Template Code",SegHeader."Interaction Template Code");
          IF SegLine.FIND('-') THEN
            REPEAT
              IF FirstSegIntLanguage THEN BEGIN
                IF SegLine.AttachmentInherited OR
                   (SegLine."Attachment No." = 0)
                THEN BEGIN
                  SegLine."Language Code" := "Language Code";
                  SegLine.Subject := Subject;
                  SegLine."Attachment No." := "Attachment No.";
                  SegLine.MODIFY;
                END
              END ELSE
                IF SegLine.AttachmentInherited OR (SegLine."Attachment No." = 0) THEN
                  IF Cont.GET(SegLine."Contact No.") THEN
                    IF Cont."Language Code" = "Language Code" THEN BEGIN
                      SegLine."Language Code" := "Language Code";
                      SegLine.Subject := Subject;
                      SegLine."Attachment No." := "Attachment No.";
                      SegLine.MODIFY;
                    END;
            UNTIL SegLine.NEXT = 0;
        END ELSE BEGIN
          SegLine.GET("Segment No.","Segment Line No.");
          SegLine."Language Code" := "Language Code";
          SegLine.Subject := Subject;
          SegLine."Attachment No." := "Attachment No.";
          SegLine.MODIFY;
        END;
        */
    end;

    trigger OnDelete()
    var
        SegHeader: Record "Segment Header";
        SegLine: Record "Segment Line";
        Cont: Record Contact;
        SegInteractLanguage: Record "Segment Interaction Language";
    begin
        SegHeader.GET("Segment No.");
        IF ("Segment Line No." = 0) AND
           ("Language Code" = SegHeader."Language Code (Default)")
        THEN BEGIN
          SegInteractLanguage.SETRANGE("Segment No.","Segment No.");
          SegInteractLanguage.SETRANGE("Segment Line No.",0);
          SegInteractLanguage.SETFILTER("Language Code",'<>%1',"Language Code");
          IF SegInteractLanguage.FINDFIRST THEN BEGIN
            SegHeader."Language Code (Default)" := SegInteractLanguage."Language Code";
            SegHeader."Subject (Default)" := SegInteractLanguage.Subject;
          END ELSE BEGIN
            SegHeader."Language Code (Default)" := '';
            SegHeader."Subject (Default)" := '';
          END;
          SegHeader.MODIFY;
        END;
        SegHeader.CALCFIELDS("Attachment No.");

        IF "Segment Line No." = 0 THEN BEGIN
          SegLine.SETRANGE("Segment No.","Segment No.");
          SegLine.SETRANGE("Attachment No.","Attachment No.");
          IF SegLine.FIND('-') THEN
            REPEAT
              IF Cont.GET(SegLine."Contact No.") THEN BEGIN
                IF (Cont."Language Code" <> "Language Code") AND
                   SegInteractLanguage.GET("Segment No.",0,Cont."Language Code")
                THEN BEGIN
                  SegLine."Language Code" := Cont."Language Code";
                  SegLine.Subject := SegInteractLanguage.Subject;
                  SegLine."Attachment No." := SegInteractLanguage."Attachment No.";
                END ELSE BEGIN
                  SegLine."Language Code" := SegHeader."Language Code (Default)";
                  SegLine.Subject := SegHeader."Subject (Default)";
                  SegLine."Attachment No." := SegHeader."Attachment No.";
                END;
                SegLine.MODIFY;
              END;
            UNTIL SegLine.NEXT = 0;
        END ELSE BEGIN // UNIQUE Attachment
          SegLine.GET("Segment No.","Segment Line No.");
          IF SegLine."Attachment No." = "Attachment No." THEN BEGIN
            SegInteractLanguage.SETRANGE("Segment No.","Segment No.");
            SegInteractLanguage.SETRANGE("Segment Line No.","Segment Line No.");
            SegInteractLanguage.SETFILTER("Language Code",'<>%1',"Language Code");
            IF SegInteractLanguage.FINDFIRST THEN BEGIN
              SegLine."Language Code" := SegInteractLanguage."Language Code";
              SegLine.Subject := SegInteractLanguage.Subject;
              SegLine."Attachment No." := SegInteractLanguage."Attachment No.";
            END ELSE
              IF SegLine."Interaction Template Code" = SegHeader."Interaction Template Code" THEN BEGIN
                Cont.GET(SegLine."Contact No.");
                IF SegInteractLanguage.GET("Segment No.",0,Cont."Language Code") THEN BEGIN
                  SegLine."Language Code" := Cont."Language Code";
                  SegLine.Subject := SegInteractLanguage.Subject;
                  SegLine."Attachment No." := SegInteractLanguage."Attachment No.";
                END ELSE BEGIN
                  SegLine."Language Code" := SegHeader."Language Code (Default)";
                  SegLine.Subject := SegHeader."Subject (Default)";
                  SegLine."Attachment No." := SegHeader."Attachment No.";
                END;
              END ELSE BEGIN
                SegLine."Language Code" := '';
                SegLine.Subject := '';
                SegLine."Attachment No." := 0;
              END;
            SegLine.MODIFY;
          END;
        END;

        RemoveAttachment(FALSE);
    end;

    trigger OnRename()
    var
        SegHeader: Record "Segment Header";
        SegLine: Record "Segment Line";
        Cont: Record Contact;
    begin
        SegHeader.GET("Segment No.");
        SegHeader.CALCFIELDS("Attachment No.");
        IF ("Segment Line No." = 0) AND
           (SegHeader."Language Code (Default)" = xRec."Language Code")
        THEN BEGIN
          SegHeader."Language Code (Default)" := "Language Code";
          SegHeader.MODIFY;
        END;

        IF "Segment Line No." = 0 THEN BEGIN
          SegLine.SETRANGE("Segment No.","Segment No.");
          SegLine.SETRANGE("Attachment No.","Attachment No.");
          IF SegLine.FIND('-') THEN
            REPEAT
              SegLine."Language Code" := SegHeader."Language Code (Default)";
              SegLine."Attachment No." := SegHeader."Attachment No.";
              SegLine.MODIFY;
            UNTIL SegLine.NEXT = 0;

          SegLine.RESET;
          SegLine.SETRANGE("Segment No.","Segment No.");
          SegLine.SETRANGE("Interaction Template Code",SegHeader."Interaction Template Code");
          IF SegLine.FIND('-') THEN
            REPEAT
              IF SegLine.AttachmentInherited OR (SegLine."Attachment No." = 0) THEN
                IF Cont.GET(SegLine."Contact No.") THEN
                  IF Cont."Language Code" = "Language Code" THEN BEGIN
                    SegLine."Language Code" := "Language Code";
                    SegLine.Subject := Subject;
                    SegLine."Attachment No." := "Attachment No.";
                    SegLine.MODIFY;
                  END;
            UNTIL SegLine.NEXT = 0;
        END ELSE BEGIN
          SegLine.GET("Segment No.","Segment Line No.");
          IF SegLine."Language Code" = xRec."Language Code" THEN BEGIN
            SegLine."Language Code" := "Language Code";
            SegLine."Attachment No." := "Attachment No.";
            SegLine.MODIFY;
          END;
        END;
    end;
}
