table 70024 "Tender Suppliers"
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
            TableRelation = Bidders.Name where("Ref No." = field("Reference No."));
        }
        field(3; "Supplier Category"; Code[10])
        {
        }
        field(4; Awarded; Boolean)
        {
        }
        field(5; "Supplier No"; Code[20])
        {

            trigger OnValidate()
            begin
                //Bidder.RESET;
                //Bidder.SETRANGE(Bidder.Name);
                //IF Vendor.GET("Supplier No") THEN
                //  "Supplier Name":=Vendor.Name;
            end;
        }
        field(6; Remarks; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Reference No.", "Supplier No")
        {
            Clustered = true;
        }
    }

    var
        ProcurementRequest: Record "Procurement Request";
        Vendor: Record Vendor;
        Bidder: Record Bidders;

    procedure CreateQuote(var SupplierSelection: Record "Tender Suppliers")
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
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Quote;
        PurchaseHeader."No.":='';
        PurchaseHeader."Buy-from Vendor No.":="Supplier No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        //PurchaseHeader."Procurement Plan Year":=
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
    end;
}
