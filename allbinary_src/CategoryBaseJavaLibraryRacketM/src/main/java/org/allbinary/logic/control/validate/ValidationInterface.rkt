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
;; package org.allbinary.logic.control.validate

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

(define ValidationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.validate.ValidationInterface")
    (define/public (jm_isValid_0)
      (raise (JR.newException "AbstractMethodError" "isValid")))
    (define/public (jm_toValidationInfoNode_1 _document)
      (raise (JR.newException "AbstractMethodError" "toValidationInfoNode")))
    (define/public (jm_toValidationInfoDoc_0)
      (raise (JR.newException "AbstractMethodError" "toValidationInfoDoc")))
    (define/public (jm_validationInfo_0)
      (raise (JR.newException "AbstractMethodError" "validationInfo")))))
(define (ValidationInterface.jclassValue) ValidationInterface%)
(JR.registerType "ValidationInterface" ValidationInterface%)

(define (ValidationInterface.jinit_0 this)
  (void))
(define (ValidationInterface.jnew_0)
  (define this (new ValidationInterface% [jclass "ValidationInterface"]))
  (ValidationInterface.jinit_0 this)
  this)



