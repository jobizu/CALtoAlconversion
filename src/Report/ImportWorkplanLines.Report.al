report 80000 "Import Workplan Lines"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(ExcelBuffer; "Excel Buffer")
        {

            trigger OnPreDataItem()
            begin
                ExcelBuffer.LOCKTABLE;
                ExcelBuffer.OpenBook(ServerFileName,SheetName);
                ExcelBuffer.ReadSheet;
                //getlastRowandColumnId;

                ExcelBuffer.RESET;
                ExcelBuffer.SETRANGE("Column No.",1);
                IF ExcelBuffer.FINDSET THEN
                Totalrows := ExcelBuffer.COUNT;

                 FOR I:=1 TO Totalrows DO
                   InsertData(I);

                ExcelBuffer.DELETEALL;
                MESSAGE('Import is Completed');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                field(ExcelExt; ExcelExt)
                {
                    Visible = false;
                }
            }
        }

        trigger OnQueryClosePage(CloseAction: Action): Boolean
        var
            Text001: Label 'Do you want to upload?';
        begin
            IF CloseAction=ACTION::OK THEN BEGIN
                ServerFileName:=FIleManagement.UploadFile(Text001,ExcelExt);
              IF ServerFileName='' THEN
                EXIT(FALSE);
               SheetName:=ExcelBuffer.SelectSheetsName(ServerFileName);
               IF SheetName='' THEN
                 EXIT(TRUE);
              END;
        end;
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ImportWorkplanLines.rdlc';
        }
    }

    var
        ServerFileName: Text;
        SheetName: Text;
        I: Integer;
        Totalrows: Integer;
        FIleManagement: Codeunit "File Management";
        ExcelExt: Text;

    procedure InsertData(RowNo: Integer)
    var
        WpLines: Record "Strategy Workplan Lines";
    begin
        WpLines.INIT;
        WpLines.SETRANGE(WpLines.No,GetValueAtCell(RowNo,1));
        WpLines.SETRANGE(WpLines."Strategy Plan ID",GetValueAtCell(RowNo,2));
        IF WpLines.FINDSET THEN BEGIN
           REPEAT
             EVALUATE(WpLines.No,GetValueAtCell(RowNo,1));
             EVALUATE(WpLines."Strategy Plan ID",GetValueAtCell(RowNo,2));
             EVALUATE(WpLines."Activity ID",GetValueAtCell(RowNo,3));
             EVALUATE(WpLines.Description,GetValueAtCell(RowNo,4));
             EVALUATE(WpLines."Imported Annual Target Qty",GetValueAtCell(RowNo,5));
             EVALUATE(WpLines."Imported Annual Budget Est.",GetValueAtCell(RowNo,6));
             EVALUATE(WpLines."Primary Directorate",GetValueAtCell(RowNo,7));
             EVALUATE(WpLines."Primary Department",GetValueAtCell(RowNo,8));
             UNTIL WpLines.NEXT=0;
          END;
    end;

    procedure GetValueAtCell(RowNo: Integer; ColNo: Integer) Text: Text
    var
        ExcelBuffer1: Record "Excel Buffer";
    begin
    end;
}
