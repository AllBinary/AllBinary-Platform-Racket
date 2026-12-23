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
;; package org.allbinary.data.tables.user.commerce.money.payment.transaction

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/Calendar.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "../../../../../../../../../java/lang/Long.rkt"
  "./TransactionResultEntityInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/inventory/order/OrderData.rkt" (OrderData.jstatic_ID)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionKeysFactory.rkt" (PaymentTransactionKeysFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/transaction/TransactionResult.rkt" (TransactionResult.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./TransactionResultEntityInterface.rkt"))

(define TransactionResultEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntity")
    (inherit/super jm_deleteWhere_1 jm_insert_1 jm_getRow_1 jm_createTable_1)
    (define/public (jm_remove_2 _userName _orderNumber)
    (let ([_whereHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "remove" _e)))))])
            (set! _whereHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereHashMap jm_put_2 (OrderData.jstatic_ID) _orderNumber)
            (JR.send _whereHashMap jm_put_2 (UserData.jstatic_USERNAME) _userName)
            (super jm_deleteWhere_1 _whereHashMap)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "remove")))))))
    (define/public (jm_add_3 _userName _orderNumber _transactionResultInterface)
    (let ([_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "add" _e)))))])
            (set! _values (BasicArrayListD.jnew_0))
            (JR.send _values jm_add_1 _orderNumber)
            (JR.send _values jm_add_1 _userName)
            (JR.send _values jm_addAllList_1 (JR.send _transactionResultInterface jm_getValues_0))
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _time (JR.str (JR.send _calendar jm_getTimeInMillis_0)))
            (JR.send _values jm_add_1 _time)
            (JR.send _values jm_add_1 _time)
            (super jm_insert_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "add")))))))
    (define/public (jm_getTransactionResultInterface_1 _orderNumber)
    (let ([_resultHashMap JR.null][_updateKeyAndValue JR.null][_transactionResult JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "getTransactionResultInterface" _e)))
            (jreturn JR.null)))])
            (set! _resultHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _updateKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _updateKeyAndValue jm_put_2 (OrderData.jstatic_ID) _orderNumber)
            (set! _resultHashMap (super jm_getRow_1 _updateKeyAndValue))
            (if (not (JR.null? _resultHashMap))
                (begin
                (set! _transactionResult (TransactionResult.jnew_1 _resultHashMap))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "getTransactionResultInterface")))
                (jreturn _transactionResult))
                (begin
                (jreturn JR.null)))))))
    (define/public (jm_createTableStatement_0)
    (let ([_paymentTransactionKeysFactory JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _paymentTransactionKeysFactory (PaymentTransactionKeysFactory.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_tableName this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (OrderData.jstatic_ID)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_USERNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_RESULT _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_MAX_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_PNREF _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_TWELVE_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_RESPMSG _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_AUTHCODE _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_SIX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_AVSADDR _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_ONE_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_AVSZIP _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_ONE_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_ORIGRESULT _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_STATUS _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_FRAUDCODE _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_TWO_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_FRAUDMSG _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_MAX_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_ERRCODE _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_MAX_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_SCORE _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_THREE_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_REASON1 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_REASON2 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_REASON3 _paymentTransactionKeysFactory)))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_EXCEPTION1 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_EXCEPTION2 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_EXCEPTION3 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_EXCEPTION4 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_EXCEPTION5 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_EXCEPTION6 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.toString (JR.get-field f_EXCEPTION7 _paymentTransactionKeysFactory))) jm_append_1 (JR.get-field f_FOUR_INT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (OrderData.jstatic_ID)) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (TransactionResultEntity.jclassValue) TransactionResultEntity%)
(JR.registerType "TransactionResultEntity" TransactionResultEntity%)

(JR.registerClass! TransactionResultEntity% AbSqlBean% #f)

(define (TransactionResultEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "vresults")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (TransactionResultEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new TransactionResultEntity% [jclass "TransactionResultEntity"]))
  (TransactionResultEntity.jinit_0 this)
  this)



