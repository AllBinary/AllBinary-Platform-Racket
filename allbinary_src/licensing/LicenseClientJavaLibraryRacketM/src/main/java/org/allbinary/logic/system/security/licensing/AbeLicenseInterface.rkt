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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AbeLicenseInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.AbeLicenseInterface")
    (define/public (jm_hasKey_0)
      (raise (JR.newException "AbstractMethodError" "hasKey")))
    (define/public (jm_getKey_1 _keyName)
      (raise (JR.newException "AbstractMethodError" "getKey")))
    (define/public (jm_getLicenseId_0)
      (raise (JR.newException "AbstractMethodError" "getLicenseId")))
    (define/public (jm_getServers_0)
      (raise (JR.newException "AbstractMethodError" "getServers")))
    (define/public (jm_getSpecial_0)
      (raise (JR.newException "AbstractMethodError" "getSpecial")))
    (define/public (jm_getLicenseType_0)
      (raise (JR.newException "AbstractMethodError" "getLicenseType")))
    (define/public (jm_isValid_0)
      (raise (JR.newException "AbstractMethodError" "isValid")))
    (define/override (jm_toString_0)
      (raise (JR.newException "AbstractMethodError" "toString")))))
(define (AbeLicenseInterface.jclassValue) AbeLicenseInterface%)
(JR.registerType "AbeLicenseInterface" AbeLicenseInterface%)

(define (AbeLicenseInterface.jinit_0 this)
  (void))
(define (AbeLicenseInterface.jnew_0)
  (define this (new AbeLicenseInterface% [jclass "AbeLicenseInterface"]))
  (AbeLicenseInterface.jinit_0 this)
  this)



