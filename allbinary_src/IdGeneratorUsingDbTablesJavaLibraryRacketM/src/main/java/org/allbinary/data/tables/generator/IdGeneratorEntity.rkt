#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.data.tables.generator

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "../../../../../java/lang/Long.rkt"
  "./IdGeneratorEntityInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./IdGeneratorEntityInterface.rkt"))

(define IdGeneratorEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.generator.IdGeneratorEntity")
    (inherit/super jm_getRow_1 jm_updateWhere_3 jm_createTable_1)
    (field [f_tableData JR.null])
    (field [f_NAME JR.null])
    (field [f_VALUE JR.null])
    (define/public (jm_get_1 _name)
    (let ([_keysAndValues JR.null][_hashMap JR.null][_value JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME this) _name)
        (set! _hashMap (super jm_getRow_1 _keysAndValues))
        (when (not (eq? (JR.compareTo (JR.send _hashMap jm_get_1 (JR.get-field f_NAME this)) _name) 0))
            (begin
            (raise (JR.newException "Exception" "results do not match"))))
        (set! _value (JR.send _hashMap jm_get_1 (JR.get-field f_VALUE this)))
        (jreturn (Long.jm_parseLong_1 _value)))))
    (define/override (jm_insert_1 _values)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this) _e)))])
            (super jm_insert_1 _values)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this))))))
    (define/public (jm_delete_1 _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)) _e)))])
            (super jm_deleteWhere_2 (JR.get-field f_NAME this) _value)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))))))
    (define/public (jm_update_2 _name _value)
    (let ([_map JR.null])
      (let/ec jreturn
        (set! _map (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _map jm_put_2 (JR.get-field f_NAME this) _name)
        (JR.send _map jm_put_2 (JR.get-field f_VALUE this) (JR.str _value))
        (JR.send this jm_update_1 _map))))
    (define/public (jm_update_1 _hashMap)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (JR.get-field f_NAME this) (JR.send _hashMap jm_get_1 (JR.get-field f_NAME this)) _hashMap))))
    (define/public (jm_createTable_0)
    (let ([_returnStr JR.null])
      (let/ec jreturn
        (set! _returnStr (super jm_createTable_1 (JR.get-field f_tableData this)))
        (jreturn _returnStr))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))
    (define/override (jm_deleteWhere_2 _key _value)
    (let ()
      (let/ec jreturn
        (super jm_deleteWhere_2 _key _value))))))
(define (IdGeneratorEntity.jclassValue) IdGeneratorEntity%)
(JR.registerType "IdGeneratorEntity" IdGeneratorEntity%)

(JR.registerClass! IdGeneratorEntity% AbSqlBean% #f)

(define (IdGeneratorEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "idgenerator")
    
    (set-field! f_NAME this "NAME")
    (set-field! f_VALUE this "VALUE")
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_tableData this (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_tableName this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_NAME this)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_VALUE this)) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_NAME this)) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this))) jm_toString_0))
        (send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (IdGeneratorEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new IdGeneratorEntity% [jclass "IdGeneratorEntity"]))
  (IdGeneratorEntity.jinit_0 this)
  this)



