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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "./InitSql.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./InitInfo.rkt" (InitInfo.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./InitSql.rkt"))

(define InitInfoEntity%
  (class InitSql%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InitInfoEntity")
    (inherit/super jm_createTable_1)
    (field [f_NAME JR.null])
    (field [f_NOTHING JR.null])
    (field [f_tableData JR.null])
    (field [f_NOT_IN_DB JR.null])
    (field [f_METHOD_GET JR.null])
    (field [f_METHOD_IS JR.null])
    (field [f_METHOD_ADD JR.null])
    (field [f_CREATED_SUCCESS JR.null])
    (field [f_FAILED_TO_CREATE JR.null])
    (define/public (jm_get_0)
    (let ([_keyAndValue JR.null][_hashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_NAME this) (JR.get-field f_METHOD_GET this) _e)))
            (jreturn #f)))])
            (set! _keyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keyAndValue jm_put_2 (JR.get-field f_NOTHING this) (JR.get-field f_NOTHING this))
            (set! _hashMap (JR.send this jm_getRow_1 _keyAndValue))
            (if (not (JR.null? _hashMap))
                (begin
                (JR.send (InitInfo.jm_getInstance_0) jm_set_1 _hashMap)
                (jreturn #t))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (PreLogUtil.jm_put_3 (JR.get-field f_NOT_IN_DB this) (JR.get-field f_NAME this) (JR.get-field f_METHOD_GET this))))
                (jreturn #f)))))))
    (define/public (jm_is_0)
    (let ([_keyAndValue JR.null][_hashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_NAME this) (JR.get-field f_METHOD_IS this) _e)))
            (jreturn #f)))])
            (set! _keyAndValue (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keyAndValue jm_put_2 (JR.get-field f_NOTHING this) (JR.get-field f_NOTHING this))
            (set! _hashMap (JR.send this jm_getRow_1 _keyAndValue))
            (if (not (JR.null? _hashMap))
                (begin
                (jreturn #t))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADER (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (PreLogUtil.jm_put_3 (JR.get-field f_NOT_IN_DB this) (JR.get-field f_NAME this) (JR.get-field f_METHOD_IS this))))
                (jreturn #f)))))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateWhere_3 (JR.get-field f_NOTHING this) (JR.get-field f_NOTHING this) (JR.send (InitInfo.jm_getInstance_0) jm_toHashMap_0)))))
    (define/public (jm_add_0)
    (let ([_values JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_NAME this) (JR.get-field f_METHOD_ADD this) _e)))))])
            (set! _values (BasicArrayListD.jnew_0))
            (JR.send _values jm_add_1 (JR.get-field f_NOTHING this))
            (JR.send _values jm_add_1 (JR.send (InitInfo.jm_getInstance_0) jm_getTesting_0))
            (JR.send _values jm_add_1 (JR.send (InitInfo.jm_getInstance_0) jm_getTestHtmlPath_0))
            (JR.send _values jm_add_1 (JR.send (InitInfo.jm_getInstance_0) jm_getMainPath_0))
            (JR.send this jm_insert_1 _values)))))
    (define/public (jm_createTable_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (if (super jm_createTable_1 (JR.get-field f_tableData this))
            (begin
            (jreturn (JR.concat (JR.get-field f_tableName this) (JR.get-field f_CREATED_SUCCESS this))))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_FAILED_TO_CREATE this))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableData this))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
            (jreturn (JR.send _stringBuffer jm_toString_0)))))))))
(define (InitInfoEntity.jclassValue) InitInfoEntity%)
(JR.registerType "InitInfoEntity" InitInfoEntity%)

(JR.registerClass! InitInfoEntity% InitSql% #f)

(define (InitInfoEntity.jinit_0 this)
  (InitSql.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_NAME this "InitInfoEntity")
    (set-field! f_NOTHING this "NOTHING")
    (set-field! f_tableName this "initdata")
    
    (set-field! f_NOT_IN_DB this "Not In DB")
    (set-field! f_METHOD_GET this "get()")
    (set-field! f_METHOD_IS this "is()")
    (set-field! f_METHOD_ADD this "add()")
    (set-field! f_CREATED_SUCCESS this " Created Successfully")
    (set-field! f_FAILED_TO_CREATE this "Failed to create ")
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (void)
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NOTHING this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TESTING (InitInfo.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TESTHTMLPATH (InitInfo.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAINPATH (InitInfo.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NOTHING this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (JR.set-field! f_tableData this (JR.send _stringBuffer jm_toString_0))
        (JR.send this jm_setTable_1 (JR.get-field f_tableName this)))))
(define (InitInfoEntity.jnew_0)
  (JR.clinitChain InitSql%)
  (define this (new InitInfoEntity% [jclass "InitInfoEntity"]))
  (InitInfoEntity.jinit_0 this)
  this)



