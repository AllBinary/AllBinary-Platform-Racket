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
;; package org.allbinary.data.tables.user.commerce.money.payment.gateway

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/Calendar.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "../../../../../../../../../java/lang/Long.rkt"
  "./PaymentGatewayEntityInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME UserData.jstatic_PASSWORD)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/PaymentData.rkt" (PaymentData.jstatic_METHOD)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_CRYPTNUM PaymentGatewayData.jstatic_NAME PaymentGatewayData.jstatic_MODE PaymentGatewayData.jstatic_TESTPROTOCOL PaymentGatewayData.jstatic_TESTSERVER PaymentGatewayData.jstatic_TESTPORT PaymentGatewayData.jstatic_TESTPATH PaymentGatewayData.jstatic_SERVERPROTOCOL PaymentGatewayData.jstatic_SERVER PaymentGatewayData.jstatic_SERVERPORT PaymentGatewayData.jstatic_SERVERPATH PaymentGatewayData.jstatic_TIMEOUT PaymentGatewayData.jstatic_PROXYPROTOCOL PaymentGatewayData.jstatic_PROXYSERVER PaymentGatewayData.jstatic_PROXYPORT PaymentGatewayData.jstatic_PROXYPATH PaymentGatewayData.jstatic_PROXYUSERNAME PaymentGatewayData.jstatic_PROXYPASSWORD PaymentGatewayData.jstatic_PROXYTIMEOUT PaymentGatewayData.jstatic_SPECIAL1 PaymentGatewayData.jstatic_SPECIAL2 PaymentGatewayData.jstatic_SPECIAL3 PaymentGatewayData.jstatic_SPECIAL4 PaymentGatewayData.jstatic_SPECIAL5 PaymentGatewayData.jstatic_SPECIAL6 PaymentGatewayData.jstatic_SPECIAL7 PaymentGatewayData.jstatic_SPECIAL8 PaymentGatewayData.jstatic_SPECIAL9 PaymentGatewayData.jstatic_ID)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayEncryptedMapping.rkt" (PaymentGatewayEncryptedMapping.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterfaceFactory.rkt" (PaymentGatewayInterfaceFactory.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil.rkt" (BasicPaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/generator/PaymentGatewayIdGenerator.rkt" (PaymentGatewayIdGenerator.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/control/crypt/SuperCrypt.rkt" (SuperCrypt.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./PaymentGatewayEntityInterface.rkt"))

(define PaymentGatewayEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity")
    (inherit/super jm_insert_1 jm_updateWhere_2 jm_getRow_1 jm_getColumnWhere_3 jm_deleteWhere_1 jm_createTable_1)
    (define/public (jm_add_1 _paymentGatewayInterface)
    (let ([_vector JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "add" _e)))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "add")))
            (set! _vector (BasicArrayListD.jnew_0))
            (JR.send _vector jm_add_1 (JR.send (PaymentGatewayIdGenerator.jnew_0) jm_getNext_0))
            (JR.send _vector jm_addAllList_1 (JR.send (PaymentGatewayEncryptedMapping.jnew_1 _paymentGatewayInterface) jm_toVector_0))
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
            (JR.send _vector jm_add_1 _time)
            (JR.send _vector jm_add_1 _time)
            (super jm_insert_1 _vector)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this "add")))))))
    (define/public (jm_update_1 _paymentGatewayInterface)
    (let ([_calendar JR.null][_time JR.null][_whereKeyValuePairs JR.null][_updateHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "update" _e)))))])
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
            (JR.send _paymentGatewayInterface jm_setLastModified_1 _time)
            (set! _whereKeyValuePairs (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereKeyValuePairs jm_put_2 (JR.toString (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) (JR.send _paymentGatewayInterface jm_getStoreName_0))
            (JR.send _whereKeyValuePairs jm_put_2 (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.send _paymentGatewayInterface jm_getName_0))
            (when (not (JR.null? (JR.send _whereKeyValuePairs jm_get_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)))))
                (begin
                (raise (JR.newException "Exception" "Don't update TimeCreated for update"))))
            (set! _updateHashMap (JR.send (PaymentGatewayEncryptedMapping.jnew_1 _paymentGatewayInterface) jm_toHashMap_0))
            (super jm_updateWhere_2 _whereKeyValuePairs _updateHashMap)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "update")))))))
    (define/public (jm_getPaymentGatewayInterface_2 _storeName _paymentType)
    (let ([_paymentGatewayHashMap JR.null][_whereKeyAndValue JR.null][_userName JR.null][_password JR.null][_special1 JR.null][_special2 JR.null][_special3 JR.null][_special4 JR.null][_special5 JR.null][_special6 JR.null][_special7 JR.null][_special8 JR.null][_special9 JR.null][_superCrypt JR.null][_paymentGatewayInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Command Failed for paymentType: " (JR.send _paymentType jm_getName_0)) this "getPaymentGatewayInterface" _e)))
            (jreturn JR.null)))])
            (set! _paymentGatewayHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _whereKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereKeyAndValue jm_put_2 (JR.toString (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) _storeName)
            (JR.send _whereKeyAndValue jm_put_2 (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.send _paymentType jm_getName_0))
            (set! _paymentGatewayHashMap (super jm_getRow_1 _whereKeyAndValue))
            (if (not (JR.null? _paymentGatewayHashMap))
                (begin
                (set! _userName (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (UserData.jstatic_USERNAME))))
                (set! _password (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (UserData.jstatic_PASSWORD))))
                (set! _special1 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL1))))
                (set! _special2 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL2))))
                (set! _special3 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL3))))
                (set! _special4 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL4))))
                (set! _special5 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL5))))
                (set! _special6 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL6))))
                (set! _special7 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL7))))
                (set! _special8 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL8))))
                (set! _special9 (JR.send _paymentGatewayHashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL9))))
                (set! _superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (UserData.jstatic_USERNAME)) (JR.send _superCrypt jm_decrypt_1 _userName))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (UserData.jstatic_PASSWORD)) (JR.send _superCrypt jm_decrypt_1 _password))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)) (JR.send _superCrypt jm_decrypt_1 _special1))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)) (JR.send _superCrypt jm_decrypt_1 _special2))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)) (JR.send _superCrypt jm_decrypt_1 _special3))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)) (JR.send _superCrypt jm_decrypt_1 _special4))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)) (JR.send _superCrypt jm_decrypt_1 _special5))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)) (JR.send _superCrypt jm_decrypt_1 _special6))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)) (JR.send _superCrypt jm_decrypt_1 _special7))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)) (JR.send _superCrypt jm_decrypt_1 _special8))
                (JR.send _paymentGatewayHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_SPECIAL9)) (JR.send _superCrypt jm_decrypt_1 _special9))
                (set! _paymentGatewayInterface (JR.send (PaymentGatewayInterfaceFactory.jnew_0) jm_getInstance_1 _paymentGatewayHashMap))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "getPaymentGatewayInterface()")))
                (jreturn _paymentGatewayInterface))
                (begin
                (jreturn (JR.send (PaymentGatewayInterfaceFactory.jnew_0) jm_getInstance_1 _paymentType))))))))
    (define/public (jm_findPaymentTypeVectorByStore_1 _storeName)
    (let ([_paymentGatewayNameVector JR.null][_paymentGatewayVector JR.null][_size JR.null][_paymentTypeString JR.null][_paymentType JR.null][_i JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "findPaymentTypeVectorByStore" _e)))
            (jreturn JR.null)))])
            (set! _paymentGatewayNameVector (BasicArrayListD.jnew_0))
            (set! _paymentGatewayNameVector (super jm_getColumnWhere_3 (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.toString (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) _storeName))
            (if (not (JR.null? _paymentGatewayNameVector))
                (begin
                (set! _paymentGatewayVector (BasicArrayListD.jnew_0))
                (set! _size (JR.send _paymentGatewayNameVector jm_size_0))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i _size)
                        (let/ec jcontinue
                    (set! _paymentTypeString (JR.send _paymentGatewayNameVector jm_get_1 _i))
                    (set! _paymentType (JR.send (BasicPaymentTypeUtil.jm_getInstance_0) jm_get_1 _paymentTypeString))
                    (JR.send _paymentGatewayVector jm_add_1 _paymentType))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "findPaymentTypeVectorByStore()")))
                (jreturn _paymentGatewayVector))
                (begin
                (jreturn (BasicArrayListD.jnew_0))))))))
    (define/public (jm_remove_2 _storeName _paymentType)
    (let ([_whereHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "remove" _e)))))])
            (set! _whereHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereHashMap jm_put_2 (JR.toString (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) _storeName)
            (JR.send _whereHashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.send _paymentType jm_getName_0))
            (super jm_deleteWhere_1 _whereHashMap)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "remove")))))))
    (define/public (jm_createTableStatement_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_ID)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_NAME)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (PaymentData.jstatic_METHOD))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_MODE)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_TESTPROTOCOL)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_TESTSERVER)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_TESTPORT)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_TESTPATH)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SERVERPROTOCOL)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SERVER)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SERVERPORT)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SERVERPATH)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (UserData.jstatic_USERNAME))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (UserData.jstatic_PASSWORD))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_TIMEOUT)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPROTOCOL)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_PROXYSERVER)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPORT)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPATH)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_PROXYUSERNAME)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_PROXYPASSWORD)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_PROXYTIMEOUT)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_SPECIAL9)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.toString (PaymentGatewayData.jstatic_ID)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (PaymentGatewayEntity.jclassValue) PaymentGatewayEntity%)
(JR.registerType "PaymentGatewayEntity" PaymentGatewayEntity%)

(JR.registerClass! PaymentGatewayEntity% AbSqlBean% #f)

(define (PaymentGatewayEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "paymentgateways")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (PaymentGatewayEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new PaymentGatewayEntity% [jclass "PaymentGatewayEntity"]))
  (PaymentGatewayEntity.jinit_0 this)
  this)



