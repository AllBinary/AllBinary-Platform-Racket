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
;; package org.allbinary.data.tables.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "./LogTableEntityInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/init/db/LogDbInitInfo.rkt" (LogDbInitInfo.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/http/request/AbeHttpRequestInfoData.rkt" (AbeHttpRequestInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./LogTableEntityInterface.rkt"))

(define LogTableEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.log.LogTableEntity")
    (inherit/super jm_createTable_1)
    (define/public (jm_createTableStatement_0)
    (let ([_abeHttpRequestInfoData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _abeHttpRequestInfoData (AbeHttpRequestInfoData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_tableName this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_ID (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_HTTP_USER_AGENT _abeHttpRequestInfoData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_REMOTE_HOST _abeHttpRequestInfoData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_REMOTE_ADDRESS _abeHttpRequestInfoData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_REQUEST_FILE_PATH _abeHttpRequestInfoData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_REMOTE_PORT _abeHttpRequestInfoData)) jm_append_1 (JR.get-field f_MAX_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_ID (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/override (jm_deleteWhere_2 _key _value)
    (let ()
      (let/ec jreturn
        (super jm_deleteWhere_2 _key _value))))
    (define/override (jm_insert_1 _values)
    (let ()
      (let/ec jreturn
        (super jm_insert_1 _values))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (LogTableEntity.jclassValue) LogTableEntity%)
(JR.registerType "LogTableEntity" LogTableEntity%)

(JR.registerClass! LogTableEntity% AbSqlBean% #f)

(define (LogTableEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (LogDbInitInfo.jnew_0))
    (set-field! f_tableName this "log")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (LogTableEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new LogTableEntity% [jclass "LogTableEntity"]))
  (LogTableEntity.jinit_0 this)
  this)



