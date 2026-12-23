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
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/Set.rkt"
  "./AbSqlRow.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_ISASUBSET GLOBALS2.jstatic_NOTASUBSET)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./AbSqlRow.rkt"))

(define AbSqlBean%
  (class AbSqlRow%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlBean")
    (field [f_METHOD_GET_FIELD JR.null])
    (field [f_METHOD_IS_SUBSET_OF_ENTRY JR.null])
    (define/public (jm_getField_3 _key _value _requestedField)
    (let ([_stringBuffer JR.null][_sqlStatement JR.null][_field JR.null][_rset JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _requestedField)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _key)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _value)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
        (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_GET_FIELD this) _e)))
            (jreturn (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement))))])
            (set! _field (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _field (JR.send _rset jm_getString_1 _requestedField))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)))
                    (JR.send _stringBuffer jm_append_1 _sqlStatement)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_FIELD_VALUE (JR.get-field f_sqlStrings this)))
                    (JR.send _stringBuffer jm_append_1 _field)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET_FIELD this))))
                (jreturn _field)) (jloop))))
            (jreturn JR.null)))))
    (define/public (jm_getField_2 _keysAndValues _requestedField)
    (let ([_stringBuffer JR.null][_field JR.null][_set JR.null][_keyArray JR.null][_size JR.null][_key JR.null][_value JR.null][_i JR.null][_sqlStatement JR.null][_rset JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _requestedField)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_GET_FIELD this) _e)))
            (jreturn (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement))))])
            (set! _field (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
            (set! _set (JR.send _keysAndValues jm_keySet_0))
            (set! _keyArray (JR.send _set jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (set! _key JR.null)
            (set! _value JR.null)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _key (vector-ref _keyArray _i))
                (set! _value (JR.copyString (JR.send _keysAndValues jm_get_1 _key)))
                (JR.send _stringBuffer jm_append_1 _key)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 _value)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
                (when (< _i (JR.i32 (- _size 1)))
                    (begin
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_AND (JR.get-field f_sqlStrings this))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _field (JR.send _rset jm_getString_1 _requestedField))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)))
                    (JR.send _stringBuffer jm_append_1 _sqlStatement)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_FIELD_VALUE (JR.get-field f_sqlStrings this)))
                    (JR.send _stringBuffer jm_append_1 _field)
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET_FIELD this))))
                (jreturn _field)) (jloop))))
            (jreturn JR.null)))))
    (define/public (jm_isSubsetOfEntry_3 _key _value _columnsAndValues)
    (let ([_stringBuffer JR.null][_keyArray JR.null][_size JR.null][_i JR.null][_sqlStatement JR.null][_rset JR.null][_columnName JR.null][_field JR.null][_keyArray2 JR.null][_size2 JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT (JR.get-field f_sqlStrings this)))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_IS_SUBSET_OF_ENTRY this) _e)))
            (jreturn (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement))))])
            (set! _keyArray (JR.send (JR.send _columnsAndValues jm_keySet_0) jm_toArray_0))
            (set! _size (JR.length _keyArray))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuffer jm_append_1 _key)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
                (JR.send _stringBuffer jm_append_1 (JR.toString (vector-ref _keyArray _i))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_FROM (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _key)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
            (JR.send _stringBuffer jm_append_1 _value)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
            (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (set! _columnName JR.null)
            (set! _field JR.null)
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _keyArray2 (JR.send (JR.send _columnsAndValues jm_keySet_0) jm_toArray_0))
                (set! _size2 (JR.length _keyArray2))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i _size2)
                        (let/ec jcontinue
                    (set! _columnName (JR.toString (vector-ref _keyArray2 _i)))
                    (set! _field (JR.toString (JR.send _rset jm_getObject_1 _columnName)))
                    (when (not (eq? (JR.compareTo _field (JR.send _columnsAndValues jm_get_1 _columnName)) 0))
                        (begin
                        (jreturn (GLOBALS2.jstatic_NOTASUBSET)))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))) (jloop))))
            (if (not (eq? (JR.send _rset jm_getRow_0) 1))
                (begin
                (jreturn (GLOBALS2.jstatic_NOTASUBSET)))
                (begin
                (jreturn (GLOBALS2.jstatic_ISASUBSET))))))))))
(define (AbSqlBean.jclassValue) AbSqlBean%)
(JR.registerType "AbSqlBean" AbSqlBean%)

(JR.registerClass! AbSqlBean% AbSqlRow% #f)

(define (AbSqlBean.jinit_1 this _databaseConnectionInfoInterface)
  (AbSqlRow.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_METHOD_GET_FIELD this "getField")
    (set-field! f_METHOD_IS_SUBSET_OF_ENTRY this "isSubsetOfEntry")
    (let ()
      (let/ec jreturn
        (void))))
(define (AbSqlBean.jnew_1 _databaseConnectionInfoInterface)
  (JR.clinitChain AbSqlRow%)
  (define this (new AbSqlBean% [jclass "AbSqlBean"]))
  (AbSqlBean.jinit_1 this _databaseConnectionInfoInterface)
  this)



