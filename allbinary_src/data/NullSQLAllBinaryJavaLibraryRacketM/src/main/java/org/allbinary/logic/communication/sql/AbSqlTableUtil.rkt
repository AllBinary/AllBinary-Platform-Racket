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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./SqlStrings.rkt" (SqlStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define AbSqlTableUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.sql.AbSqlTableUtil")
    (field [f_TABLE_LABEL JR.null])
    (field [f_stringUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_sqlStrings JR.null])
    (define/public (jm_backupTable_1 _abSqlTable)
    (let ([_tableName JR.null])
      (let/ec jreturn
        (set! _tableName (JR.send _abSqlTable jm_getTableName_0))
        (jreturn (JR.concat (JR.concat (JR.get-field f_TABLE_LABEL this) _tableName) " Backup Failed")))))
    (define/public (jm_restoreTable_2 _abSqlTable _portion)
    (let ([_tableName JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _tableName (JR.send _abSqlTable jm_getTableName_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TABLE_LABEL this))
        (JR.send _stringBuffer jm_append_1 _tableName)
        (JR.send _stringBuffer jm_append_1 " Restoration Failed")
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (AbSqlTableUtil.jclassValue) AbSqlTableUtil%)
(JR.registerType "AbSqlTableUtil" AbSqlTableUtil%)

(define AbSqlTableUtil.jcell_instance 'jnone)
(define (AbSqlTableUtil.jstatic_instance)
  (when (eq? AbSqlTableUtil.jcell_instance 'jnone) (set! AbSqlTableUtil.jcell_instance (AbSqlTableUtil.jnew_0)))
  AbSqlTableUtil.jcell_instance)
(define (AbSqlTableUtil.jsetstatic_instance value) (set! AbSqlTableUtil.jcell_instance value))

(define (AbSqlTableUtil.jinit_0 this)
    (set-field! f_TABLE_LABEL this "Table: ")
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_sqlStrings this (SqlStrings.jm_getInstance_0))
  (void))
(define (AbSqlTableUtil.jnew_0)
  (define this (new AbSqlTableUtil% [jclass "AbSqlTableUtil"]))
  (AbSqlTableUtil.jinit_0 this)
  this)

(define (AbSqlTableUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AbSqlTableUtil.jstatic_instance)))))



