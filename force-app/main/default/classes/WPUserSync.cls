public class WPUserSync {
    @future (callout=true)
    public static void UsrSync(Id ids){
        system.debug('Insert');
        Contact ConData=[Select Id,Name,Firstname,MailingStreet,Lastname,MailingPostalCode,MobilePhone,AccountId,
                         Account.Name,Email,MailingCity,MailingAddress,OtherAddress,OtherStreet,OtherPhone,
                         MailingState,MailingCountry,OtherCity,OtherCountry,OtherState,OtherPostalCode,webkul_wws__Woo_Customer_Email__c,Api_Record__c
                         from contact Where Id=:ids]; 
        
        if(ConData.Api_Record__c==false&&ConData.Email!=null){
            JSONGenerator gen = JSON.createGenerator(true);
            gen.writeStartObject();
            gen.writeFieldName('meta_data');
            gen.writeStartArray();
            gen.writeStartObject();
           // gen.writeStringField('key', 'SFflag');
           // gen.writeStringField('value', '1');
             if(ConData.AccountId!=null){
            gen.writeStringField('key', 'AccountId');
            gen.writeStringField('value', ConData.AccountId);
             }
            gen.writeEndObject();
            gen.writeStartObject();
           
            gen.writeStringField('key', 'ContactId');
            gen.writeStringField('value', ConData.Id);
            
         
            gen.writeEndObject();
            gen.writeEndArray();
            if(ConData.Firstname!=null&&ConData.Lastname!=null){
                gen.writeStringField('username', ConData.Firstname+'.'+ConData.Lastname);
            }
            if(ConData.FirstName!=null){
                gen.writeStringField('first_name', ConData.Firstname);
            }
            if(ConData.LastName!=null){
                gen.writeStringField('last_name', ConData.Lastname);
            }
            if(ConData.Email!=null){
                gen.writeStringField('email', ConData.Email);
            }
            
            gen.writeFieldName('billing');
            gen.writeStartObject();
            if(ConData.Firstname!=null){
                gen.writeStringField('first_name',  ConData.Firstname);
            }
            if(ConData.Lastname!=null){
                gen.writeStringField('last_name',ConData.Lastname); 
            }
            
            if(ConData.Account.Name!=null){
                gen.writeStringField('company',ConData.Account.Name);
            }
            if(ConData.MailingAddress!=null){
                gen.writeStringField('address_1',ConData.MailingStreet);
            }
            if(ConData.MailingCity!=null){
                gen.writeStringField('city', ConData.MailingCity);
            }
            if(ConData.MailingState!=null){
                gen.writeStringField('state', ConData.MailingState);
            }
            if(ConData.MailingPostalCode!=null){
                gen.writeStringField('postcode', ConData.MailingPostalCode); 
            }
            if(ConData.MailingCountry!=null){
                gen.writeStringField('country', ConData.MailingCountry);
            }
            if(ConData.MobilePhone!=null){
                gen.writeStringField('phone', ConData.MobilePhone);
            }
            gen.writeEndObject();
            
            gen.writeFieldName('shipping');
            gen.writeStartObject();
            if(ConData.Firstname!=null){
                gen.writeStringField('first_name',  ConData.Firstname);
                
            }
            if(ConData.Lastname!=null){
                gen.writeStringField('last_name', ConData.Lastname); 
            }
            if(ConData.Account.Name!=null){
                gen.writeStringField('company',ConData.Account.Name);
                
            }
            if(ConData.OtherStreet!=null){
                gen.writeStringField('address_1',ConData.OtherStreet);
            }
            if(ConData.OtherCity!=null){
                gen.writeStringField('city', ConData.OtherCity);
            }
            if(ConData.OtherState!=null){
                gen.writeStringField('state', ConData.OtherState);
            }
            if(ConData.OtherPostalCode!=null){
                gen.writeStringField('postcode', ConData.OtherPostalCode); 
            }
            if(ConData.OtherCountry!=null){
                gen.writeStringField('country', ConData.OtherCountry);
            }
            if(ConData.OtherPhone!=null){
                gen.writeStringField('phone', ConData.OtherPhone);
            }
            gen.writeEndObject();
            gen.writeEndObject();
            String pretty = gen.getAsString();
            system.debug(pretty);
            Http http = new Http();
            HttpRequest request = new HttpRequest();
            request.setEndpoint('https://9cee-2402-8100-2583-7472-b445-4e76-6e94-9d2d.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/customers');
            request.setMethod('POST');
            request.setHeader('Content-Type', 'application/json;charset=UTF-8');
            request.setBody(pretty);
            request.setTimeout(120000);
            HttpResponse response = http.send(request);
            String result=response.getBody();
            system.debug(result);
            system.debug(response.getStatusCode());
            system.debug(response.getStatus());
            Object fieldList = JSON.deserializeUntyped(result);   
            Map<String,Object> data = (Map<String,Object>)fieldList;
            system.debug(data.get('id'));
            
            List<contact> conlist=[select Name,Accountid from Contact where id=:ids];
            Set<Id> accid=new Set<Id>();
            for(contact c:conlist){
                accid.add(c.accountid);
            }
            
            if(accid.size()>0){
                List<account> acclist=[select webkul_wws__Woo_Customer_Id__c from Account where Id=:accid];
                for(Account ac:acclist){
                    ac.webkul_wws__Woo_Customer_Id__c=String.ValueOf(data.get('id'));
                    utility.isFutureUpdate = true;
                }
                update acclist;
            }
        }
        else {
            system.debug('Please Insert Email Id');
        }
    }
    
    @future (callout=true)
    public static void UpdateUsrSync(Id ids){
        system.debug('update');        
        contact Condata=[Select Name,Firstname,MailingStreet,Lastname,MailingPostalCode,MobilePhone,
                         Account.Name,Email,MailingCity,MailingAddress,OtherAddress,OtherStreet,OtherPhone,Api_Record__c,
                         MailingState,MailingCountry,OtherCity,OtherCountry,OtherState,OtherPostalCode,Account.webkul_wws__Woo_Customer_Id__c,webkul_wws__Woo_Customer_Email__c
                         from contact Where Id=:ids];
       
        if(ConData.Api_Record__c==false){
            system.debug('entry');
            String CustomerId=Condata.Account.webkul_wws__Woo_Customer_Id__c;
            JSONGenerator gen = JSON.createGenerator(true);
            gen.writeStartObject();
            
            if(ConData.FirstName!=null){
                gen.writeStringField('first_name', ConData.Firstname);
            }
            if(ConData.LastName!=null){
                gen.writeStringField('last_name', ConData.Lastname);
            }
            if(ConData.Email!=null){
                gen.writeStringField('email', ConData.Email);
            }
            gen.writeFieldName('billing');
            gen.writeStartObject();
            if(ConData.Firstname!=null){
                gen.writeStringField('first_name',  ConData.Firstname);
            }
            if(ConData.Lastname!=null){
                gen.writeStringField('last_name', ConData.Lastname); 
            }
            if(ConData.Account.Name!=null){
                gen.writeStringField('company',ConData.Account.Name);
            }
            if(ConData.MailingAddress!=null){
                gen.writeStringField('address_1',ConData.MailingStreet);
            }
            if(ConData.MailingCity!=null){
                gen.writeStringField('city', ConData.MailingCity);
            }
            if(ConData.MailingState!=null){
                gen.writeStringField('state', ConData.MailingState);
            }
            if(ConData.MailingPostalCode!=null){
                gen.writeStringField('postcode', ConData.MailingPostalCode); 
            }
            if(ConData.MailingCountry!=null){
                gen.writeStringField('country', ConData.MailingCountry);
            }
            if(ConData.MobilePhone!=null){
                gen.writeStringField('phone', ConData.MobilePhone);
            }
            gen.writeEndObject();
            gen.writeEndObject();
            String pretty = gen.getAsString();
            Http http = new Http();
            HttpRequest request = new HttpRequest();
            request.setEndpoint('https://9cee-2402-8100-2583-7472-b445-4e76-6e94-9d2d.ngrok.io/wpsfnew/wordpress/wp-json/wc/v3/customers/'+CustomerId);
            request.setMethod('PUT');
            request.setHeader('Content-Type', 'application/json;charset=UTF-8');
            request.setBody(pretty);
            request.setTimeout(120000);
            HttpResponse response = http.send(request);
            String result=response.getBody();
            system.debug(result);
        }
      /*  else{
  List<contact> conlist=[select Api_Record__c from contact where id=:ids];
            for(contact con:conlist){
                con.Api_Record__c=false;
                
                utility.isFutureUpdate = true;
            }
            system.debug('conlist:::'+conlist);
            update conlist;        
        }*/
    }
    
   // @future(callout=true)
    public static void uncheck(Id ids){
         List<contact> conlist=[select Api_Record__c from contact where id=:ids];
            for(contact con:conlist){
                con.Api_Record__c=false;
                utility.isFutureUpdate = true;
            }
            system.debug('conlist:::'+conlist);
            update conlist;   
    }
}