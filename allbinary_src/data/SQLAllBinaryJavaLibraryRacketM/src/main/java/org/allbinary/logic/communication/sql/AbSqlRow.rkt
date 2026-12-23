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
  "../../../../../java/sql/ResultSet.rkt"
  "../../../../../java/sql/ResultSetMetaData.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/Set.rkt"
  "./AbSqlColumn.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./AbSqlColumn.rkt"))

(define AbSqlRow%
  (class AbSqlColumn%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlRow")
    (field [f_EQUAL_QUOTE JR.null])
    (field [f_ESCAPE_QUOTES JR.null])
    (field [f_GET_ROW JR.null])
    (field [f_METHOD_GET_ROW JR.null])
    (field [f_METHOD_GET_ROWS JR.null])
    (field [f_METHOD_GET_ALL_ROWS JR.null])
    (field [f_METHOD_UPDATE_WHERE JR.null])
    (field [f_METHOD_GET_ROWS_WHERE_BETWEEN JR.null])
    (field [f_METHOD_DELETE_WHERE JR.null])
    (field [f_ROW_VALUE_LABEL JR.null])
    (field [f_ROW_VALUES_LABEL JR.null])
    (field [f_NO_RESULTS_IN_RESULT_SET JR.null])
    (field [f_COLUMN_NAME_LABEL JR.null])
    (field [f_INSERT_END JR.null])
    (define/public (jm_getValue_1 _value)
    (let ()
      (let/ec jreturn
        (if (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _value)
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))
            (begin
            (jreturn _value))))))
    (define/public (jm_updateWhere_3 _key _value _updatedKeyValuePairs)
    (let ([_stringBuffer JR.null][_keyArray JR.null][_size JR.null][_columnName JR.null][_columnValue JR.null][_i JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_UPDATE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SET (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.i32 (+ (JR.get-field f_FAILED_SQL_STATEMENT this) _stringBuffer)) this (JR.get-field f_METHOD_UPDATE_WHERE this) _e)))))])
            (set! _keyArray (JR.send (JR.send _updatedKeyValuePairs jm_keySet_0) jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _columnName (JR.toString (vector-ref _keyArray _i)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
                (JR.send _stringBuffer jm_append_1 _columnName)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE this))
                (set! _columnValue (JR.send _updatedKeyValuePairs jm_get_1 _columnName))
                (if (JR.null? _columnValue)
                    (begin
                    (set! _columnValue (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))
                    (begin
                    (set! _columnValue (JR.send (Replace.jnew_2 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)) (JR.get-field f_ESCAPE_QUOTES this)) jm_all_1 _columnValue))))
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
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_SUCCESS_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_UPDATE_WHERE this))))))))
    (define/public (jm_updateWhere_2 _whereKeyValuePairs _updatedKeyValuePairs)
    (let ([_stringBuffer JR.null][_keyArray JR.null][_size JR.null][_columnName JR.null][_columnValue JR.null][_i JR.null][_set JR.null][_keyArray2 JR.null][_size2 JR.null][_key JR.null][_value JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_UPDATE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SET (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.i32 (+ (JR.get-field f_FAILED_SQL_STATEMENT this) _stringBuffer)) this (JR.get-field f_METHOD_UPDATE_WHERE this) _e)))
            (raise _e)))])
            (set! _keyArray (JR.send (JR.send _updatedKeyValuePairs jm_keySet_0) jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _columnName (JR.toString (vector-ref _keyArray _i)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
                (JR.send _stringBuffer jm_append_1 _columnName)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE this))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_COLUMN_NAME_LABEL this) _columnName) this (JR.get-field f_METHOD_UPDATE_WHERE this))))
                (set! _columnValue (JR.send _updatedKeyValuePairs jm_get_1 _columnName))
                (if (JR.null? _columnValue)
                    (begin
                    (set! _columnValue (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))
                    (begin
                    (set! _columnValue (JR.send (Replace.jnew_2 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)) (JR.get-field f_ESCAPE_QUOTES this)) jm_all_1 _columnValue))))
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _columnValue))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                (when (< _i (JR.i32 (- _size 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMA (JR.get-field f_commonSeps this))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
            (set! _set (JR.send _whereKeyValuePairs jm_keySet_0))
            (set! _keyArray2 (JR.send _set jm_toArray_0))
            (set! _size2 (JR.length _keyArray2))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size2)
                    (let/ec jcontinue
                (set! _key (vector-ref _keyArray2 _i))
                (set! _value (JR.send _whereKeyValuePairs jm_get_1 _key))
                (begin
                    (JR.send _stringBuffer jm_append_1 _key)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
                    (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _value))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                    (when (< _i (JR.i32 (- _size2 1)))
                        (begin
                        (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this)))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_SUCCESS_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_UPDATE_WHERE this))))))))
    (define/public (jm_deleteWhere_2 _key _value)
    (let ([_stringBuffer JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DELETE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _key)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _value)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) (JR.send _stringBuffer jm_toString_0)) this (JR.get-field f_METHOD_DELETE_WHERE this) _e)))))])
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_SUCCESS_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_DELETE_WHERE this))))))))
    (define/public (jm_deleteWhere_1 _keysAndValues)
    (let ([_stringBuffer JR.null][_set JR.null][_keyArray JR.null][_size JR.null][_key JR.null][_value JR.null][_i JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DELETE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) (JR.send _stringBuffer jm_toString_0)) this (JR.get-field f_METHOD_DELETE_WHERE this) _e)))))])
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
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_SUCCESS_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_DELETE_WHERE this))))))))
    (define/public (jm_insert_1 _values)
    (let ([_stringBuffer JR.null][_value JR.null][_i JR.null][_sqlStatement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_INSERT_INTO (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_VALUES (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) (JR.send _stringBuffer jm_toString_0)) this (JR.get-field f_INSERT this) _e)))))])
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.i32 (- (JR.send _values jm_size_0) 1)))
                    (let/ec jcontinue
                (set! _value (JR.send this jm_getValue_1 (JR.send _values jm_get_1 _i)))
                (set! _value (JR.send (Replace.jnew_2 (JR.get-field f_ESCAPE (JR.get-field f_sqlStrings this)) (JR.get-field f_DOUBLE_ESCAPE (JR.get-field f_sqlStrings this))) jm_all_1 _value))
                (JR.send _stringBuffer jm_append_1 _value)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SINGLE_QUOTE_COMMA_SEP (JR.get-field f_sqlStrings this))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (set! _value (JR.send this jm_getValue_1 (JR.send _values jm_get_1 (JR.i32 (- (JR.send _values jm_size_0) 1)))))
            (set! _value (JR.send (Replace.jnew_2 (JR.get-field f_ESCAPE (JR.get-field f_sqlStrings this)) (JR.get-field f_DOUBLE_ESCAPE (JR.get-field f_sqlStrings this))) jm_all_1 _value))
            (JR.send _stringBuffer jm_append_1 _value)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INSERT_END this))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (JR.send this jm_executeSQLStatement_1 _sqlStatement)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.str (JR.get-field f_SUCCESS_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_INSERT this))))))))
    (define/public (jm_getRow_1 _keysAndValues)
    (let ([_stringBuffer JR.null][_result JR.null][_set JR.null][_keyArray JR.null][_size JR.null][_key JR.null][_value JR.null][_index JR.null][_sqlStatement JR.null][_rset JR.null][_resultSetMetaData JR.null][_columnCount JR.null][_columnName JR.null][_field JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT_ALL_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.i32 (+ (JR.get-field f_FAILED_SQL_STATEMENT this) _stringBuffer)) this (JR.get-field f_METHOD_GET_ROW this) _e)))
            (jreturn JR.null)))])
            (set! _result JR.null)
            (set! _set (JR.send _keysAndValues jm_keySet_0))
            (set! _keyArray (JR.send _set jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _key (vector-ref _keyArray _index))
                (set! _value (JR.copyString (JR.send _keysAndValues jm_get_1 _key)))
                (JR.send _stringBuffer jm_append_1 _key)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _value))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                (when (< _index (JR.i32 (- _size 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)) _sqlStatement) this (JR.get-field f_METHOD_GET_ROW this))))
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
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ROW_VALUE_LABEL this) (JR.send _result jm_toString_0)) this (JR.get-field f_METHOD_GET_ROW this))))
                (jreturn _result)) (jloop))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_NO_RESULTS_IN_RESULT_SET this) this (JR.get-field f_METHOD_GET_ROW this))))
            (jreturn JR.null)))))
    (define/public (jm_getRows_1 _keysAndValues)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getRows_2 _keysAndValues (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_getRows_2 _keysAndValues _more)
    (let ([_stringBuffer JR.null][_rows JR.null][_set JR.null][_keyArray JR.null][_size JR.null][_key JR.null][_value JR.null][_index JR.null][_sqlStatement JR.null][_rset JR.null][_resultSetMetaData JR.null][_result JR.null][_columnCount JR.null][_columnName JR.null][_field JR.null][_resultAsString JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT_ALL_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.i32 (+ (JR.get-field f_FAILED_SQL_STATEMENT this) _stringBuffer)) this (JR.get-field f_METHOD_GET_ROWS this) _e)))
            (jreturn JR.null)))])
            (set! _rows (BasicArrayListD.jnew_0))
            (set! _set (JR.send _keysAndValues jm_keySet_0))
            (set! _keyArray (JR.send _set jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _key (vector-ref _keyArray _index))
                (set! _value (JR.copyString (JR.send _keysAndValues jm_get_1 _key)))
                (JR.send _stringBuffer jm_append_1 _key)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _value))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                (when (< _index (JR.i32 (- _size 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)) (JR.str _stringBuffer)) this (JR.get-field f_METHOD_GET_ROWS this))))
            (JR.send _stringBuffer jm_append_1 _more)
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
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
                (set! _resultAsString (JR.send _result jm_toString_0))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_GET_ROW this) _resultAsString) this (JR.get-field f_METHOD_GET_ROWS this))))
                (JR.send _rows jm_add_1 _result)) (jloop))))
            (jreturn _rows)))))
    (define/public (jm_getAllRows_0)
    (let ([_stringBuffer JR.null][_rows JR.null][_sqlStatement JR.null][_rset JR.null][_resultSetMetaData JR.null][_result JR.null][_columnCount JR.null][_columnName JR.null][_field JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT_ALL_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.i32 (+ (JR.get-field f_FAILED_SQL_STATEMENT this) _stringBuffer)) this (JR.get-field f_METHOD_GET_ALL_ROWS this) _e)))
            (jreturn JR.null)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)) (JR.str _stringBuffer)) this (JR.get-field f_METHOD_GET_ALL_ROWS this))))
            (set! _rows (BasicArrayListD.jnew_0))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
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
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ROW_VALUES_LABEL this) (JR.send _result jm_toString_0)) this (JR.get-field f_METHOD_GET_ALL_ROWS this))))
                (JR.send _rows jm_add_1 _result)) (jloop))))
            (jreturn _rows)))))
    (define/public (jm_getRowsWhereBetween_4 _whereKeyValuePairs _betweenColumn _smallest _largest)
    (let ([_stringBuffer JR.null][_rows JR.null][_set JR.null][_key JR.null][_value JR.null][_keyArray JR.null][_size JR.null][_index JR.null][_sqlStatement JR.null][_rset JR.null][_resultSetMetaData JR.null][_result JR.null][_columnNames JR.null][_columnCount JR.null][_columnName JR.null][_field JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT_ALL_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.i32 (+ (JR.get-field f_FAILED_SQL_STATEMENT this) _stringBuffer)) this (JR.get-field f_METHOD_GET_ROWS_WHERE_BETWEEN this) _e)))
            (jreturn JR.null)))])
            (set! _rows (BasicArrayListD.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
            (set! _set (JR.send _whereKeyValuePairs jm_keySet_0))
            (set! _key JR.null)
            (set! _value JR.null)
            (set! _keyArray (JR.send _set jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _key (vector-ref _keyArray _index))
                (set! _value (JR.send _whereKeyValuePairs jm_get_1 _key))
                (JR.send _stringBuffer jm_append_1 _key)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send this jm_getValue_1 _value))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 _betweenColumn)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_MORE_THAN_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _smallest)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _betweenColumn)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_LESS_THAN_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _largest)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)) _sqlStatement) this (JR.get-field f_METHOD_GET_ROWS_WHERE_BETWEEN this))))
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (set! _resultSetMetaData (JR.send _rset jm_getMetaData_0))
            (set! _result JR.null)
            (set! _columnNames JR.null)
            (set! _columnCount 0)
            (set! _columnName JR.null)
            (set! _field JR.null)
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _result (JR.send (JR.get-field f_stdUtil this) jm_createHashMap_0))
                (set! _columnNames (BasicArrayListD.jnew_0))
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
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ROW_VALUE_LABEL this) (JR.send _result jm_toString_0)) this (JR.get-field f_METHOD_GET_ROWS_WHERE_BETWEEN this))))
                (JR.send _rows jm_add_1 _result)) (jloop))))
            (jreturn _rows)))))
    (define/public (jm_getRowsWhereBetween_3 _betweenColumn _smallest _largest)
    (let ([_stringBuffer JR.null][_rows JR.null][_sqlStatement JR.null][_rset JR.null][_resultSetMetaData JR.null][_columnName JR.null][_field JR.null][_result JR.null][_columnNames JR.null][_columnCount JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT_ALL_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.i32 (+ (JR.get-field f_FAILED_SQL_STATEMENT this) _stringBuffer)) this (JR.get-field f_METHOD_GET_ROWS_WHERE_BETWEEN this) _e)))
            (jreturn JR.null)))])
            (set! _rows (BasicArrayListD.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _betweenColumn)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_MORE_THAN_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _smallest)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _betweenColumn)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_LESS_THAN_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _largest)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)) _sqlStatement) this (JR.get-field f_METHOD_GET_ROWS_WHERE_BETWEEN this))))
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (set! _resultSetMetaData (JR.send _rset jm_getMetaData_0))
            (set! _columnName JR.null)
            (set! _field JR.null)
            (set! _result JR.null)
            (set! _columnNames JR.null)
            (set! _columnCount 0)
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _result (JR.send (JR.get-field f_stdUtil this) jm_createHashMap_0))
                (set! _columnNames (BasicArrayListD.jnew_0))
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
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ROW_VALUE_LABEL this) (JR.send _result jm_toString_0)) this (JR.get-field f_METHOD_GET_ROWS_WHERE_BETWEEN this))))
                (JR.send _rows jm_add_1 _result)) (jloop))))
            (jreturn _rows)))))))
(define (AbSqlRow.jclassValue) AbSqlRow%)
(JR.registerType "AbSqlRow" AbSqlRow%)

(JR.registerClass! AbSqlRow% AbSqlColumn% #f)

(define (AbSqlRow.jinit_1 this _databaseConnectionInfoInterface)
  (AbSqlColumn.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_EQUAL_QUOTE this "=\"")
    (set-field! f_ESCAPE_QUOTES this "\\\"")
    (set-field! f_GET_ROW this "Row Value: ")
    (set-field! f_METHOD_GET_ROW this "getRow()")
    (set-field! f_METHOD_GET_ROWS this "getRows()")
    (set-field! f_METHOD_GET_ALL_ROWS this "getAllRows()")
    (set-field! f_METHOD_UPDATE_WHERE this "updateWhere()")
    (set-field! f_METHOD_GET_ROWS_WHERE_BETWEEN this "getRowsWhereBetween()")
    (set-field! f_METHOD_DELETE_WHERE this "deleteWhere()")
    (set-field! f_ROW_VALUE_LABEL this "Row Value: ")
    (set-field! f_ROW_VALUES_LABEL this "Row Values: ")
    (set-field! f_NO_RESULTS_IN_RESULT_SET this "No Results in ResultSet")
    (set-field! f_COLUMN_NAME_LABEL this "columnName: ")
    (set-field! f_INSERT_END this "')")
    (let ()
      (let/ec jreturn
        (void))))
(define (AbSqlRow.jnew_1 _databaseConnectionInfoInterface)
  (JR.clinitChain AbSqlColumn%)
  (define this (new AbSqlRow% [jclass "AbSqlRow"]))
  (AbSqlRow.jinit_1 this _databaseConnectionInfoInterface)
  this)



