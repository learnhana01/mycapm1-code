using { india.db as my, india.db.master, india.db.transaction} from '../db/datamodel';

service CatalogService {
  entity Employees as projection on my.Employees;
}

service CatalogService1 {

    entity businesspartner as projection on master.businesspartner;
    annotate CatalogService1.businesspartner with @(
    Capabilities:{
      InsertRestrictions : { Insertable:false},
      UpdateRestrictions : { Updatable: false },
      DeleteRestrictions : { Deletable:false },
    }
    );
    entity product as projection on master.product;
    annotate CatalogService1.product with @(
    Capabilities:{
      InsertRestrictions : { Insertable:false},
      UpdateRestrictions : { Updatable: false },
      DeleteRestrictions : { Deletable:false },
    }
    );
    entity address as projection on master.address;
     annotate CatalogService1.address with @(
    Capabilities:{
      InsertRestrictions : { Insertable:false},
      UpdateRestrictions : { Updatable: false },
      DeleteRestrictions : { Deletable:false },
    }
    );
    entity purchaseorder as projection on transaction.purchaseorder;
     annotate CatalogService1.purchaseorder with @(
    Capabilities:{
      InsertRestrictions : { Insertable:true},
      UpdateRestrictions : { Updatable: true },
      DeleteRestrictions : { Deletable:true },
    }
    );
    entity poitems as projection on transaction.poitems;
    annotate CatalogService1.poitems with @(
    Capabilities:{
      InsertRestrictions : { Insertable:true},
      UpdateRestrictions : { Updatable: true },
      DeleteRestrictions : { Deletable:true },
    }
    );
    };


//Function highSal

@impl: './highSal.js'
service highSal {

function getHighestSalary(Department: String) returns Decimal(15,2);

}
