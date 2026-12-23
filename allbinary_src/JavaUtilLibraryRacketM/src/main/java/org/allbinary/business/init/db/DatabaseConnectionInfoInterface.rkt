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
;; package org.allbinary.business.init.db

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DatabaseConnectionInfoInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.DatabaseConnectionInfoInterface")
    (define/public (jm_getUrl_0)
      (raise (JR.newException "AbstractMethodError" "getUrl")))
    (define/public (jm_getJdbcDriver_0)
      (raise (JR.newException "AbstractMethodError" "getJdbcDriver")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getUserName_0)
      (raise (JR.newException "AbstractMethodError" "getUserName")))
    (define/public (jm_getPassword_0)
      (raise (JR.newException "AbstractMethodError" "getPassword")))
    (define/public (jm_getHost_0)
      (raise (JR.newException "AbstractMethodError" "getHost")))
    (define/public (jm_getSchema_0)
      (raise (JR.newException "AbstractMethodError" "getSchema")))
    (define/public (jm_getServer_0)
      (raise (JR.newException "AbstractMethodError" "getServer")))
    (define/public (jm_getPort_0)
      (raise (JR.newException "AbstractMethodError" "getPort")))
    (define/public (jm_setJdbcDriver_1 _value)
      (raise (JR.newException "AbstractMethodError" "setJdbcDriver")))
    (define/public (jm_setName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setName")))
    (define/public (jm_setUserName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setUserName")))
    (define/public (jm_setPassword_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPassword")))
    (define/public (jm_setSchema_1 _value)
      (raise (JR.newException "AbstractMethodError" "setSchema")))
    (define/public (jm_setServer_1 _value)
      (raise (JR.newException "AbstractMethodError" "setServer")))
    (define/public (jm_setPort_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPort")))
    (define/public (jm_getUserNameKey_0)
      (raise (JR.newException "AbstractMethodError" "getUserNameKey")))
    (define/public (jm_getPasswordKey_0)
      (raise (JR.newException "AbstractMethodError" "getPasswordKey")))))
(define (DatabaseConnectionInfoInterface.jclassValue) DatabaseConnectionInfoInterface%)
(JR.registerType "DatabaseConnectionInfoInterface" DatabaseConnectionInfoInterface%)

(define (DatabaseConnectionInfoInterface.jinit_0 this)
  (void))
(define (DatabaseConnectionInfoInterface.jnew_0)
  (define this (new DatabaseConnectionInfoInterface% [jclass "DatabaseConnectionInfoInterface"]))
  (DatabaseConnectionInfoInterface.jinit_0 this)
  this)



