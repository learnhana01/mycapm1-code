namespace india.db;
using { cuid, managed} from '@sap/cds/common';
using {india.customAspect} from './customAspect';

entity Employees : cuid, managed {
    
        FirstName  : String(100);
        LastName   : String(100);
        Department : String(50);
        Salary     : Integer;
        HireDate   : Date
}

context master {
    entity businesspartner {
        key NODE_KEY      : String(50) @title : '{i18n>businesspartner.NODE_KEY}';
            BP_ROLE       : Integer @title : '{i18n>businesspartner.BP_ROLE}';
            EMAIL_ADDRESS : customAspect.Email @title : '{i18n>businesspartner.EMAIL_ADDRESS}';
            PHONE_NUMBER  : customAspect.phoneNumber @title : '{i18n>businesspartner.PHONE_NUMBER}';
            FAX_NUMBER    : Integer @title : '{i18n>businesspartner.FAX_NUMBER}';
            WEB_ADDRESS   : String(44) @title : '{i18n>businesspartner.WEB_ADDRESS}';
            ADDRESS_GUID  : Association to one address  @title : '{i18n>businesspartner.ADDRESS_GUID}'; //NEW CHANGE
            BP_ID         : Integer @title : '{i18n>businesspartner.BP_ID}';
            COMPANY_NAME  : String(250) @title : '{i18n>businesspartner.COMPANY_NAME}';

    }

    entity product {
        key NODE_KEY       : String(50);
            PRODUCT_ID     : String(28);
            TYPE_CODE      : String(2);
            CATEGORY       : String(32);
            DESCRIPTION    : localized String(255);
            SUPPLIER_GUID  : Association to one businesspartner;
            TAX_TARIF_CODE : Integer;
            MEASURE_UNIT   : String(2);
            WEIGHT_MEASURE : customAspect.AmountType;
            WEIGHT_UNIT    : String(2);
            CURRENCY_CODE  : String(4);
            PRICE          : customAspect.AmountType;
            WIDTH          : customAspect.AmountType;
            DEPTH          : customAspect.AmountType;
            HEIGHT         : customAspect.AmountType;
            DIM_UNIT       : String(2);
    }

    entity address {
        key NODE_KEY       : String(50);
            CITY           : String(44);
            POSTAL_CODE    : String(8);
            STREET         : String(44);
            BUILDING       : String(128);
            COUNTRY        : String(44);
            ADDRESS_TYPE   : String(44);
            VAL_START_DATE : Date;
            VAL_END_DATE   : Date;
            LATITUDE       : customAspect.AmountType;
            LONGITUDE      : customAspect.AmountType;
            businesspartner : Association to one businesspartner on businesspartner.ADDRESS_GUID = $self; //NEW CHANGE


    }
}

context transaction {

    entity purchaseorder : customAspect.Amount {
        key NODE_KEY         : String(50);
            PO_ID            : String(50);
            PARTNER_GUID     : Association to one master.businesspartner;
            LIFECYCLE_STATUS : String(5);
            OVERALL_STATUS   : String(5);

            Items : Composition of many poitems
                    on Items.PARENT_KEY = $self;
    }

    entity poitems : customAspect.Amount {
        key NODE_KEY     : String(50);
            PARENT_KEY   : Association to one purchaseorder;
            PO_ITEM_POS  : Integer;
            PRODUCT_GUID : Association to one master.product;
    }
}

