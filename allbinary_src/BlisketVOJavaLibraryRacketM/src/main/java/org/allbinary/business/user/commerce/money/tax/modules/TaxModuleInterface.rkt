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
;; package org.allbinary.business.user.commerce.money.tax.modules

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/lang/Float.rkt"
  "../../../../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

(define TaxModuleInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface")
    (define/public (jm_getTaxRate_2 _streetAddress _storeFrontInterface)
      (raise (JR.newException "AbstractMethodError" "getTaxRate")))
    (define/public (jm_isValid_2 _streetAddress _storeFrontInterface)
      (raise (JR.newException "AbstractMethodError" "isValid")))))
(define (TaxModuleInterface.jclassValue) TaxModuleInterface%)
(JR.registerType "TaxModuleInterface" TaxModuleInterface%)

(define (TaxModuleInterface.jinit_0 this)
  (void))
(define (TaxModuleInterface.jnew_0)
  (define this (new TaxModuleInterface% [jclass "TaxModuleInterface"]))
  (TaxModuleInterface.jinit_0 this)
  this)



