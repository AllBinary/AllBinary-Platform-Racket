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
;; package org.allbinary.logic.communication.sql

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./AbSqlBasic.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./AbSqlBasic.rkt"))

(define AbSqlTable%
  (class AbSqlBasic%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlTable")
    (field [f_tableName JR.null])
    (field [f_METHOD_CREATED_TABLE JR.null])
    (field [f_METHOD_DROP_TABLE JR.null])
    (field [f_TABLE_CREATION_SUCCESS JR.null])
    (field [f_DROPPED_SUCCESS JR.null])
    (define/public (jm_setTableName_1 _tableName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tableName this _tableName))))
    (define/public (jm_getTableName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tableName this)))))
    (define/public (jm_createTable_1 _data)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.concat (JR.concat "Table Creation Failed: " (JR.get-field f_tableName this)) " with statement: ") _data) this (JR.get-field f_METHOD_CREATED_TABLE this) _e)))
            (jreturn (JR.concat (JR.concat "Failed to Create " (JR.get-field f_tableName this)) " table."))))])
            (JR.send this jm_executeSQLStatement_1 _data)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.get-field f_TABLE_CREATION_SUCCESS this) (JR.get-field f_tableName this)) " with statement: ") _data) this (JR.get-field f_METHOD_CREATED_TABLE this))))
            (jreturn (JR.concat (JR.get-field f_tableName this) (JR.get-field f_CREATE_RETURN (JR.get-field f_sqlStrings this))))))))
    (define/public (jm_dropTable_0)
    (let ([_sqlStatement JR.null])
      (let/ec jreturn
        (set! _sqlStatement (JR.concat (JR.get-field f_DROP_TABLE (JR.get-field f_sqlStrings this)) (JR.get-field f_tableName this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_DROP_TABLE this) _e)))
            (jreturn (JR.concat (JR.concat "Failed to Drop " (JR.get-field f_tableName this)) " table."))))])
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_SUCCESS_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_DROP_TABLE this))))
            (jreturn (JR.concat (JR.get-field f_tableName this) (JR.get-field f_DROPPED_SUCCESS this)))))))))
(define (AbSqlTable.jclassValue) AbSqlTable%)
(JR.registerType "AbSqlTable" AbSqlTable%)

(JR.registerClass! AbSqlTable% AbSqlBasic% #f)

(define (AbSqlTable.jinit_1 this _databaseConnectionInfoInterface)
  (AbSqlBasic.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (set-field! f_METHOD_CREATED_TABLE this "createTable()")
    (set-field! f_METHOD_DROP_TABLE this "dropTable()")
    (set-field! f_TABLE_CREATION_SUCCESS this "Table Creation Successful: ")
    (set-field! f_DROPPED_SUCCESS this " Dropped Successfully")
    (let ()
      (let/ec jreturn
        (void))))
(define (AbSqlTable.jnew_1 _databaseConnectionInfoInterface)
  (JR.clinitChain AbSqlBasic%)
  (define this (new AbSqlTable% [jclass "AbSqlTable"]))
  (AbSqlTable.jinit_1 this _databaseConnectionInfoInterface)
  this)



