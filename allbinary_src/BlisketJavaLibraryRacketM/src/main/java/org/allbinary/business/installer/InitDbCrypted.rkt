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
;; package org.allbinary.business.installer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/communication/sql/AbDatabaseManagement.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../org/allbinary/business/init/InitInfoEntity.rkt" (InitInfoEntity.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/init/db/HistoryDbInitInfo.rkt" (HistoryDbInitInfo.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/init/db/InventoryDbInitInfo.rkt" (InventoryDbInitInfo.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/init/db/LogDbInitInfo.rkt" (LogDbInitInfo.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/init/db/StaticPagesDbInitInfo.rkt" (StaticPagesDbInitInfo.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory.rkt" (StoreFrontsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/log/LogTableEntityFactory.rkt" (LogTableEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/staticpages/StaticPagesEntityFactory.rkt" (StaticPagesEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/address/billing/BillingAddressesEntityFactory.rkt" (BillingAddressesEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntityFactory.rkt" (ShippingAddressesEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.rkt" (OrderHistoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityFactory.rkt" (OrderItemsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/money/payment/PaymentEntityFactory.rkt" (PaymentEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory.rkt" (PaymentGatewayEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionEntityFactory.rkt" (TransactionEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionResultEntityFactory.rkt" (TransactionResultEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/quoterequest/QuoteRequestEntityFactory.rkt" (QuoteRequestEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/DataOutputStreamFactory.rkt" (DataOutputStreamFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileFactory.rkt" (FileFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/communication/sql/AbDatabaseManagement.rkt"))

;Warning you must have sql root access
(define InitDbCrypted%
  (class AbDatabaseManagement%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.InitDbCrypted")
    (field [f_userDbInitInfo JR.null])
    (field [f_inventoryDbInitInfo JR.null])
    (field [f_historyDbInitInfo JR.null])
    (field [f_staticpagesDbInitInfo JR.null])
    (field [f_logDbInitInfo JR.null])
    (field [f_SQL_FILE JR.null])
    (define/public (jm_addUsers_0)
    (let ([_CUSTOMERDB JR.null][_CUSTOMERDBUSER JR.null][_CUSTOMERDBPASSWORD JR.null][_INVENTORYDB JR.null][_INVENTORYDBUSER JR.null][_INVENTORYDBPASSWORD JR.null][_HISTORYDB JR.null][_HISTORYDBUSER JR.null][_HISTORYDBPASSWORD JR.null][_STATICPAGESDB JR.null][_STATICPAGESDBUSER JR.null][_STATICPAGESDBPASSWORD JR.null][_LOGDB JR.null][_LOGDBUSER JR.null][_LOGDBPASSWORD JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_ADD_USERS this) _e)
            (jreturn #t)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_ADD_USERS this))
            (JR.set-field! f_userDbInitInfo this (UserDbInitInfo.jnew_0))
            (JR.set-field! f_inventoryDbInitInfo this (InventoryDbInitInfo.jnew_0))
            (JR.set-field! f_historyDbInitInfo this (HistoryDbInitInfo.jnew_0))
            (JR.set-field! f_staticpagesDbInitInfo this (StaticPagesDbInitInfo.jnew_0))
            (JR.set-field! f_logDbInitInfo this (LogDbInitInfo.jnew_0))
            (set! _CUSTOMERDB (JR.send (JR.get-field f_userDbInitInfo this) jm_getName_0))
            (set! _CUSTOMERDBUSER (JR.send (JR.get-field f_userDbInitInfo this) jm_getUserName_0))
            (set! _CUSTOMERDBPASSWORD (JR.send (JR.get-field f_userDbInitInfo this) jm_getPassword_0))
            (when (not (JR.send this jm_addDbUser_3 _CUSTOMERDB _CUSTOMERDBUSER _CUSTOMERDBPASSWORD))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_USER this)) _CUSTOMERDBUSER) this (JR.get-field f_METHOD_ADD_USERS this))
                (jreturn #f)))
            (set! _INVENTORYDB (JR.send (JR.get-field f_inventoryDbInitInfo this) jm_getName_0))
            (set! _INVENTORYDBUSER (JR.send (JR.get-field f_inventoryDbInitInfo this) jm_getUserName_0))
            (set! _INVENTORYDBPASSWORD (JR.send (JR.get-field f_inventoryDbInitInfo this) jm_getPassword_0))
            (when (not (JR.send this jm_addDbUser_3 _INVENTORYDB _INVENTORYDBUSER _INVENTORYDBPASSWORD))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_USER this)) _INVENTORYDBUSER) this (JR.get-field f_METHOD_ADD_USERS this))
                (jreturn #f)))
            (set! _HISTORYDB (JR.send (JR.get-field f_historyDbInitInfo this) jm_getName_0))
            (set! _HISTORYDBUSER (JR.send (JR.get-field f_historyDbInitInfo this) jm_getUserName_0))
            (set! _HISTORYDBPASSWORD (JR.send (JR.get-field f_historyDbInitInfo this) jm_getPassword_0))
            (when (not (JR.send this jm_addDbUser_3 _HISTORYDB _HISTORYDBUSER _HISTORYDBPASSWORD))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_USER this)) _HISTORYDBUSER) this (JR.get-field f_METHOD_ADD_USERS this))
                (jreturn #f)))
            (set! _STATICPAGESDB (JR.send (JR.get-field f_staticpagesDbInitInfo this) jm_getName_0))
            (set! _STATICPAGESDBUSER (JR.send (JR.get-field f_staticpagesDbInitInfo this) jm_getUserName_0))
            (set! _STATICPAGESDBPASSWORD (JR.send (JR.get-field f_staticpagesDbInitInfo this) jm_getPassword_0))
            (when (not (JR.send this jm_addDbUser_3 _STATICPAGESDB _STATICPAGESDBUSER _STATICPAGESDBPASSWORD))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_USER this)) _STATICPAGESDBUSER) this (JR.get-field f_METHOD_ADD_USERS this))
                (jreturn #f)))
            (set! _LOGDB (JR.send (JR.get-field f_logDbInitInfo this) jm_getName_0))
            (set! _LOGDBUSER (JR.send (JR.get-field f_logDbInitInfo this) jm_getUserName_0))
            (set! _LOGDBPASSWORD (JR.send (JR.get-field f_logDbInitInfo this) jm_getPassword_0))
            (when (not (JR.send this jm_addDbUser_3 _LOGDB _LOGDBUSER _LOGDBPASSWORD))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_USER this)) _LOGDBUSER) this (JR.get-field f_METHOD_ADD_USERS this))
                (jreturn #f)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_ADD_USERS this))
            (jreturn #t)))))
    (define/public (jm_addDatabases_0)
    (let ([_CUSTOMERDB JR.null][_INVENTORYDB JR.null][_HISTORYDB JR.null][_STATICPAGESDB JR.null][_LOGDB JR.null][_file JR.null][_idOutData JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_ADD_DATABASES this) _e)
            (jreturn #t)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_ADD_DATABASES this))
            (JR.set-field! f_userDbInitInfo this (UserDbInitInfo.jnew_0))
            (JR.set-field! f_inventoryDbInitInfo this (InventoryDbInitInfo.jnew_0))
            (JR.set-field! f_historyDbInitInfo this (HistoryDbInitInfo.jnew_0))
            (JR.set-field! f_staticpagesDbInitInfo this (StaticPagesDbInitInfo.jnew_0))
            (JR.set-field! f_logDbInitInfo this (LogDbInitInfo.jnew_0))
            (set! _CUSTOMERDB (JR.send (JR.get-field f_userDbInitInfo this) jm_getName_0))
            (when (not (JR.send this jm_addDb_1 _CUSTOMERDB))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_DATABASE this)) _CUSTOMERDB) this (JR.get-field f_METHOD_ADD_DATABASES this))
                (jreturn #f)))
            (set! _INVENTORYDB (JR.send (JR.get-field f_inventoryDbInitInfo this) jm_getName_0))
            (when (not (JR.send this jm_addDb_1 _INVENTORYDB))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_DATABASE this)) _INVENTORYDB) this (JR.get-field f_METHOD_ADD_DATABASES this))
                (jreturn #f)))
            (set! _HISTORYDB (JR.send (JR.get-field f_historyDbInitInfo this) jm_getName_0))
            (when (not (JR.send this jm_addDb_1 _HISTORYDB))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_DATABASE this)) _HISTORYDB) this (JR.get-field f_METHOD_ADD_DATABASES this))
                (jreturn #f)))
            (set! _STATICPAGESDB (JR.send (JR.get-field f_staticpagesDbInitInfo this) jm_getName_0))
            (when (not (JR.send this jm_addDb_1 _STATICPAGESDB))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_DATABASE this)) _STATICPAGESDB) this (JR.get-field f_METHOD_ADD_DATABASES this))
                (jreturn #f)))
            (set! _LOGDB (JR.send (JR.get-field f_logDbInitInfo this) jm_getName_0))
            (when (not (JR.send this jm_addDb_1 _LOGDB))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_UNABLE_TO_CREATE_DATABASE this)) _LOGDB) this (JR.get-field f_METHOD_ADD_DATABASES this))
                (jreturn #f)))
            (set! _file (JR.send (FileFactory.jm_getInstance_0) jm_getInstance_1 (JR.get-field f_SQL_FILE this)))
            (JR.send _file jm_createNewFile_0)
            (set! _idOutData (JR.send (DataOutputStreamFactory.jm_getInstance_0) jm_getInstanceForAbFile_1 _file))
            (JR.send _idOutData jm_writeBytes_1 (JR.toString (JR.get-field f_sqlCommandLog this)))
            (jreturn #t)))))
    (define/public (jm_addTables_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_ADD_TABLES this) _e)
            (jreturn #f)))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_ADD_TABLES this))
            (JR.send _stringBuffer jm_append_1 (JR.send (UserEntityFactory.jm_getInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (BillingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (ShippingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (OrderItemsEntityFactory.jm_getInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (TransactionEntityFactory.jm_getInstance_0) jm_getTransactionEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (TransactionResultEntityFactory.jm_getInstance_0) jm_getTransactionResultEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (PaymentGatewayEntityFactory.jm_getInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (InitInfoEntity.jnew_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (LogTableEntityFactory.jm_getInstance_0) jm_getLogTableEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (StaticPagesEntityFactory.jm_getInstance_0) jm_getStaticPagesEntityInstance_0) jm_createTable_0))
            (JR.send _stringBuffer jm_append_1 (JR.send (TransformInfoEntityBuilder.jm_getInstance_0) jm_createTable_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_ADD_TABLES_RESULTS_LABEL this)) (JR.send _stringBuffer jm_toString_0)) this (JR.get-field f_METHOD_ADD_TABLES this))
            (jreturn #t)))))))
(define (InitDbCrypted.jclassValue) InitDbCrypted%)
(JR.registerType "InitDbCrypted" InitDbCrypted%)

(JR.registerClass! InitDbCrypted% AbDatabaseManagement% #f)

(define (InitDbCrypted.jinit_1 this _databaseConnectionInfoInterface)
  (AbDatabaseManagement.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    (set-field! f_SQL_FILE this "initWeblisket.sql")
    (let ()
      (let/ec jreturn
        (void))))
(define (InitDbCrypted.jnew_1 _databaseConnectionInfoInterface)
  (JR.clinitChain AbDatabaseManagement%)
  (define this (new InitDbCrypted% [jclass "InitDbCrypted"]))
  (InitDbCrypted.jinit_1 this _databaseConnectionInfoInterface)
  this)



