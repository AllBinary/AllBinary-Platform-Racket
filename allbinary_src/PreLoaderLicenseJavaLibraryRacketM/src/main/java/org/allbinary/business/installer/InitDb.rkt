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
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

;Warning you must have sql root access
(define InitDb%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.InitDb")
    (field [f_anyType JR.null])
    (field [f_METHOD_CALL_GET_HOST_NAME JR.null])
    (field [f_METHOD_CALL_ADD_USERS JR.null])
    (field [f_METHOD_CALL_ADD_DATABASES JR.null])
    (field [f_METHOD_CALL_ADD_TABLES JR.null])
    (field [f_METHOD_CALL_TEMP_MAIN_PATH JR.null])
    (field [f_METHOD_CALL_MAIN_PATH JR.null])
    (define/public (jm_setHelper_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_anyType this _anyType))))
    (define/public (jm_getHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_anyType this)))))
    (define/public (jm_getHostName_0)
    (let ([_dynamicClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn JR.null)))])
            (set! _dynamicClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _dynamicClass jm_getMethod_2 (JR.get-field f_METHOD_CALL_GET_HOST_NAME this) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))
    (define/public (jm_addUsers_0)
    (let ([_dynamicClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _dynamicClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _dynamicClass jm_getMethod_2 (JR.get-field f_METHOD_CALL_ADD_USERS this) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))
    (define/public (jm_addDatabases_0)
    (let ([_dynamicClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _dynamicClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _dynamicClass jm_getMethod_2 (JR.get-field f_METHOD_CALL_ADD_DATABASES this) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))
    (define/public (jm_addTables_0)
    (let ([_dynamicClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _dynamicClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _dynamicClass jm_getMethod_2 (JR.get-field f_METHOD_CALL_ADD_TABLES this) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))
    (define/public (jm_useTemporaryMainPath_0)
    (let ([_dynamicClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _dynamicClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _dynamicClass jm_getMethod_2 (JR.get-field f_METHOD_CALL_TEMP_MAIN_PATH this) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))
    (define/public (jm_useNormalMainPath_0)
    (let ([_dynamicClass JR.null][_method JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _dynamicClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _dynamicClass jm_getMethod_2 (JR.get-field f_METHOD_CALL_MAIN_PATH this) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))))
(define (InitDb.jclassValue) InitDb%)
(JR.registerType "InitDb" InitDb%)

(define (InitDb.jinit_0 this)
    
    (set-field! f_METHOD_CALL_GET_HOST_NAME this "getHostName")
    (set-field! f_METHOD_CALL_ADD_USERS this "addUsers")
    (set-field! f_METHOD_CALL_ADD_DATABASES this "addDatabases")
    (set-field! f_METHOD_CALL_ADD_TABLES this "addTables")
    (set-field! f_METHOD_CALL_TEMP_MAIN_PATH this "useTemporaryMainPath")
    (set-field! f_METHOD_CALL_MAIN_PATH this "useNormalMainPath")
    (let ()
      (let/ec jreturn (void))))
(define (InitDb.jnew_0)
  (define this (new InitDb% [jclass "InitDb"]))
  (InitDb.jinit_0 this)
  this)

(define (InitDb.jinit_1 this _dbConnectionInfo)
    
    (set-field! f_METHOD_CALL_GET_HOST_NAME this "getHostName")
    (set-field! f_METHOD_CALL_ADD_USERS this "addUsers")
    (set-field! f_METHOD_CALL_ADD_DATABASES this "addDatabases")
    (set-field! f_METHOD_CALL_ADD_TABLES this "addTables")
    (set-field! f_METHOD_CALL_TEMP_MAIN_PATH this "useTemporaryMainPath")
    (set-field! f_METHOD_CALL_MAIN_PATH this "useNormalMainPath")
    (let ()
      (let/ec jreturn (void))))
(define (InitDb.jnew_1 _dbConnectionInfo)
  (define this (new InitDb% [jclass "InitDb"]))
  (InitDb.jinit_1 this _dbConnectionInfo)
  this)



