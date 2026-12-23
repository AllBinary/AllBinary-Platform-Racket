#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./ModifyTable.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFront.rkt" (StoreFront.jnew_1)])
(lazy-require ["../../org/allbinary/business/installer/Portion.rkt" (Portion.jnew_1)])
(lazy-require ["../../org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory.rkt" (StoreFrontsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.rkt" (UserEmailEventNameData.jstatic_STORECREATED)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons.rkt" (AdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons.rkt" (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/AdminEmailInfo.rkt" (AdminEmailInfo.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/EmailInfo.rkt" (EmailInfo.jnew_1)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/StoreEmailInfo.rkt" (StoreEmailInfo.jnew_3)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

(define StoreFrontsRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StoreFrontsRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_pageContext JR.null])
    (field [f_request JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeName JR.null])
    (field [f_modifyingStoreFrontInterface JR.null])
    (field [f_portion JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this (JR.send (JR.get-field f_weblisketSession this) jm_getStoreName_0))
        (JR.set-field! f_modifyingStoreFrontInterface this (StoreFront.jnew_1 (JR.get-field f_request this))))))
    (define/override (jm_update_0)
    (let ([_success JR.null][_hashMapData JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update storefronts table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "Updated Successfully")
            (set! _hashMapData (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_toHashMap_0))
            (JR.send (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) jm_update_1 _hashMapData)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))
    (define/public (jm_sendStoreCreatedEmails_0)
    (let ([_storeManagerEmailSubject JR.null][_adminEmailSubject JR.null][_stringBuffer JR.null][_adminEmailTextBody JR.null][_adminBasicEmailInfo JR.null][_storeAdminBasicEmailInfo JR.null][_storeAdminEmailInfo JR.null][_adminEmailInfo JR.null][_adminUserEmailEventHandler JR.null][_storeAdminUserEmailEventHandler JR.null])
      (let/ec jreturn
        (set! _storeManagerEmailSubject (JR.concat "Store Manager Nofification For Store: " (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_getName_0)))
        (set! _adminEmailSubject (JR.concat "Admin Notification For Store: " (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_getName_0)))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Store Created: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_getName_0))
        (JR.send _stringBuffer jm_append_1 "\n\n")
        (JR.send _stringBuffer jm_append_1 "Click here for the Admin Interface:\n")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_getCurrentHomeHostName_0))
        (JR.send _stringBuffer jm_append_1 "/admin/login.jsp\n\n")
        (JR.send _stringBuffer jm_append_1 "Goto Your Store:\n")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_getCurrentHomeHostName_0))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_getName_0))
        (JR.send _stringBuffer jm_append_1 "/index.jsp")
        (JR.send _stringBuffer jm_append_1 "\n\n")
        (JR.send _stringBuffer jm_append_1 "UserName: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0))
        (set! _adminEmailTextBody (JR.send _stringBuffer jm_toString_0))
        (set! _adminBasicEmailInfo (AdminEmailInfo.jnew_2 _adminEmailSubject _adminEmailTextBody))
        (set! _storeAdminBasicEmailInfo (StoreEmailInfo.jnew_3 (JR.get-field f_modifyingStoreFrontInterface this) _storeManagerEmailSubject _adminEmailTextBody))
        (set! _storeAdminEmailInfo (EmailInfo.jnew_1 _storeAdminBasicEmailInfo))
        (set! _adminEmailInfo (EmailInfo.jnew_1 _adminBasicEmailInfo))
        (set! _adminUserEmailEventHandler (JR.send (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) (UserEmailEventNameData.jstatic_STORECREATED)))
        (set! _storeAdminUserEmailEventHandler (JR.send (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_3 (UserEmailEventNameData.jstatic_STORECREATED) (JR.get-field f_abeClientInformation this) (JR.get-field f_modifyingStoreFrontInterface this)))
        (JR.send _storeAdminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_STORECREATED) _storeAdminEmailInfo)
        (JR.send _adminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_STORECREATED) _adminEmailInfo))))
    (define/public (jm_install_0)
    (let ([_stringBuffer JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to Install storefront")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "install()" _e)))
            (jreturn _error)))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Intall StoreFront Successfully: ")
            (JR.send _stringBuffer jm_appendint_1 (JR.valueCall (JR.send (JR.get-field f_portion this) jm_getCurrent_0) 'jm_intValue_0))
            (JR.send _stringBuffer jm_append_1 " of ")
            (JR.send _stringBuffer jm_appendint_1 (JR.valueCall (JR.send (JR.get-field f_portion this) jm_getTotal_0) 'jm_intValue_0))
            (set! _success (JR.send _stringBuffer jm_toString_0))
            (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_install_2 (JR.valueCall (JR.send (JR.get-field f_portion this) jm_getCurrent_0) 'jm_intValue_0) (JR.valueCall (JR.send (JR.get-field f_portion this) jm_getTotal_0) 'jm_intValue_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "install()")))
            (jreturn _success)))))
    (define/override (jm_insert_0)
    (let ([_success JR.null][_values JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add storefront")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert()" _e)))
            (jreturn _error)))])
            (set! _success "Added Successfully")
            (set! _values (JR.send (JR.get-field f_modifyingStoreFrontInterface this) jm_toVector_0))
            (JR.send (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) jm_insert_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to delete storefronts table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
            (jreturn _error)))])
            (set! _success "Delete Successfully")
            (JR.send (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) jm_delete_1 (JR.get-field f_storeName this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn _success)))))))
(define (StoreFrontsRequestHelper.jclassValue) StoreFrontsRequestHelper%)
(JR.registerType "StoreFrontsRequestHelper" StoreFrontsRequestHelper%)

(JR.registerClass! StoreFrontsRequestHelper% ModifyTable% #f)

(define (StoreFrontsRequestHelper.jinit_2 this _hashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.set-field! f_portion this (Portion.jnew_1 _hashMap))
        (JR.send this jm_getFormData_0))))
(define (StoreFrontsRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new StoreFrontsRequestHelper% [jclass "StoreFrontsRequestHelper"]))
  (StoreFrontsRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



