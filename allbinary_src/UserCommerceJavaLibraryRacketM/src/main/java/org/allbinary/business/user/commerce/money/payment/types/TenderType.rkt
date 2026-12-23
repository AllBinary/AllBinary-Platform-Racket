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
;; package org.allbinary.business.user.commerce.money.payment.types

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TenderType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.TenderType")
    (field [f_name JR.null])
    (define/public (jm_isEqual_1 _tenderType)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.compareTo (JR.send this jm_toString_0) (JR.send _tenderType jm_toString_0)) 0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (TenderType.jclassValue) TenderType%)
(JR.registerType "TenderType" TenderType%)

(define (TenderType.jinit_1 this _name)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (TenderType.jnew_1 _name)
  (define this (new TenderType% [jclass "TenderType"]))
  (TenderType.jinit_1 this _name)
  this)



