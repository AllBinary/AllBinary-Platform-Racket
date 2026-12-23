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
  "./ValidatorBase.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ValidatorBase.rkt"))

(define GenericValidator%
  (class ValidatorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.validate.GenericValidator")
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (GenericValidator.jclassValue) GenericValidator%)
(JR.registerType "GenericValidator" GenericValidator%)

(JR.registerClass! GenericValidator% ValidatorBase% #f)

(define (GenericValidator.jinit_0 this)
  (ValidatorBase.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericValidator.jnew_0)
  (JR.clinitChain ValidatorBase%)
  (define this (new GenericValidator% [jclass "GenericValidator"]))
  (GenericValidator.jinit_0 this)
  this)



