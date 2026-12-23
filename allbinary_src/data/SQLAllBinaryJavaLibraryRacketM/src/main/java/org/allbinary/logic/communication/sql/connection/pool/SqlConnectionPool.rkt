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
;; package org.allbinary.logic.communication.sql.connection.pool

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/sql/Connection.rkt"
  "../../../../../../../java/sql/DriverManager.rkt"
  "../../../../../../../java/sql/SQLException.rkt"
  "../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define SqlConnectionPool%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool")
    (field [f_logUtil JR.null])
    (field [f_stdUtil JR.null])
    (field [f_connectionHashMap JR.null])
    (field [f_FIRST_NEW_CONNECTION_CREATED JR.null])
    (field [f_FIRST JR.null])
    (field [f_NEW_CONNECTION_FOR JR.null])
    (field [f_CREATED JR.null])
    (field [f_NUMBER_OF_SQL_CONNECTIONS_FOR JR.null])
    (field [f_NUMBER_OF_SQL_CONNECTION_VECTORS JR.null])
    (field [f_IS JR.null])
    (field [f_CONNECTION_ALLREADY_CLOSED JR.null])
    (field [f_METHOD_GET JR.null])
    (field [f_METHOD_ADD JR.null])
    (define/public (jm_get_1 _url)
    (let ([_connectionVector JR.null][_stringBuffer JR.null][_size JR.null][_sqlConnection JR.null][_i JR.null])
      (let/ec jreturn
        (if (JR.null? (JR.get-field f_connectionHashMap this))
            (begin
            (JR.set-field! f_connectionHashMap this (JR.send (JR.get-field f_stdUtil this) jm_createHashMap_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGPOOL (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_FIRST_NEW_CONNECTION_CREATED this) _url) this (JR.get-field f_METHOD_GET this))))
            (jreturn (DriverManager.jm_getConnection_1 _url)))
            (begin
            (set! _connectionVector (JR.send (JR.get-field f_connectionHashMap this) jm_get_1 _url))
            (if (JR.null? _connectionVector)
                (begin
                (set! _connectionVector (BasicArrayListD.jnew_0))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGPOOL (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_FIRST this))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_CONNECTION_FOR this))
                    (JR.send _stringBuffer jm_append_1 _url)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATED this))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET this))))
                (jreturn (DriverManager.jm_getConnection_1 _url)))
                (if (= (JR.send _connectionVector jm_size_0) 0)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGPOOL (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_NEW_CONNECTION_FOR this)) jm_append_1 _url) jm_append_1 (JR.get-field f_CREATED this)) jm_toString_0) this (JR.get-field f_METHOD_GET this))))
                (jreturn (DriverManager.jm_getConnection_1 _url)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (set! _size (JR.send _connectionVector jm_size_0))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i _size)
                        (let/ec jcontinue
                    (set! _sqlConnection (JR.send _connectionVector jm_get_1 _i))
                    (when (not (JR.send _sqlConnection jm_isClosed_0))
                        (begin
                        (JR.send _connectionVector jm_remove_1 _sqlConnection)
                        (JR.send (JR.get-field f_connectionHashMap this) jm_put_2 _url _connectionVector)
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGPOOL (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                            (JR.send _stringBuffer jm_append_1 (JR.get-field f_NUMBER_OF_SQL_CONNECTIONS_FOR this))
                            (JR.send _stringBuffer jm_append_1 _url)
                            (JR.send _stringBuffer jm_append_1 (JR.get-field f_IS this))
                            (JR.send _stringBuffer jm_appendint_1 (JR.send _connectionVector jm_size_0))
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_NUMBER_OF_SQL_CONNECTION_VECTORS this) (JR.str (JR.send (JR.get-field f_connectionHashMap this) jm_size_0))) this (JR.get-field f_METHOD_GET this))
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET this))))
                        (jreturn _sqlConnection))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop))))))))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGPOOL (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_CONNECTION_FOR this))
            (JR.send _stringBuffer jm_append_1 _url)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATED this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET this))))
        (jreturn (DriverManager.jm_getConnection_1 _url)))))
    (define/public (jm_add_2 _url _sqlConnection)
    (let ([_connectionVector JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (when (not (JR.send _sqlConnection jm_isClosed_0))
            (begin
            (set! _connectionVector JR.null)
            (if (JR.null? (JR.get-field f_connectionHashMap this))
                (begin
                (JR.set-field! f_connectionHashMap this (JR.send (JR.get-field f_stdUtil this) jm_createHashMap_0))
                (set! _connectionVector (BasicArrayListD.jnew_0))
                (JR.send _connectionVector jm_add_1 _sqlConnection))
                (begin
                (set! _connectionVector (JR.send (JR.get-field f_connectionHashMap this) jm_get_1 _url))
                (when (JR.null? _connectionVector)
                    (begin
                    (set! _connectionVector (BasicArrayListD.jnew_0))))
                (JR.send _connectionVector jm_add_1 _sqlConnection)
                (JR.send (JR.get-field f_connectionHashMap this) jm_put_2 _url _connectionVector)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGPOOL (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_NUMBER_OF_SQL_CONNECTIONS_FOR this))
                (JR.send _stringBuffer jm_append_1 _url)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_IS this))
                (JR.send _stringBuffer jm_appendint_1 (JR.send _connectionVector jm_size_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_NUMBER_OF_SQL_CONNECTION_VECTORS this) (JR.str (JR.send (JR.get-field f_connectionHashMap this) jm_size_0))) this (JR.get-field f_METHOD_ADD this))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_ADD this))))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGPOOL (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONNECTION_ALLREADY_CLOSED this) this (JR.get-field f_METHOD_ADD this)))))))))
(define (SqlConnectionPool.jclassValue) SqlConnectionPool%)
(JR.registerType "SqlConnectionPool" SqlConnectionPool%)

(define SqlConnectionPool.jcell_instance 'jnone)
(define (SqlConnectionPool.jstatic_instance)
  (when (eq? SqlConnectionPool.jcell_instance 'jnone) (set! SqlConnectionPool.jcell_instance (SqlConnectionPool.jnew_0)))
  SqlConnectionPool.jcell_instance)
(define (SqlConnectionPool.jsetstatic_instance value) (set! SqlConnectionPool.jcell_instance value))

(define (SqlConnectionPool.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_stdUtil this (StdUtil.jm_getInstance_0))
    (set-field! f_connectionHashMap this JR.null)
    (set-field! f_FIRST_NEW_CONNECTION_CREATED this "First New Connection Created: ")
    (set-field! f_FIRST this "First ")
    (set-field! f_NEW_CONNECTION_FOR this "New Connection For ")
    (set-field! f_CREATED this " Created")
    (set-field! f_NUMBER_OF_SQL_CONNECTIONS_FOR this "Number Of Sql Connections for: ")
    (set-field! f_NUMBER_OF_SQL_CONNECTION_VECTORS this "Number Of Sql Connection Vectors: ")
    (set-field! f_IS this " is ")
    (set-field! f_CONNECTION_ALLREADY_CLOSED this "Connection AllReady Closed")
    (set-field! f_METHOD_GET this "get()")
    (set-field! f_METHOD_ADD this "add()")
    (let ()
      (let/ec jreturn (void))))
(define (SqlConnectionPool.jnew_0)
  (define this (new SqlConnectionPool% [jclass "SqlConnectionPool"]))
  (SqlConnectionPool.jinit_0 this)
  this)

(define (SqlConnectionPool.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SqlConnectionPool.jstatic_instance)))))



