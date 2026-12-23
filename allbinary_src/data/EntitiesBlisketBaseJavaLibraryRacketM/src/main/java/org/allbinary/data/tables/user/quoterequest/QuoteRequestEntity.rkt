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
;; package org.allbinary.data.tables.user.quoterequest

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "./QuoteRequestEntityInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/quoterequest/QuoteRequestData.rkt" (QuoteRequestData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../org/allbinary/business/user/quoterequest/QuoteRequest.rkt" (QuoteRequest.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./QuoteRequestEntityInterface.rkt"))

(define QuoteRequestEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity")
    (inherit/super jm_getRow_1 jm_getColumnWhere_3 jm_createTable_1 jm_updateWhere_3)
    (define/override (jm_insert_1 _values)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this) _e)))))])
            (super jm_insert_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this))))))))
    (define/public (jm_get_2 _userName _id)
    (let ([_row JR.null][_quoteRequestHashMap JR.null])
      (let/ec jreturn
        (set! _row (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _row jm_put_2 (UserData.jstatic_USERNAME) _userName)
        (JR.send _row jm_put_2 (JR.get-field f_ID (QuoteRequestData.jm_getInstance_0)) (JR.str _id))
        (set! _quoteRequestHashMap (super jm_getRow_1 _row))
        (if (not (JR.null? _quoteRequestHashMap))
            (begin
            (jreturn (QuoteRequest.jnew_1 _quoteRequestHashMap)))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_getIds_1 _userName)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getColumnWhere_3 (JR.get-field f_ID (QuoteRequestData.jm_getInstance_0)) (UserData.jstatic_USERNAME) _userName)))))
    (define/override (jm_deleteWhere_2 _key _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "deleteWhere" _e)))))])
            (super jm_deleteWhere_2 _key _value)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this "deleteWhere")))))))
    (define/public (jm_createTableStatement_0)
    (let ([_quoteRequestData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_tableName this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this)))
        (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_ID _quoteRequestData)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (UserData.jstatic_USERNAME))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PROJECT_INFO _quoteRequestData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CUSTOMER_COMMENTS _quoteRequestData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BUDGET _quoteRequestData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TIMEFRAME _quoteRequestData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMENTS _quoteRequestData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_ID _quoteRequestData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/override (jm_dropTable_0)
    (let ([_result JR.null])
      (let/ec jreturn
        (set! _result (JR.copyString (super jm_dropTable_0)))
        (jreturn _result))))
    (define/public (jm_update_2 _userName _updatedValues)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (UserData.jstatic_USERNAME) _userName _updatedValues))))))
(define (QuoteRequestEntity.jclassValue) QuoteRequestEntity%)
(JR.registerType "QuoteRequestEntity" QuoteRequestEntity%)

(JR.registerClass! QuoteRequestEntity% AbSqlBean% #f)

(define (QuoteRequestEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "quoterequest")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (QuoteRequestEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new QuoteRequestEntity% [jclass "QuoteRequestEntity"]))
  (QuoteRequestEntity.jinit_0 this)
  this)



