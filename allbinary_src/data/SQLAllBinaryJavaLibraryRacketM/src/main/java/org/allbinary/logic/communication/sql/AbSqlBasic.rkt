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
  "../../../../../java/sql/Connection.rkt"
  "../../../../../java/sql/ResultSet.rkt"
  "../../../../../java/sql/SQLException.rkt"
  "../../../../../java/sql/Statement.rkt"
  "../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/sql/connection/pool/SqlConnectionPool.rkt" (SqlConnectionPool.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./SqlTypeStrings.rkt" (SqlTypeStrings.jm_getInstance_0)])
(lazy-require ["./SqlStrings.rkt" (SqlStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define AbSqlBasic%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlBasic")
    (field [f_logUtil JR.null])
    (field [f_sqlConnectionPool JR.null])
    (field [f_databaseConnectionInfoInterface JR.null])
    (field [f_connectAttemptCounter 0])
    (field [f_conn JR.null])
    (field [f_stringUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_stdUtil JR.null])
    (field [f_sqlTypeStrings JR.null])
    (field [f_sqlStrings JR.null])
    (field [f_INSERT JR.null])
    (field [f_UPDATE JR.null])
    (field [f_FAILED_SQL_STATEMENT JR.null])
    (field [f_SUCCESS_SQL_STATEMENT JR.null])
    (field [f_METHOD_EXECUTED_SQL_STATEMENT JR.null])
    (field [f_METHOD_CREATE JR.null])
    (field [f_DATABASE_CREATED_LABEL JR.null])
    (field [f_DATABASE_CREATION_FAILED_LABEL JR.null])
    (field [f_SQL_CONNECTION_FAILED JR.null])
    (field [f_SQL_CONNECTION_RETRYING JR.null])
    (field [f_SQL_CONNECTION_RETRY JR.null])
    (field [f_METHOD_CREATE_CONNECTION JR.null])
    (field [f_METHOD_INITIALIZE JR.null])
    (field [f_LOAD_JDBC_DRIVER_FAILED_LABEL JR.null])
    (define/public (jm_executeSQLStatement_1 _statement)
    (let ([_stmt JR.null][_rset JR.null][_tempConnection JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "SQLException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_FAILED_SQL_STATEMENT this) _statement) this (JR.get-field f_METHOD_EXECUTED_SQL_STATEMENT this) _e)))
            (JR.send (JR.get-field f_conn this) jm_close_0)
            (JR.set-field! f_conn this JR.null)
            (raise _e)))])
            (JR.send this jm_initialize_0)
            (set! _stmt (JR.send (JR.get-field f_conn this) jm_createStatement_0))
            (JR.send _stmt jm_execute_1 _statement)
            (set! _rset (JR.send _stmt jm_getResultSet_0))
            (JR.send _stmt jm_close_0)
            (set! _tempConnection (JR.get-field f_conn this))
            (JR.set-field! f_conn this JR.null)
            (JR.send (JR.get-field f_sqlConnectionPool this) jm_add_2 (JR.send (JR.send this jm_getDatabaseConnectionInfoInterface_0) jm_getUrl_0) _tempConnection)
            (jreturn _rset)))))
    (define/public (jm_create_1 _databaseName)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_DATABASE_CREATION_FAILED_LABEL this) _databaseName) this (JR.get-field f_METHOD_CREATE this) _e)))
            (jreturn (JR.concat (JR.get-field f_DATABASE_CREATION_FAILED_LABEL this) _databaseName))))])
            (JR.send this jm_executeSQLStatement_1 (JR.concat (JR.get-field f_CREATE_DATABASE (JR.get-field f_sqlStrings this)) _databaseName))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_DATABASE_CREATED_LABEL this) _databaseName) this (JR.get-field f_METHOD_CREATE this))))
            (jreturn (JR.concat _databaseName (JR.get-field f_CREATE_RETURN (JR.get-field f_sqlStrings this))))))))
    (define/public (jm_createConnection_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "SQLException")) (lambda (jerror) (let ([_se (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_SQL_CONNECTION_RETRYING this) this (JR.get-field f_METHOD_CREATE_CONNECTION this) _se)))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_SQL_CONNECTION_RETRY this) (JR.send _se jm_getMessage_0)) this (JR.get-field f_METHOD_CREATE_CONNECTION this) _e)))))])
                (JR.send (Thread.jm_currentThread_0) jm_sleep_1 2000)
                (when (< (JR.get-field f_connectAttemptCounter this) 10)
                    (begin
                    (JR.update! (JR.get-field f_connectAttemptCounter this) jold (JR.i32 (+ jold 1)))
                    (JR.send this jm_initialize_0))))))])
            (JR.set-field! f_conn this (JR.send (JR.get-field f_sqlConnectionPool this) jm_get_1 (JR.send (JR.send this jm_getDatabaseConnectionInfoInterface_0) jm_getUrl_0)))))))
    (define/public (jm_initialize_0)
    (let ([_loader JR.null][_jdbcDriverClass JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_se (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_SQL_CONNECTION_FAILED this) this (JR.get-field f_METHOD_INITIALIZE this) _se)))))])
            (begin
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_LOAD_JDBC_DRIVER_FAILED_LABEL this) (JR.send (JR.send this jm_getDatabaseConnectionInfoInterface_0) jm_getJdbcDriver_0)) this (JR.get-field f_METHOD_INITIALIZE this) _e)))))])
                    (set! _loader (JR.send (Thread.jm_currentThread_0) jm_getContextClassLoader_0))
                    (set! _jdbcDriverClass (JR.send _loader jm_loadClass_1 (JR.send (JR.send this jm_getDatabaseConnectionInfoInterface_0) jm_getJdbcDriver_0)))
                    (JR.classCall _jdbcDriverClass 'jm_newInstance_0)))
            (JR.send this jm_createConnection_0)))))
    (define/public (jm_getDatabaseConnectionInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_databaseConnectionInfoInterface this)))))
    (define/public (jm_setDatabaseConnectionInfoInterface_1 _databaseConnectionInfoInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_databaseConnectionInfoInterface this _databaseConnectionInfoInterface))))))
(define (AbSqlBasic.jclassValue) AbSqlBasic%)
(JR.registerType "AbSqlBasic" AbSqlBasic%)

(define (AbSqlBasic.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_sqlConnectionPool this (SqlConnectionPool.jm_getInstance_0))
    
    
    
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_stdUtil this (StdUtil.jm_getInstance_0))
    (set-field! f_sqlTypeStrings this (SqlTypeStrings.jm_getInstance_0))
    (set-field! f_sqlStrings this (SqlStrings.jm_getInstance_0))
    (set-field! f_INSERT this "insert")
    (set-field! f_UPDATE this "update")
    (set-field! f_FAILED_SQL_STATEMENT this "Failed\nSQL Statement: ")
    (set-field! f_SUCCESS_SQL_STATEMENT this "Success\nSQL Statement: ")
    (set-field! f_METHOD_EXECUTED_SQL_STATEMENT this "executedSQLStatement")
    (set-field! f_METHOD_CREATE this "create")
    (set-field! f_DATABASE_CREATED_LABEL this "Database Created: ")
    (set-field! f_DATABASE_CREATION_FAILED_LABEL this "Database Creation Failed: ")
    (set-field! f_SQL_CONNECTION_FAILED this "SQL Connection Failed")
    (set-field! f_SQL_CONNECTION_RETRYING this "SQL Connection Retrying")
    (set-field! f_SQL_CONNECTION_RETRY this "SQL Connection Retry")
    (set-field! f_METHOD_CREATE_CONNECTION this "createConnection()")
    (set-field! f_METHOD_INITIALIZE this "initialize")
    (set-field! f_LOAD_JDBC_DRIVER_FAILED_LABEL this "Load JDBC Driver Failed: ")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_databaseConnectionInfoInterface this _databaseConnectionInfoInterface)
        (JR.set-field! f_connectAttemptCounter this 0)
        (JR.set-field! f_conn this JR.null))))
(define (AbSqlBasic.jnew_1 _databaseConnectionInfoInterface)
  (define this (new AbSqlBasic% [jclass "AbSqlBasic"]))
  (AbSqlBasic.jinit_1 this _databaseConnectionInfoInterface)
  this)



