table 70015 "Supplier Selection1"
{

    fields
    {
        field(1; "Reference No."; Code[50])
        {
            TableRelation = "Procurement Request";

            trigger OnValidate()
            begin
                IF ProcurementRequest.GET("Reference No.") THEN
                BEGIN
                "Supplier Category":=ProcurementRequest."Supplier Category";
                END;
            end;
        }
        field(2; "Supplier Name"; Text[100])
        {
            TableRelation = "Prequalified Suppliers1".Name where(Category = field("Supplier Category"));
        }
        field(3; "Supplier Category"; Code[10])
        {
        }
        field(4; Awarded; Boolean)
        {

            trigger OnValidate()
            begin
                /*AwardedSuppliers.RESET;
                AwardedSuppliers.SETRANGE("Reference No.","Reference No.");
                AwardedSuppliers.SETRANGE(Awarded,TRUE);
                  IF AwardedSuppliers.FIND('-') THEN
                    ERROR(Text000,AwardedSuppliers."Supplier Name");
                 */
            end;
        }
        field(5; "Receipt No."; Code[50])
        {
            TableRelation = "Receipts Header1";
        }
        field(6; Date; Date)
        {
        }
        field(7; Receiver; Code[50])
        {
            TableRelation = User;
        }
        field(8; Comments; Text[250])
        {
        }
        field(9; Invited; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Physical Address"; Text[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Prequalified Suppliers1"."Physical Address" where("Ref No." = field("Reference No.")));
        }
    }
    keys
    {
        key(Key1; "Reference No.", "Supplier Name")
        {
            Clustered = true;
        }
    }

    var
        ProcurementRequest: Record "Procurement Request";
        AwardedSuppliers: Record "Supplier Selection1";
        Text000: Label 'You cannot award more than one Supplier, Supplier %1 has already been awarded';

    procedure CreateQuote(var SupplierSelection: Record "Supplier Selection1")
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseRequest: Record "Procurement Request";
        PreQualifiedList: Record "Prequalified Suppliers1";
        ProcurementRequestLine: Record "Procurement Request Lines";
    begin
        /* Create a supplier from the list of Pre-Qualified Suppliers */
        IF Awarded THEN
        BEGIN
        PreQualifiedList.RESET;
        PreQualifiedList.SETRANGE(PreQualifiedList.Name,SupplierSelection."Supplier Name");
        PreQualifiedList.SETRANGE(PreQualifiedList.Category,SupplierSelection."Supplier Category");
        IF PreQualifiedList.FIND('-') THEN
        BEGIN
        IF PreQualifiedList."Vendor No"='' THEN
        IF CONFIRM('The system will create Vendor %1 Do you want to continue?',TRUE,SupplierSelection."Supplier Name") THEN
        BEGIN
        PreQualifiedList.CreateVend(PreQualifiedList);

        END;

        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Quote;
        PurchaseHeader."No.":='';
        PurchaseHeader."Buy-from Vendor No.":=PreQualifiedList."Vendor No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        IF PurchaseRequest.GET(SupplierSelection."Reference No.") THEN BEGIN
        PurchaseHeader."Procurement Plan Item":=PurchaseRequest."Procurement Method";
        PurchaseHeader."No.":=PurchaseRequest."Requisition No";
        PurchaseHeader."Request Ref No":=PurchaseRequest.No;

        END;
        PurchaseHeader.INSERT(TRUE);

        ProcurementRequestLine.RESET;
        ProcurementRequestLine.SETRANGE(ProcurementRequestLine."Requisition No",SupplierSelection."Reference No.");
        IF ProcurementRequestLine.FIND('-') THEN
        REPEAT

        PurchaseLine.INIT;
        PurchaseLine."Document Type":=PurchaseHeader."Document Type";
        PurchaseLine."Document No.":=PurchaseHeader."No.";
        PurchaseLine."Line No.":=ProcurementRequestLine."Line No";
        PurchaseLine.Type:=ProcurementRequestLine.Type;
        PurchaseLine."No.":=ProcurementRequestLine.No;
        //MESSAGE('pURCHASE nO. %1',PurchaseLine."No.");
        PurchaseLine.VALIDATE(PurchaseLine."No.");
        PurchaseLine.Description:=ProcurementRequestLine.Description;
        PurchaseLine."Unit of Measure":=ProcurementRequestLine."Unit of Measure";
        PurchaseLine.Quantity:=ProcurementRequestLine.Quantity;
        PurchaseLine.VALIDATE(Quantity);
        PurchaseLine."Direct Unit Cost":=ProcurementRequestLine."Unit Price";
        PurchaseLine.VALIDATE("Direct Unit Cost");
        PurchaseLine.INSERT;


        UNTIL ProcurementRequestLine.NEXT=0;
        END;
        CODEUNIT.RUN(CODEUNIT::"Purch.-Quote to Order (Yes/No)",PurchaseHeader);
        END;
    end;
}
