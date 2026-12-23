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
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define BasicPaymentTypeUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil")
    (field [f_paymentTypeVector JR.null])
    (define/public (jm_add_1 _paymentType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_paymentTypeVector this) jm_add_1 _paymentType))))
    (define/public (jm_get_1 _paymentTypeString)
    (let ([_size JR.null][_paymentType JR.null][_i JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_paymentTypeVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _paymentType (JR.send (JR.get-field f_paymentTypeVector this) jm_get_1 _i))
            (when (eq? (JR.send (JR.send _paymentType jm_getName_0) jm_compareTo_1 _paymentTypeString) 0)
                (begin
                (jreturn _paymentType))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (raise (JR.newException "Exception" (JR.concat "Unknown PaymentType: " _paymentTypeString))))))
    (define/public (jm_isContain_1 _paymentType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_paymentTypeVector this) jm_contains_1 _paymentType)))))
    (define/public (jm_difference_1 _a_PaymentTypeVector)
    (let ([_diff JR.null][_size JR.null][_paymentType JR.null][_i JR.null])
      (let/ec jreturn
        (set! _diff (BasicArrayListD.jnew_0))
        (set! _size (JR.send (JR.get-field f_paymentTypeVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _paymentType (JR.send (JR.get-field f_paymentTypeVector this) jm_get_1 _i))
            (when (not (JR.send _a_PaymentTypeVector jm_contains_1 _paymentType))
                (begin
                (JR.send _diff jm_add_1 _paymentType))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _diff))))))
(define (BasicPaymentTypeUtil.jclassValue) BasicPaymentTypeUtil%)
(JR.registerType "BasicPaymentTypeUtil" BasicPaymentTypeUtil%)

(define BasicPaymentTypeUtil.jclinit_done #f)
(define (BasicPaymentTypeUtil.jclinit)
  (unless BasicPaymentTypeUtil.jclinit_done
    (set! BasicPaymentTypeUtil.jclinit_done #t)
    (BasicPaymentTypeUtil.jinitializer)))

(JR.registerClass! BasicPaymentTypeUtil% #f BasicPaymentTypeUtil.jclinit)

(define BasicPaymentTypeUtil.jcell_instance 'jnone)
(define (BasicPaymentTypeUtil.jstatic_instance)
  (BasicPaymentTypeUtil.jclinit)
  (when (eq? BasicPaymentTypeUtil.jcell_instance 'jnone) (set! BasicPaymentTypeUtil.jcell_instance (BasicPaymentTypeUtil.jnew_0)))
  BasicPaymentTypeUtil.jcell_instance)
(define (BasicPaymentTypeUtil.jsetstatic_instance value)
  (BasicPaymentTypeUtil.jclinit) (set! BasicPaymentTypeUtil.jcell_instance value))

(define (BasicPaymentTypeUtil.jinit_0 this)
    (set-field! f_paymentTypeVector this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicPaymentTypeUtil.jnew_0)
  (BasicPaymentTypeUtil.jclinit)
  (define this (new BasicPaymentTypeUtil% [jclass "BasicPaymentTypeUtil"]))
  (BasicPaymentTypeUtil.jinit_0 this)
  this)

(define (BasicPaymentTypeUtil.jm_getInstance_0)
  (BasicPaymentTypeUtil.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (BasicPaymentTypeUtil.jstatic_instance)))))

(define (BasicPaymentTypeUtil.jinitializer)
    (let ()
      (let/ec jreturn (void))))



