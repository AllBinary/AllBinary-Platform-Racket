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
  "../../../../java/sql/Connection.rkt"
  "../../../../java/sql/DriverManager.rkt"
  "../../../../java/sql/ResultSet.rkt"
  "../../../../java/sql/ResultSetMetaData.rkt"
  "../../../../java/sql/SQLException.rkt"
  "../../../../java/sql/Statement.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/Set.rkt")
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../org/allbinary/logic/communication/sql/SqlStrings.rkt" (SqlStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/sql/SqlTypeStrings.rkt" (SqlTypeStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define InitSql%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InitSql")
    (field [f_stringUtil JR.null])
    (field [f_commonSeps JR.null])
    (field [f_sqlTypeStrings JR.null])
    (field [f_sqlStrings JR.null])
    (field [f_stdUtil JR.null])
    (field [f_INSERT JR.null])
    (field [f_UPDATE JR.null])
    (field [f_databaseConnectionInfoInterface JR.null])
    (field [f_userid JR.null])
    (field [f_password JR.null])
    (field [f_tableName JR.null])
    (field [f_conn JR.null])
    (field [f_useridAndPassword #f])
    (field [f_SUCCESS_SQL_STATEMENT JR.null])
    (field [f_FAILED_SQL_STATEMENT JR.null])
    (field [f_INIT_SQL JR.null])
    (field [f_commonStrings JR.null])
    (field [f_EQUAL_QUOTE JR.null])
    (field [f_METHOD_GET_ROW JR.null])
    (field [f_METHOD_UPDATE_WHERE JR.null])
    (field [f_ROW_VALUE_LABEL JR.null])
    (field [f_NO_RESULTS_IN_RESULT_SET JR.null])
    (field [f_INSERT_END JR.null])
    (define/public (jm_setTable_1 _tableName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tableName this _tableName))))
    (define/public (jm_setDatabaseConnectionInfoInterface_1 _databaseConnectionInfoInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_databaseConnectionInfoInterface this _databaseConnectionInfoInterface))))
    (define/public (jm_createTable_1 _tableData)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_INIT_SQL this) "createTable()" _e)))
            (jreturn #f)))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Creating Table: ")
            (JR.send _stringBuffer jm_append_1 _tableData)
            (PreLogUtil.jm_put_3 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_INIT_SQL this) "createTable()")
            (JR.send this jm_executeSQLStatement_1 _tableData)
            (jreturn #t)))))
    (define/public (jm_dropTable_0)
    (let ([_sqlStatement JR.null])
      (let/ec jreturn
        (set! _sqlStatement (JR.concat (JR.get-field f_DROP_TABLE (JR.get-field f_sqlStrings this)) (JR.get-field f_tableName this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_INIT_SQL this) "dropTables()" _e)))
            (jreturn #f)))])
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (jreturn #t)))))
    (define/public (jm_getRow_1 _keysAndValues)
    (let ([_stringBuffer JR.null][_result JR.null][_set JR.null][_keyArray JR.null][_size JR.null][_key JR.null][_value JR.null][_i JR.null][_sqlStatement JR.null][_rset JR.null][_resultSetMetaData JR.null][_columnCount JR.null][_columnName JR.null][_field JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT_ALL_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.concat (JR.get-field f_FAILED_SQL_STATEMENT this) (JR.str _stringBuffer)) (JR.get-field f_INIT_SQL this) (JR.get-field f_METHOD_GET_ROW this) _e)))
            (jreturn JR.null)))])
            (set! _result JR.null)
            (set! _set (JR.send _keysAndValues jm_keySet_0))
            (set! _keyArray (JR.send _set jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _key (vector-ref _keyArray _i))
                (set! _value (JR.copyString (JR.send _keysAndValues jm_get_1 _key)))
                (JR.send _stringBuffer jm_append_1 _key)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _value))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                (when (< _i (JR.i32 (- _size 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)) _sqlStatement) (JR.get-field f_INIT_SQL this) (JR.get-field f_METHOD_GET_ROW this))))
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (set! _resultSetMetaData (JR.send _rset jm_getMetaData_0))
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _result (JR.send (JR.get-field f_stdUtil this) jm_createHashMap_0))
                (set! _columnCount (JR.send _resultSetMetaData jm_getColumnCount_0))
                (begin
                    (set! _index 1)
                    (let/ec jbreak (let jloop () (when (<= _index _columnCount)
                        (let/ec jcontinue
                    (set! _columnName (JR.send _resultSetMetaData jm_getColumnName_1 _index))
                    (set! _field (JR.send _rset jm_getString_1 _columnName))
                    (JR.send _result jm_put_2 _columnName _field))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_ROW_VALUE_LABEL this) (JR.send _result jm_toString_0)) (JR.get-field f_INIT_SQL this) (JR.get-field f_METHOD_GET_ROW this))))
                (jreturn _result)) (jloop))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_put_3 (JR.get-field f_NO_RESULTS_IN_RESULT_SET this) (JR.get-field f_INIT_SQL this) (JR.get-field f_METHOD_GET_ROW this))))
            (jreturn JR.null)))))
    (define/public (jm_updateWhere_3 _key _value _updatedKeyValuePairs)
    (let ([_stringBuffer JR.null][_columnArray JR.null][_size JR.null][_columnName JR.null][_columnValue JR.null][_i JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_UPDATE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SET (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.concat (JR.get-field f_FAILED_SQL_STATEMENT this) (JR.str _stringBuffer)) (JR.get-field f_INIT_SQL this) (JR.get-field f_METHOD_UPDATE_WHERE this) _e)))))])
            (set! _columnArray (JR.send (JR.send _updatedKeyValuePairs jm_keySet_0) jm_toArray_0))
            (set! _size (JR.length _columnArray))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _columnName (JR.toString (vector-ref _columnArray _i)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
                (JR.send _stringBuffer jm_append_1 _columnName)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE this))
                (set! _columnValue (JR.send _updatedKeyValuePairs jm_get_1 _columnName))
                (if (JR.null? _columnValue)
                    (begin
                    (set! _columnValue (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))
                    (begin
                    (void)))
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _columnValue))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                (when (< _i (JR.i32 (- _size 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMA (JR.get-field f_commonSeps this))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _key)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _value))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_SUCCESS_SQL_STATEMENT this) _sqlStatement) (JR.get-field f_INIT_SQL this) (JR.get-field f_METHOD_UPDATE_WHERE this))))))))
    (define/public (jm_insert_1 _values)
    (let ([_stringBuffer JR.null][_size JR.null][_value JR.null][_i JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_INSERT_INTO (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_VALUES (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.concat (JR.get-field f_FAILED_SQL_STATEMENT this) (JR.send _stringBuffer jm_toString_0)) (JR.get-field f_INIT_SQL this) (JR.get-field f_INSERT this) _e)))))])
            (set! _size (JR.send _values jm_size_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.i32 (- _size 1)))
                    (let/ec jcontinue
                (set! _value (JR.send this jm_getValue_1 (JR.send _values jm_get_1 _i)))
                (JR.send _stringBuffer jm_append_1 _value)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SINGLE_QUOTE_COMMA_SEP (JR.get-field f_sqlStrings this))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (set! _value (JR.send this jm_getValue_1 (JR.send _values jm_get_1 (JR.i32 (- (JR.send _values jm_size_0) 1)))))
            (JR.send _stringBuffer jm_append_1 _value)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INSERT_END this))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_SUCCESS_SQL_STATEMENT this) _sqlStatement) (JR.get-field f_INIT_SQL this) (JR.get-field f_INSERT this))))))))
    (define/public (jm_getValue_1 _value)
    (let ()
      (let/ec jreturn
        (if (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _value)
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))
            (begin
            (jreturn _value))))))
    (define/public (jm_executeSQLStatement_1 _statement)
    (let ([_stmt JR.null][_rset JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "SQLException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_INIT_SQL this) "executeSQLStatement()" _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_INIT_SQL this) "executeSQLStatement()" _e)))
            (raise _e)))])
            (when (JR.null? (JR.get-field f_conn this))
                (begin
                (JR.send this jm_initialize_0)))
            (set! _stmt (JR.send (JR.get-field f_conn this) jm_createStatement_0))
            (JR.send _stmt jm_execute_1 _statement)
            (set! _rset (JR.send _stmt jm_getResultSet_0))
            (JR.send _stmt jm_close_0)
            (jreturn _rset)))))
    (define/public (jm_createConnection_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "SQLException")) (lambda (jerror) (let ([_se (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_INIT_SQL this) "createConnection()" _se)
            (raise _se)))])
            (if (eq? (JR.get-field f_useridAndPassword this) #t)
                (begin
                (JR.set-field! f_conn this (DriverManager.jm_getConnection_3 (JR.send (JR.get-field f_databaseConnectionInfoInterface this) jm_getUrl_0) (JR.get-field f_userid this) (JR.get-field f_password this))))
                (begin
                (JR.set-field! f_conn this (DriverManager.jm_getConnection_1 (JR.send (JR.get-field f_databaseConnectionInfoInterface this) jm_getUrl_0)))))))))
    (define/public (jm_initialize_0)
    (let ([_jdbcDriver JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_se (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (PreLogUtil.jm_putOE_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.get-field f_INIT_SQL this) "initialize()" _se)))
            (raise _se)))])
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (PreLogUtil.jm_putOE_4 (JR.concat "LoadDriver Failed: " (JR.send (JR.get-field f_databaseConnectionInfoInterface this) jm_getJdbcDriver_0)) (JR.get-field f_INIT_SQL this) "initialize()" _e)))
                (raise _e)))])
                (set! _jdbcDriver (JR.send (JR.get-field f_databaseConnectionInfoInterface this) jm_getJdbcDriver_0))
                (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Loading DbConnnectionInfo: ") jm_append_1 (JR.javaClass (JR.get-field f_databaseConnectionInfoInterface this))) jm_append_1 " Driver: ") jm_append_1 _jdbcDriver) jm_toString_0) (JR.get-field f_INIT_SQL this) "initialize()")
                (JR.classCall (Class.jm_forName_1 _jdbcDriver) 'jm_newInstance_0))
            (when (and (JR.null? (JR.get-field f_userid this)) (JR.null? (JR.get-field f_password this)))
                (begin
                (JR.set-field! f_useridAndPassword this #t)))
            (JR.send this jm_createConnection_0)))))
    (define/public (jm_getDatabaseConnectionInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_databaseConnectionInfoInterface this)))))))
(define (InitSql.jclassValue) InitSql%)
(JR.registerType "InitSql" InitSql%)

(define (InitSql.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_sqlTypeStrings this (SqlTypeStrings.jm_getInstance_0))
    (set-field! f_sqlStrings this (SqlStrings.jm_getInstance_0))
    (set-field! f_stdUtil this (StdUtil.jm_getInstance_0))
    (set-field! f_INSERT this "insert")
    (set-field! f_UPDATE this "update")
    
    
    
    
    
    
    (set-field! f_SUCCESS_SQL_STATEMENT this "Success\nSQL Statement: ")
    (set-field! f_FAILED_SQL_STATEMENT this "Failed\nSQL Statement: ")
    (set-field! f_INIT_SQL this "InitSql")
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_EQUAL_QUOTE this "=\"")
    (set-field! f_METHOD_GET_ROW this "getRow()")
    (set-field! f_METHOD_UPDATE_WHERE this "updateWhere()")
    (set-field! f_ROW_VALUE_LABEL this "Row Value: ")
    (set-field! f_NO_RESULTS_IN_RESULT_SET this "No Results in ResultSet")
    (set-field! f_INSERT_END this "')")
    (let ()
      (let/ec jreturn
        (JR.send this jm_setDatabaseConnectionInfoInterface_1 _databaseConnectionInfoInterface))))
(define (InitSql.jnew_1 _databaseConnectionInfoInterface)
  (define this (new InitSql% [jclass "InitSql"]))
  (InitSql.jinit_1 this _databaseConnectionInfoInterface)
  this)



