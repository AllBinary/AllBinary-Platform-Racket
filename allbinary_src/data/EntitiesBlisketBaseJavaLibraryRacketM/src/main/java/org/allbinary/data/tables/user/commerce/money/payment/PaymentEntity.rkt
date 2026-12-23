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
;; package org.allbinary.data.tables.user.commerce.money.payment

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/Calendar.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../java/util/Random.rkt"
  "../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../java/lang/Long.rkt"
  "./PaymentEntityInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/payment/Payment.rkt" (Payment.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/payment/PaymentData.rkt" (PaymentData.jstatic_NAME PaymentData.jstatic_TYPE PaymentData.jstatic_EXPIRATION PaymentData.jstatic_NUMBER PaymentData.jstatic_ID)])
(lazy-require ["../../../../../../../../org/allbinary/data/generator/PaymentIdGenerator.rkt" (PaymentIdGenerator.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/control/crypt/SuperCrypt.rkt" (SuperCrypt.jnew_1 SuperCrypt.jstatic_KEYMAX)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./PaymentEntityInterface.rkt"))

(define PaymentEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity")
    (inherit/super jm_getLargestIntegerInColumnWhere_3 jm_updateWhere_2 jm_getRows_1 jm_getRow_1 jm_deleteWhere_1 jm_createTable_1)
    (define/public (jm_getLastId_1 _userName)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getLargestIntegerInColumnWhere_3 (PaymentData.jstatic_ID) (UserData.jstatic_USERNAME) _userName)))))
    (define/public (jm_setDefault_2 _userName _index)
    (let ([_updateKeyAndValue JR.null][_whereKeyAndValue JR.null][_paymentInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "setDefault" _e)))))])
            (set! _updateKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _whereKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereKeyAndValue jm_put_2 (UserData.jstatic_USERNAME) _userName)
            (set! _paymentInterface (JR.send this jm_getDefault_1 _userName))
            (when (not (JR.null? _paymentInterface))
                (begin
                (JR.send _updateKeyAndValue jm_put_2 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
                (JR.send _whereKeyAndValue jm_put_2 (PaymentData.jstatic_ID) (JR.send _paymentInterface jm_getId_0))
                (super jm_updateWhere_2 _whereKeyAndValue _updateKeyAndValue)))
            (JR.send _updateKeyAndValue jm_put_2 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)))
            (JR.send _whereKeyAndValue jm_put_2 (PaymentData.jstatic_ID) (JR.str _index))
            (super jm_updateWhere_2 _whereKeyAndValue _updateKeyAndValue)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "setDefault")))))))
    (define/public (jm_get_1 _userName)
    (let ([_paymentVector JR.null][_keyAndValue JR.null][_paymentList JR.null][_size JR.null][_paymentHashMap JR.null][_payment JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (set! _paymentVector (BasicArrayListD.jnew_0))
            (set! _keyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keyAndValue jm_put_2 (UserData.jstatic_USERNAME) _userName)
            (set! _paymentList (super jm_getRows_1 _keyAndValue))
            (set! _size (JR.send _paymentList jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _paymentHashMap (JR.send _paymentList jm_get_1 _index))
                (set! _payment (Payment.jnew_1 _paymentHashMap))
                (when (not (JR.null? _payment))
                    (begin
                    (JR.send _paymentVector jm_add_1 _payment))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _paymentVector)))))
    (define/public (jm_getDefault_1 _userName)
    (let ([_paymentHashMap JR.null][_updateKeyAndValue JR.null][_payment JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "getDefault" _e)))
            (jreturn JR.null)))])
            (set! _paymentHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _updateKeyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _updateKeyAndValue jm_put_2 (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)))
            (JR.send _updateKeyAndValue jm_put_2 (UserData.jstatic_USERNAME) _userName)
            (set! _paymentHashMap (super jm_getRow_1 _updateKeyAndValue))
            (if (not (JR.null? _paymentHashMap))
                (begin
                (set! _payment (Payment.jnew_1 _paymentHashMap))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "getDefault")))
                (jreturn _payment))
                (begin
                (jreturn JR.null)))))))
    (define/public (jm_remove_2 _userName _index)
    (let ([_whereHashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "remove" _e)))))])
            (set! _whereHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _whereHashMap jm_put_2 (UserData.jstatic_USERNAME) _userName)
            (JR.send _whereHashMap jm_put_2 (PaymentData.jstatic_ID) (JR.str _index))
            (super jm_deleteWhere_1 _whereHashMap)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "remove")))))))
    (define/public (jm_add_2 _userName _paymentInterface)
    (let ([_vector JR.null][_random JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "add" _e)))))])
            (set! _vector (BasicArrayListD.jnew_0))
            (JR.send _vector jm_add_1 (JR.send (PaymentIdGenerator.jnew_0) jm_getNext_0))
            (JR.send _vector jm_add_1 _userName)
            (JR.send _vector jm_add_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (JR.send _vector jm_add_1 (JR.send _paymentInterface jm_getName_0))
            (JR.send _vector jm_add_1 (JR.send _paymentInterface jm_getType_0))
            (JR.send _vector jm_add_1 (JR.send _paymentInterface jm_getExpiration_0))
            (set! _random (JR.send (Random.jnew_0) jm_nextInt_1 (SuperCrypt.jstatic_KEYMAX)))
            (JR.send _vector jm_add_1 (JR.send (SuperCrypt.jnew_1 _random) jm_encrypt_1 (JR.send _paymentInterface jm_getNumber_0)))
            (JR.send _vector jm_add_1 (JR.str _random))
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
            (JR.send _vector jm_add_1 _time)
            (super jm_insert_1 _vector)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "add")))))))
    (define/public (jm_createTableStatement_0)
    (let ([_entryData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _entryData (EntryData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_tableName this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (PaymentData.jstatic_ID)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (UserData.jstatic_USERNAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_DEFAULT _entryData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (PaymentData.jstatic_NAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (PaymentData.jstatic_TYPE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (PaymentData.jstatic_EXPIRATION)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (PaymentData.jstatic_NUMBER)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_ENCRYPTION _entryData)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_TIMECREATED _entryData)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (PaymentData.jstatic_ID)) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/public (jm_drop_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))
    (define/override (jm_insert_1 _values)
    (let ()
      (let/ec jreturn
        (super jm_insert_1 _values))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (PaymentEntity.jclassValue) PaymentEntity%)
(JR.registerType "PaymentEntity" PaymentEntity%)

(JR.registerClass! PaymentEntity% AbSqlBean% #f)

(define (PaymentEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "payment")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (PaymentEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new PaymentEntity% [jclass "PaymentEntity"]))
  (PaymentEntity.jinit_0 this)
  this)



