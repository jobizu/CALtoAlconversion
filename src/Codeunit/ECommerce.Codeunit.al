codeunit 50014 ECommerce
{

    trigger OnRun()
    var
        fileName: Text;
    begin
        //MESSAGE(FORMAT(FnUpdateCart(296, 10.00)))
        //GetItemImage('BOOK004112')
        //fnShowpass('CUST5534');
        //getCustomerStatement('CUST5534',100818D,101219D);
        //fnCustomerStateReport('CUST5534','custstatementTest.pdf','08/10/18..12/10/18')
        //fnBLOBCustomerStatement('CUST5534',081018D,121018D);
        //MESSAGE(FORMAT(getCustomerStatement('CUST5534',081018D,121018D)));
        MESSAGE(FORMAT(FnUpdateCartWIP('172_17_21_193', 'CUST5534')));
        //MESSAGE(FORMAT(resetPassword('kevinnzioka@dynasoft.co.ke', '1111','1111', '1111')))

        //ForgotWEmailPassword('kevinnzioka@dynasoft.co.ke');
        //ForgotPassword('CUST5534');
    end;

    var
        Customer: Record Customer;
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        ECommerceUsers: Record HRPortalUsers;
        Cart: Record "Missing Table 56902";
        Item: Record Item;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        objCustomer: Record Customer;
        SalesLineDiscount: Record "Sales Line Discount";
        Wishlist: Record "Hr Jobs Applicants";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesHeader1: Record "Sales Header";
        FILESPATH: Label '\\LHP-NAV-TEST\Downloads\';
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        IMAGEPATH: Label '\\LHP-NAV-TEST\images_optimized\ ';
        testpath: Label 'C:\ServiceTest\downloadtest\';

    procedure GetItemImage(ItemNo: Code[50]) photo: Text
    begin
        //photo:= 'avatar.png';
        Item.RESET;
        Item.SETRANGE(Item."No.", ItemNo);
        IF Item.FIND('-') THEN BEGIN
        Item.Picture.EXPORTFILE(IMAGEPATH+ItemNo+'.jpg');
        IF FILE.EXISTS(IMAGEPATH+ItemNo+'-1.jpg') THEN
          photo:=ItemNo+'-1.jpg';
          MESSAGE(FORMAT(photo));
        END
        ELSE BEGIN
          photo:='noimage.jpg';
          MESSAGE(FORMAT(photo));
        END;
        EXIT(photo);
    end;

    procedure AddToCart(CustomerNo: Code[50]; ProductId: Code[50]; Quantity: Decimal; IPAddress: Text; CookieID: Text) status: Text
    begin
        IF Item.GET(ProductId) THEN BEGIN
          Cart.RESET;
          Cart.SETRANGE(CustomerNo, CustomerNo);
          Cart.SETRANGE("Product Id", ProductId);
          IF Cart.FINDSET THEN BEGIN
            Cart.Quantity:= Cart.Quantity+Quantity;
            Cart."Unit Price":= Item."Unit Price";
            Cart.PercentageDiscount:= getCartDiscount(Cart);
             IF Cart.MODIFY(TRUE) THEN BEGIN
                  status:= 'success*The item was successfully added to your cart';
                  END ELSE BEGIN
                    status:= 'danger*The item could not be added to your cart';
                    END;
            END ELSE BEGIN
            Cart.INIT;
            Cart.CustomerNo:= CustomerNo;
            Cart.Quantity:= Quantity;
            Cart."Product Id":= ProductId;
            Cart."Unit Price":= Item."Unit Price";
            Cart.PercentageDiscount:= getCartDiscount(Cart);
            Cart.CookieId:= CookieID;
            Cart."IP Address":= IPAddress;
            IF Cart.INSERT(TRUE) THEN BEGIN
              status:= 'success*The item was successfully added to your cart';
            END ELSE BEGIN
              status:= 'danger*The item could not be added to your cart';
            END;
        END;
        END ELSE BEGIN
          status:='danger*The selected product does not exist';
        END;
    end;

    procedure CheckOut(CustomerNo: Code[50]) status: Text
    var
        body: Text;
        fileName: Text;
        orderCount: Integer;
        orderNo: Code[50];
    begin
        orderCount:=0;
        IF Customer.GET(CustomerNo) THEN BEGIN
        Cart.RESET;
        Cart.SETRANGE(CustomerNo, CustomerNo);
        IF Cart.FINDSET THEN BEGIN
          REPEAT
            IF orderCount=0 THEN BEGIN
             orderNo:= createSalesOrder(CustomerNo);
          END;
          orderCount:= orderCount+1;
          IF orderCount=20 THEN
            orderCount:= 0;
            SalesLine.INIT;
            SalesLine."Document Type":= SalesLine."Document Type"::Order;
            SalesLine."Document No.":= orderNo;
            SalesLine.VALIDATE("Document No.");
            SalesLine."Line No.":= Cart.id;
            SalesLine.Type:= SalesLine.Type::Item;
            SalesLine."No.":= Cart."Product Id";
            SalesLine.VALIDATE("No.");
            SalesLine.Quantity:= Cart.Quantity;
            SalesLine.VALIDATE(Quantity);
            SalesLine."From the Portal":=TRUE;
            IF SalesLine.INSERT(TRUE) THEN
              Cart.DELETE(TRUE);
              //Cart.MODIFY;
            UNTIL Cart.NEXT = 0;
            status:= 'success*Your order was successfully created. Please check your email for your order confirmation';
            END ELSE BEGIN
              status:= 'danger*You order could not be created';
            END;
          END ELSE BEGIN
             status:= 'danger*The customer account does not exist';
        END;
    end;

    procedure CreateCustomerAccount(customerNumber: Code[50]; emailAddress: Text; password: Text) status: Text
    var
        error: Boolean;
        emailBody: Text;
    begin
        IF Customer.GET(customerNumber) THEN BEGIN
          IF ECommerceUsers.GET(emailAddress) THEN BEGIN
            status:='danger*Seems you already have an account. Please use the forgot password link';
            END ELSE BEGIN
          //get email
        IF Customer."E-Mail" <> '' THEN BEGIN
        //add User to users
        ECommerceUsers.INIT;
        ECommerceUsers.customerNo:= customerNumber;
        //ECommerceUsers."ID No":= Customer.Id;
        ECommerceUsers.Password:= password;// FORMAT(password);
        ECommerceUsers.EMail:= Customer."E-Mail";
        ECommerceUsers.Name:= Customer.Name;
        IF ECommerceUsers.INSERT(TRUE) THEN BEGIN
        //send customer email
        emailBody:= 'Dear '+Customer.Name+', <br/> Thank you for creating an account with Longhorm publishers.Your one time password is <strong>'+FORMAT(password)+'</strong>.Kindly Reset the Password on Login<BR>'+
                    'Click the following link to acess the'+' '+'<b><a href="https://customer.longhornpublishers.com/">Longhorn Portal</a></b><BR>'
                    +'<BR>';
        sendEmail(Customer."E-Mail", 'PORTAL ACCOUNT CREATION', emailBody);
        status:= 'success*You account was successfully created. Please use the password sent via your email to log in';
        END ELSE BEGIN
          status:= 'danger*Your account could not be created';
          END;
            END ELSE BEGIN
              status:= 'danger*Your account does not have a valid email address. Please contact Longhorn Publishers PLC to update your details';
              END;
              END;
         END ELSE BEGIN
          status:= 'danger*A user account with the given customer number does not exist';
          END;
    end;

    local procedure sendEmail(emailAddress: Text; subject: Text; body: Text)
    begin
        smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
        smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
        SMTPMail.Create(emailAddress, subject, body, TRUE);
        begin if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then Error(GetLastErrorText()); end
    end;

    procedure resetPassword(email: Text; currentPassword: Text; newPassword: Text; confirmPassword: Text) status: Text
    var
        emailBody: Text;
        password: Integer;
        changedate: Text;
    begin
        //ensure customer exists
        Customer.RESET;
        Customer.SETRANGE("E-Mail", email);
        IF Customer.FINDSET() THEN BEGIN
          ECommerceUsers.RESET;
          ECommerceUsers.SETRANGE(EMail, email);
          IF ECommerceUsers.FINDSET() THEN BEGIN
            IF ECommerceUsers.Password=currentPassword THEN BEGIN
              IF newPassword=confirmPassword THEN BEGIN
                IF STRLEN(newPassword)<4 THEN BEGIN
                    status:='danger*The new password is too short. Minimum characters are four (4)';
                  END ELSE BEGIN
                    ECommerceUsers.Password:= newPassword;
                    ECommerceUsers."Changed Password":= TRUE;
                    ECommerceUsers.EMail:= Customer."E-Mail";
                    ECommerceUsers.Name:= Customer.Name;
                    ECommerceUsers.CreatedDate:=FORMAT(CURRENTDATETIME);
                    changedate:=FORMAT(ECommerceUsers.CreatedDate);
                    IF ECommerceUsers.MODIFY(TRUE) THEN BEGIN
                      //send customer email
               emailBody:= 'Dear '+Customer.Name+', <br/>Your password was successfully changed on'+'   '+'<strong>'+ECommerceUsers.CreatedDate+'</strong>.Your new password is <strong>'+ECommerceUsers.Password+'</strong>.<BR>'+
                    'Click the following link to acess the'+' '+'<b><a href="https://customer.longhornpublishers.com/">Longhorn Portal</a></b><BR>'
                    +'<BR>';
             sendEmail(Customer."E-Mail", 'ACCOUNT PASSWORD', emailBody);

                         status:='success*Your pasword was successfully updated.';
                      END ELSE BEGIN
                           status:='danger*Your password could not be updated. Please try again';
                        END;
                    END;
                END ELSE BEGIN
                    status:='danger*New password does not match confirm new password';
                  END;
              END ELSE BEGIN
                  status:='danger*The current password you have entered is wrong';
                END;
            END ELSE BEGIN
              status:='danger*An account for the chosen customer does not exist. Kindly use the signup link';
              END;
          END ELSE BEGIN
            status:='danger*The specified customer does not exist';
            END;
    end;

    procedure getCustomerStatement(customerNo: Code[20]; DateForm: Date; DateTo: Date) status: Text
    begin
        Customer.RESET;
        Customer.SETRANGE("No.", customerNo);
        IF Customer.FINDSET() THEN BEGIN
            objCustomer.SETFILTER("Date Filter", FORMAT(DateForm)+'..'+FORMAT(DateTo));
            IF EXISTS(FILESPATH+customerNo+'.pdf') THEN BEGIN
              ERASE(FILESPATH+customerNo+'.pdf');
            END;
            REPORT.SAVEASPDF(50053,FILESPATH+customerNo+'.pdf',objCustomer);
            status:= FILESPATH;//'success*Downloads\'+customerNo+'.pdf';
          END ELSE BEGIN
          status:='danger*The customer does not exist';
        END;
    end;

    procedure removeFromCart(customerNumber: Code[50]; CartId: Integer) status: Text
    begin
        Cart.RESET;
        Cart.SETRANGE(id, CartId);
        Cart.SETRANGE(CustomerNo, customerNumber);
        IF Cart.FINDSET THEN BEGIN
          IF Cart.DELETE(TRUE) THEN BEGIN
             status:='success*Item removed from cart!';
            END ELSE BEGIN
              status:='danger*Error occured while deleting!';
              END
        END ELSE BEGIN
        status:='danger*Item not found!';
        END
    end;

    procedure addToWishList(productId: Code[20]; customerNo: Code[20]) status: Text
    begin
        status:='danger*The product could not be added to the wishlist';
        IF Item.GET(productId) THEN BEGIN
          Wishlist.RESET;
          Wishlist.SETRANGE(CustomerNo, customerNo);
          Wishlist.SETRANGE("Product Id", productId);
          IF Wishlist.FINDSET THEN BEGIN
             status:= 'danger*The item already exists in your wishlist';

            END ELSE BEGIN
                Wishlist.INIT;
                Wishlist.CustomerNo:= customerNo;

                Wishlist."Product Id":= productId;
                IF Wishlist.INSERT(TRUE) THEN BEGIN
                  status:= 'success*The item was successfully added to your wishlist';
                  END ELSE BEGIN
                    status:= 'danger*The item could not be added to your wishlist';
                    END;
        END;

        END ELSE BEGIN
          status:='danger*The selected product does not exist';
          END;
    end;

    procedure requestHelp(customerNo: Code[20]; subject: Text; message: Text; customerName: Text; customerEmail: Text; customerPhone: Text) status: Text
    var
        messageToSend: Text;
    begin
        Customer.RESET;
        Customer.SETRANGE("No.", customerNo);
        IF Customer.FINDSET THEN BEGIN

          messageToSend:= Customer.Name+', Email '+Customer."E-Mail"+' has sent the following message: <br/>'+ message+'<br/>. Additional: <br/>Name: <strong>'+customerName+'</strong><br/>Email: <strong>'+customerEmail;//
          messageToSend:= messageToSend+'</strong><br/>Phone Number: <strong>'+customerPhone+'</strong><br/>';
           sendEmail('customercare@longhornpublishers.com', subject,messageToSend);
          END;
        status := 'success*Your email has been received. We shall get back to you.Thank you.';
    end;

    local procedure getCartDiscount(Cart: Record "Missing Table 56902") discount: Decimal
    var
        found: Boolean;
    begin

        found:= FALSE;

        Customer.GET(Cart.CustomerNo);
        Item.GET(Cart."Product Id");

        //check customer
        IF NOT found THEN BEGIN
        SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::Customer);
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."No.");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
          END;
          IF NOT found THEN BEGIN
            SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::Customer);
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."Item Disc. Group");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
            END;
            //check customer discount grouop
            IF NOT found THEN BEGIN
        SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::"Customer Disc. Group");
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."No.");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
          END;
          IF NOT found THEN BEGIN
            SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::"Customer Disc. Group");
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."Item Disc. Group");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
            END;
            //all customers
            IF NOT found THEN BEGIN
        SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::"All Customers");
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."No.");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
          END;
          IF NOT found THEN BEGIN
            SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::"All Customers");
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."Item Disc. Group");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
            END;
            //campaign
            IF NOT found THEN BEGIN
        SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::Campaign);
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."No.");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
          END;
          IF NOT found THEN BEGIN
            SalesLineDiscount.RESET;
        SalesLineDiscount.SETRANGE("Sales Type", SalesLineDiscount."Sales Type"::Campaign);
        SalesLineDiscount.SETRANGE("Sales Code", Customer."Customer Disc. Group");
        SalesLineDiscount.SETRANGE(Code, Item."Item Disc. Group");
        IF SalesLineDiscount.FINDSET THEN BEGIN
          IF SalesLineDiscount."Minimum Quantity"<= Cart.Quantity THEN BEGIN
            IF (SalesLineDiscount."Starting Date"<= TODAY) AND  (SalesLineDiscount."Ending Date"<= TODAY) THEN BEGIN
              discount:= SalesLineDiscount."Line Discount %";
              found:= TRUE;
              END;
            END;
          END;
            END;
    end;

    procedure removeFromWishlist(customerNumber: Code[50]; CartId: Integer)
    begin
        Wishlist.RESET;
        Wishlist.SETRANGE(id, CartId);
        Wishlist.SETRANGE(CustomerNo, customerNumber);
        IF Wishlist.FINDSET THEN
          Wishlist.DELETE;
    end;

    procedure addToCartFromWishlist(customerNumber: Code[50]; CartId: Integer) status: Text
    begin
        Wishlist.RESET;
        Wishlist.SETRANGE(id, CartId);
        Wishlist.SETRANGE(CustomerNo, customerNumber);
        IF Wishlist.FINDSET THEN BEGIN
          status:= AddToCart(customerNumber, Wishlist."Product Id", 1, '', '');
          Wishlist.DELETE;
          END;
    end;

    procedure generateInvoice(customerNo: Code[20]; invoiceNo: Code[20]) status: Text
    begin
        status:= 'danger*Your invoice could not be generated*';
        SalesInvoiceHeader.RESET;
        SalesInvoiceHeader.SETRANGE("Sell-to Customer No.", customerNo);
        SalesInvoiceHeader.SETRANGE("No.", invoiceNo);
        IF SalesInvoiceHeader.FINDSET THEN BEGIN
          REPORT.SAVEASPDF(206,'\\10.0.0.229\downloads\'+SalesInvoiceHeader."No."+'.pdf',SalesInvoiceHeader);
          IF FILE.EXISTS('\\10.0.0.229\downloads\'+SalesInvoiceHeader."No."+'.pdf') THEN
            status:='**'+SalesInvoiceHeader."No."+'';
          END ELSE BEGIN
            status:='danger*The invoice does not exists*';
            END;

        //'\\10.0.0.229\
    end;

    local procedure createSalesOrder(customerNo: Code[20]) orderNo: Text
    begin
        SalesHeader.RESET;
         SalesHeader.INIT;
         SalesHeader."No.":='';
         SalesHeader."Sell-to Customer No.":= customerNo;
         SalesHeader.VALIDATE("Sell-to Customer No.");
         SalesHeader."Bill-to Customer No.":= customerNo;
         SalesHeader.VALIDATE("Bill-to Customer No.");
         SalesHeader."Document Type":=SalesHeader."Document Type"::Order;
         SalesHeader."From Portal":= TRUE;
         SalesHeader.OrderConfirmationSent:= FALSE;
        IF  SalesHeader.INSERT( TRUE) THEN
          EXIT(SalesHeader."No.");
    end;

    procedure sendOrderNotification(orderNo: Code[50]): Boolean
    var
        fileName: Text;
        body: Text;
    begin
        SalesHeader1.RESET;
            SalesHeader1.SETRANGE("No.", orderNo);
            SalesHeader1.SETRANGE("Document Type", SalesHeader1."Document Type"::Order);
           IF  SalesHeader1.FINDSET THEN BEGIN
             IF Customer.GET(SalesHeader1."Sell-to Customer No.") THEN BEGIN
               SalesHeader1.OrderConfirmationSent:= TRUE;
        SalesHeader1.MODIFY(TRUE);
            fileName:= '\\10.0.0.229\downloads\'+orderNo+'.pdf';
           // SalesHeader.GET(SalesHeader."Document Type"::Order, SalesHeader."No.");
            REPORT.SAVEASPDF(205, fileName, SalesHeader1);
            IF FILE.EXISTS(fileName) THEN BEGIN

            body:= 'Dear '+Customer.Name+', <br/> Thank you for placing an order with Longhorn Publishers PLC. Please find attached your order for confirmation <br/>'
              +'<br/> <b>Thank you for using Longhorn Publishers e-Portal.</b>'
              +'<br/>'
              +'<b>Note: This is a system-generated e-mail. Please do NOT reply to it.</b><br/>'
              +'<br/>'
              +'<b>Regards,</b><br/>'
              +'<b>Customer Service</b><br/>'
              +'<b>Longhorn publishers</b><br/>'
              +'<b>P.O BOX 18033 - 00500, NAIROBI</b><br/>'
              +'<b>E-mail: customercare@longhornpublishers.com</b><br/>'
              +'<b>TEL: +254 20 6532579/80/81</b><br/>'
              +'<b>MOBILE: 0713 793 734 OR 0736 308 525<b><br/>'
              +'<b>WHATSAPP: 0736 308 525 <br/>';
            smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
            SMTPMail.Create(Customer."E-Mail", 'Order Confirmation', body, TRUE);
            EmailHelper.AddFileAttachment(SMTPMail, fileName, orderNo+'.pdf');
            if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
        /*SMTPMail.CreateMessage('Longhorn Publishers PLC',SMTPMailSetup."User ID",'customercare@longhornpublishers.com','Order Placed',' Customer '+Customer.Name+' has placed an order through the portal. Please find attached the details', TRUE);
        SMTPMail.AddAttachment(fileName, orderNo+'.pdf');
        SMTPMail.Send;*/

        END;
        END;
        END;
    end;

    procedure ForgotPassword(email: Text) status: Text
    var
        password: Integer;
        error: Boolean;
        emailBody: Text;
    begin
        IF Customer.GET(email) THEN BEGIN
          IF NOT ECommerceUsers.GET(email) THEN BEGIN
            status:='danger*Seems you do not have an account. Please use the register link';
            END ELSE BEGIN
          //get email
          IF Customer."E-Mail" <> '' THEN BEGIN
            error:=TRUE;

              REPEAT
            password:= RANDOM(9999);
                IF password>1000 THEN
                 error:= FALSE;
        UNTIL NOT error;
        ECommerceUsers.Password:= FORMAT(password);
        ECommerceUsers."Changed Password":=FALSE;
        ECommerceUsers.EMail:= Customer."E-Mail";
        ECommerceUsers.Name:= Customer.Name;
        IF ECommerceUsers.MODIFY(TRUE) THEN BEGIN
        //send customer email
        emailBody:= 'Dear '+Customer.Name+', <br/> Thank you for creating an account with Longhorm publishers. Your one time password is <strong>'+FORMAT(password)+'</strong>. Kindly log in and update this password.';
        sendEmail(Customer."E-Mail", 'Your one time password', emailBody);
        status:= 'success*Your account password was successfully reset. Please use the password sent via your email to log in';
        END ELSE BEGIN
          status:= 'danger*Your account could not be created';
          END;
            END ELSE BEGIN
              status:= 'danger*Your account does not have a valid email address. Please contact Longhorn Publishers PLC to update your details';
              END;
              END;
         END ELSE BEGIN
          status:= 'danger*A user account with the given customer number does not exist';
          END;
    end;

    procedure fnShowpass(custno: Text[20]) mypass: Text
    begin
        ECommerceUsers.RESET;
        ECommerceUsers.SETRANGE(customerNo, custno);
        IF ECommerceUsers.FIND('-')
          THEN BEGIN
            mypass:=ECommerceUsers.Password;
            MESSAGE(mypass);
            END
    end;

    procedure fnBLOBCustomerStatement(CustomerrNo: Code[50]; DateFrom: Date; DateTo: Date; var BigText: BigText)
    var
        Filename: Text[100];
        Convert: DotNet "System.Convert";
        Path: DotNet "System.IO.Path";
        _File: DotNet "System.IO.File";
        FileAccess: DotNet "System.IO.FileAccess";
        FileMode: DotNet "System.IO.FileMode";
        MemoryStream: DotNet "System.IO.MemoryStream";
        FileStream: DotNet "System.IO.FileStream";
        Outputstream: OutStream;
    begin
            objCustomer.RESET;
            objCustomer.SETRANGE("No.",CustomerrNo );

            Filename:= Path.GetTempPath()+Path.GetRandomFileName();

            IF objCustomer.FINDSET()
              THEN BEGIN
              objCustomer.SETFILTER("Date Filter", FORMAT(DateFrom)+'..'+FORMAT(DateTo));
              //objCustomer
              REPORT.SAVEASPDF(50053,Filename,objCustomer);

              FileMode:=4;
              FileAccess:=1;

              FileStream:=_File.Open(Filename,FileMode,FileAccess);

              MemoryStream:=MemoryStream.MemoryStream();

              MemoryStream.SetLength(FileStream.Length);
              FileStream.Read(MemoryStream.GetBuffer(),0,FileStream.Length);

              BigText.ADDTEXT((Convert.ToBase64String(MemoryStream.GetBuffer())));

              MemoryStream.Close();
              MemoryStream.Dispose();
              FileStream.Close();
              FileStream.Dispose();
              _File.Delete(Filename);

          END
        ELSE BEGIN
          ERROR('Error generating report');
        END;
    end;

    procedure getOrderShipmentStatus(OrderNumber: Code[20]; CustomerNumber: Code[20]): Text
    begin
        /*WarehouseShipmentLine.RESET;
        WarehouseShipmentLine.SETRANGE("Source No.", OrderNumber);
        WarehouseShipmentLine.SETRANGE("Destination No.", CustomerNumber);
        IF WarehouseShipmentLine.FINDSET THEN BEGIN
          //get warehouse header
          WarehouseShipmentHeader.RESET;
          WarehouseShipmentHeader.SETRANGE("No.", WarehouseShipmentLine."No.");
          IF WarehouseShipmentHeader.FINDSET THEN BEGIN

            IF WarehouseShipmentHeader.Status= WarehouseShipmentHeader.Status::Released THEN BEGIN
               EXIT('Dispatched');
              END ELSE BEGIN
                 EXIT('Processing');
                END;
            END ELSE BEGIN
              EXIT('Processing');
              END;
        END ELSE BEGIN
        EXIT('Processing');
        END;
        */
        SalesShipmentHeader.RESET;
        SalesShipmentHeader.SETRANGE("Order No.", OrderNumber);
        SalesShipmentHeader.SETRANGE("Sell-to Customer No.", CustomerNumber);
        IF SalesShipmentHeader.FINDSET THEN BEGIN
         EXIT('Dispatched');
        END ELSE BEGIN
         EXIT('Processing');
        END;
    end;

    procedure fnRunJobs() CUnitExecuted: Boolean
    begin
        CUnitExecuted:=FALSE;
        IF CODEUNIT.RUN(CODEUNIT::"Notification Entry Dispatcher") THEN
          BEGIN
            CUnitExecuted:=TRUE;
           // MESSAGE(FORMAT(CUnitExecuted));
            END
          ELSE BEGIN
            CUnitExecuted:=FALSE;
        END;
    end;

    procedure ForgotWEmailPassword(customerEmail: Text[100]) status: Text
    var
        password: Integer;
        error: Boolean;
        emailBody: Text;
    begin
        Customer.RESET;
        Customer.SETRANGE("E-Mail", customerEmail);
        IF Customer.FIND('-') THEN BEGIN
          ECommerceUsers.RESET;
          ECommerceUsers.SETRANGE(EMail, customerEmail);
          IF ECommerceUsers.FIND('-') THEN
            BEGIN
                password:=fnRandomize();
                ECommerceUsers.Password:= FORMAT(password);
                ECommerceUsers."Changed Password":=FALSE;
                ECommerceUsers.EMail:= Customer."E-Mail";
                ECommerceUsers.Name:= Customer.Name;

                IF ECommerceUsers.MODIFY(TRUE)
                THEN BEGIN
                //send customer email
                emailBody:= 'Dear '+Customer.Name+', <br/> Thank you for creating an account with Longhorm publishers. Your one time password is <strong>'+FORMAT(password)+'</strong>. Kindly log in and update this password.';
                sendEmail(Customer."E-Mail", 'Your one time password', emailBody);
                status:= 'success*You account password was successfully reset. Please use the password sent via your email to log in';
                 MESSAGE(status);
                END
                ELSE BEGIN
                  status:= 'danger*Your Password could not be changed!';
                 MESSAGE(status);
                END
                END ELSE BEGIN
                  status:= 'danger*Your account does not have a valid email address. Please contact Longhorn Publishers PLC to update your details';
                 MESSAGE(status);
                END
            END ELSE BEGIN
            status:= 'danger*A user account with the given customer number does not exist';
              MESSAGE(status);
            END;

    end;

    procedure fnRandomize() myNo: Integer
    begin
        myNo := RANDOM(1000) + 1999;
        //MESSAGE(FORMAT(myNo));
    end;

    procedure FnRegister(firstname: Text[50]; lastname: Text[50]; middlename: Text; phone: Code[20]; email: Text; password: Text) status: Text
    begin
        Customer.RESET;
        Customer.SETRANGE("E-Mail",email);
        IF Customer.FINDSET THEN BEGIN
          status:='danger*The customer details with email address '+email+' already exists';
        END ELSE BEGIN
        Customer.INIT;
        Customer.Name:=firstname+' '+middlename+' '+lastname;
        Customer."E-Mail":=email;
        Customer."Phone No.":=phone;
        Customer."Customer Type":=Customer."Customer Type"::General;
        Customer."Gen. Bus. Posting Group":='GENERAL';
        Customer."Customer Posting Group":='ACCOUNT';
        IF Customer.INSERT(TRUE) THEN BEGIN
        status:= CreateCustomerAccount(Customer."No.", email, password);
        END ELSE BEGIN
          status:='danger*Error creating Account!'
          END
        END;
    end;

    procedure FnUpdateCart(cartId: Integer; quantity: Decimal) updatestatus: Text
    var
        unitprice: Decimal;
    begin
        Cart.RESET;
        Cart.SETRANGE(id, cartId);
        IF Cart.FINDSET() THEN BEGIN
          unitprice:= Cart."Unit Price";
         // Cart.PercentageDiscount:= getCartDiscount(Cart);
          Cart.Quantity:=quantity;
          IF Cart.MODIFY(TRUE) THEN BEGIN
            updatestatus:= 'success*Your cart updated successfully!';
          END ELSE BEGIN
            updatestatus:= 'danger*Error occured updating cart!';
          END
        END
          ELSE BEGIN
            updatestatus:= 'danger*Unknown error!';
        END
    end;

    procedure FnCountCartLoggedin(customerNo: Code[30]) allitems: Integer
    begin
        Cart.RESET;
        Cart.SETRANGE(CustomerNo, customerNo);
        IF Cart.FINDSET() THEN BEGIN
          allitems:= Cart.COUNT;
          END ELSE BEGIN
            allitems:=0;
         END
    end;

    procedure FnCountCartLoggedOut(IPAddress: Text) allitems: Integer
    begin
        Cart.RESET;
        Cart.SETRANGE(CustomerNo, IPAddress);
        IF Cart.FINDSET() THEN BEGIN
          allitems:= Cart.COUNT;
          END ELSE BEGIN
            allitems:=0;
         END
    end;

    procedure FnAddToCartLoggedOut(ProductId: Code[50]; Quantity: Decimal; IPAddress: Text; CookieID: Text; minusIPAddr: Text) status: Text
    begin
        IF Item.GET(ProductId) THEN BEGIN
          Cart.RESET;
          Cart.SETRANGE("IP Address", IPAddress);
          Cart.SETRANGE("Product Id", ProductId);
          IF Cart.FINDSET THEN BEGIN
            Cart.Quantity:= Cart.Quantity+Quantity;
            Cart."Unit Price":= Item."Unit Price";
            Cart.PercentageDiscount:= 0;//getCartDiscount(Cart);
             IF Cart.MODIFY(TRUE) THEN BEGIN
                  status:= 'success*The item was successfully added to your cart';
                  END ELSE BEGIN
                    status:= 'danger*The item could not be added to your cart';
                    END;
            END ELSE BEGIN
            Cart.INIT;
            Cart.CustomerNo:= minusIPAddr;
            Cart.Quantity:= Quantity;
            Cart."Product Id":= ProductId;
            Cart."Unit Price":= Item."Unit Price";
            Cart.PercentageDiscount:= 0; //getCartDiscount(Cart);
            Cart.CookieId:= CookieID;
            Cart."IP Address":= IPAddress;
            IF Cart.INSERT(TRUE) THEN BEGIN
              status:= 'success*The item was successfully added to your cart';
            END ELSE BEGIN
              status:= 'danger*The item could not be added to your cart';
            END;
        END;
        END ELSE BEGIN
          status:='danger*The selected product does not exist';
        END;
    end;

    procedure FnUpdateCartWIP(IPAddress: Text; customerNo: Code[30]) updatestatus: Text
    var
        unitprice: Decimal;
        IPAddress0: Text;
    begin
        Cart.RESET;
         Cart.SETRANGE("IP Address", IPAddress);
         IF Cart.FINDSET THEN BEGIN
           REPEAT
           Cart.CustomerNo:=customerNo;
           Cart.MODIFY(TRUE);
           UNTIL Cart.NEXT = 0;
         updatestatus:= 'success*Your cart updated successfully!';
         END ELSE BEGIN
           updatestatus:='nocart';
        END;
    end;
}
