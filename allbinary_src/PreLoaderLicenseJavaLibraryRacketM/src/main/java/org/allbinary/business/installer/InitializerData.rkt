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
;; package org.allbinary.business.installer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define InitializerData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.InitializerData")
    (field [f_DBUSER JR.null])
    (field [f_DBPASSWORD JR.null])
    (field [f_ADMINJDBCDRIVER JR.null])
    (field [f_ADMINSCHEMA JR.null])
    (field [f_ADMINSERVER JR.null])
    (field [f_ADMINPORT JR.null])
    (field [f_CUSTOMERJDBCDRIVER JR.null])
    (field [f_CUSTOMERNAME JR.null])
    (field [f_CUSTOMERUSERNAME JR.null])
    (field [f_CUSTOMERPASSWORD JR.null])
    (field [f_CUSTOMERSCHEMA JR.null])
    (field [f_CUSTOMERSERVER JR.null])
    (field [f_CUSTOMERPORT JR.null])
    (field [f_HISTORYJDBCDRIVER JR.null])
    (field [f_HISTORYNAME JR.null])
    (field [f_HISTORYUSERNAME JR.null])
    (field [f_HISTORYPASSWORD JR.null])
    (field [f_HISTORYSCHEMA JR.null])
    (field [f_HISTORYSERVER JR.null])
    (field [f_HISTORYPORT JR.null])
    (field [f_LOGJDBCDRIVER JR.null])
    (field [f_LOGNAME JR.null])
    (field [f_LOGUSERNAME JR.null])
    (field [f_LOGPASSWORD JR.null])
    (field [f_LOGSCHEMA JR.null])
    (field [f_LOGSERVER JR.null])
    (field [f_LOGPORT JR.null])
    (field [f_INVENTORYJDBCDRIVER JR.null])
    (field [f_INVENTORYNAME JR.null])
    (field [f_INVENTORYUSERNAME JR.null])
    (field [f_INVENTORYPASSWORD JR.null])
    (field [f_INVENTORYSCHEMA JR.null])
    (field [f_INVENTORYSERVER JR.null])
    (field [f_INVENTORYPORT JR.null])
    (field [f_STATICPAGESJDBCDRIVER JR.null])
    (field [f_STATICPAGESNAME JR.null])
    (field [f_STATICPAGESUSERNAME JR.null])
    (field [f_STATICPAGESPASSWORD JR.null])
    (field [f_STATICPAGESSCHEMA JR.null])
    (field [f_STATICPAGESSERVER JR.null])
    (field [f_STATICPAGESPORT JR.null])
    (define/public (jm_getJdbcDriverSolutionInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        (JR.send _stringBuffer jm_append_1 "1. A JDBC driver you specified is not in your classpath.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        (JR.send _stringBuffer jm_append_1 "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        (JR.send _stringBuffer jm_append_1 "2. The JDBC driver you specified does not exit.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution: Get a JDBC driver. <br/>")
        (JR.send _stringBuffer jm_append_1 "3. The JDBC driver you specified is not valid.<br/>")
        (JR.send _stringBuffer jm_append_1 "Solution: Use a valid JDBC driver.<p/>")
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (InitializerData.jclassValue) InitializerData%)
(JR.registerType "InitializerData" InitializerData%)

(define InitializerData.jcell_instance 'jnone)
(define (InitializerData.jstatic_instance)
  (when (eq? InitializerData.jcell_instance 'jnone) (set! InitializerData.jcell_instance (InitializerData.jnew_0)))
  InitializerData.jcell_instance)
(define (InitializerData.jsetstatic_instance value) (set! InitializerData.jcell_instance value))

(define (InitializerData.jinit_0 this)
    (set-field! f_DBUSER this "DBUSER")
    (set-field! f_DBPASSWORD this "DBPASSWORD")
    (set-field! f_ADMINJDBCDRIVER this "ADMIN_JDBCDRIVER")
    (set-field! f_ADMINSCHEMA this "ADMINSCHEMA")
    (set-field! f_ADMINSERVER this "ADMINSERVER")
    (set-field! f_ADMINPORT this "ADMINPORT")
    (set-field! f_CUSTOMERJDBCDRIVER this "CUSTOMER_JDBCDRIVER")
    (set-field! f_CUSTOMERNAME this "CUSTOMERNAME")
    (set-field! f_CUSTOMERUSERNAME this "CUSTOMERUSERNAME")
    (set-field! f_CUSTOMERPASSWORD this "CUSTOMERPASSWORD")
    (set-field! f_CUSTOMERSCHEMA this "CUSTOMERSCHEMA")
    (set-field! f_CUSTOMERSERVER this "CUSTOMERSERVER")
    (set-field! f_CUSTOMERPORT this "CUSTOMERPORT")
    (set-field! f_HISTORYJDBCDRIVER this "HISTORY_JDBCDRIVER")
    (set-field! f_HISTORYNAME this "HISTORYNAME")
    (set-field! f_HISTORYUSERNAME this "HISTORYUSERNAME")
    (set-field! f_HISTORYPASSWORD this "HISTORYPASSWORD")
    (set-field! f_HISTORYSCHEMA this "HISTORYSCHEMA")
    (set-field! f_HISTORYSERVER this "HISTORYSERVER")
    (set-field! f_HISTORYPORT this "HISTORYPORT")
    (set-field! f_LOGJDBCDRIVER this "LOG_JDBCDRIVER")
    (set-field! f_LOGNAME this "LOGNAME")
    (set-field! f_LOGUSERNAME this "LOGUSERNAME")
    (set-field! f_LOGPASSWORD this "LOGPASSWORD")
    (set-field! f_LOGSCHEMA this "LOGSCHEMA")
    (set-field! f_LOGSERVER this "LOGSERVER")
    (set-field! f_LOGPORT this "LOGPORT")
    (set-field! f_INVENTORYJDBCDRIVER this "INVENTORY_JDBCDRIVER")
    (set-field! f_INVENTORYNAME this "INVENTORYNAME")
    (set-field! f_INVENTORYUSERNAME this "INVENTORYUSERNAME")
    (set-field! f_INVENTORYPASSWORD this "INVENTORYPASSWORD")
    (set-field! f_INVENTORYSCHEMA this "INVENTORYSCHEMA")
    (set-field! f_INVENTORYSERVER this "INVENTORYSERVER")
    (set-field! f_INVENTORYPORT this "INVENTORYPORT")
    (set-field! f_STATICPAGESJDBCDRIVER this "STATICPAGES_JDBCDRIVER")
    (set-field! f_STATICPAGESNAME this "STATICPAGESNAME")
    (set-field! f_STATICPAGESUSERNAME this "STATICPAGESUSERNAME")
    (set-field! f_STATICPAGESPASSWORD this "STATICPAGESPASSWORD")
    (set-field! f_STATICPAGESSCHEMA this "STATICPAGESSCHEMA")
    (set-field! f_STATICPAGESSERVER this "STATICPAGESSERVER")
    (set-field! f_STATICPAGESPORT this "STATICPAGESPORT")
  (void))
(define (InitializerData.jnew_0)
  (define this (new InitializerData% [jclass "InitializerData"]))
  (InitializerData.jinit_0 this)
  this)

(define (InitializerData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InitializerData.jstatic_instance)))))



