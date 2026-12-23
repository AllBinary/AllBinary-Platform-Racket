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
  "../../../../../java/lang/Integer.rkt"
  "./AbSqlTable.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./AbSqlTable.rkt"))

(define AbSqlColumn%
  (class AbSqlTable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlColumn")
    (field [f_LARGEST_INT_VALUE_IN_COLUMN JR.null])
    (field [f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN JR.null])
    (field [f_METHOD_GET_COLUMN JR.null])
    (field [f_METHOD_GET_COLUMN_WHERE JR.null])
    (field [f_INVALID_RESULT JR.null])
    (define/public (jm_getLargestIntegerInColumnWhere_3 _columnName _key _value)
    (let ([_stringBuffer JR.null][_sqlStatement JR.null][_largest JR.null][_rset JR.null][_intValue JR.null][_largestAsString JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _columnName)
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
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN this) _e)))
            (jreturn (JR.get-field f_INVALID_RESULT this))))])
            (set! _largest 0)
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _intValue (JR.send _rset jm_getInt_1 _columnName))
                (when (> _intValue _largest)
                    (begin
                    (set! _largest _intValue)))) (jloop))))
            (set! _largestAsString (JR.str _largest))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 _sqlStatement)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_LARGEST_INT_VALUE_IN_COLUMN this))
                (JR.send _stringBuffer jm_append_1 _largestAsString)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN this))))
            (jreturn _largestAsString)))))
    (define/public (jm_getColumn_1 _columnName)
    (let ([_column JR.null][_stringBuffer JR.null][_sqlStatement JR.null][_rset JR.null][_field JR.null])
      (let/ec jreturn
        (set! _column (BasicArrayListD.jnew_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _columnName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_GET_COLUMN this) _e)))
            (jreturn _column)))])
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _field (JR.toString (JR.send _rset jm_getObject_1 _columnName)))
                (JR.send _column jm_add_1 _field)) (jloop))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 _sqlStatement)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_COLUMN_VALUE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send _column jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET_COLUMN this))))
            (jreturn _column)))))
    (define/public (jm_getColumnWhere_3 _columnName _key _value)
    (let ([_stringBuffer JR.null][_sqlStatement JR.null][_column JR.null][_rset JR.null][_field JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SELECT (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _columnName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_FROM (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WHERE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _key)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL_QUOTE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 _value)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CLOSE_QUOTE (JR.get-field f_sqlStrings this)))
        (set! _sqlStatement (JR.send _stringBuffer jm_toString_0))
        (set! _column (BasicArrayListD.jnew_0))
        (set! _rset JR.null)
        (set! _field JR.null)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.str (JR.get-field f_FAILED_SQL_STATEMENT this)) _sqlStatement) this (JR.get-field f_METHOD_GET_COLUMN_WHERE this) _e)))
            (jreturn _column)))])
            (set! _rset (JR.send this jm_executeSQLStatement_1 _sqlStatement))
            (let/ec jbreak (let jloop () (when (JR.send _rset jm_next_0)
                    (let/ec jcontinue
                (set! _field (JR.toString (JR.send _rset jm_getObject_1 _columnName)))
                (JR.send _column jm_add_1 _field)) (jloop))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SQL_STATEMENT_LABEL (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 _sqlStatement)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_COLUMN_VALUE (JR.get-field f_sqlStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send _column jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD_GET_COLUMN_WHERE this))))
            (jreturn _column)))))))
(define (AbSqlColumn.jclassValue) AbSqlColumn%)
(JR.registerType "AbSqlColumn" AbSqlColumn%)

(JR.registerClass! AbSqlColumn% AbSqlTable% #f)

(define (AbSqlColumn.jinit_1 this _databaseConnectionInfoInterface)
  (AbSqlTable.jinit_1 this _databaseConnectionInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_LARGEST_INT_VALUE_IN_COLUMN this "\nLargest Int Value in column: ")
    (set-field! f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN this "getLargestIntegerInColumn")
    (set-field! f_METHOD_GET_COLUMN this "getColumn")
    (set-field! f_METHOD_GET_COLUMN_WHERE this "getColumnWhere")
    (set-field! f_INVALID_RESULT this "-1")
    (let ()
      (let/ec jreturn
        (void))))
(define (AbSqlColumn.jnew_1 _databaseConnectionInfoInterface)
  (JR.clinitChain AbSqlTable%)
  (define this (new AbSqlColumn% [jclass "AbSqlColumn"]))
  (AbSqlColumn.jinit_1 this _databaseConnectionInfoInterface)
  this)



