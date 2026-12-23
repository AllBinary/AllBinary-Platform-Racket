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
;; package org.allbinary.business.user.commerce.money.payment.gateway

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define PaymentGatewayMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayMapping")
    (field [f_paymentGatewayInterface JR.null])
    (define/public (jm_toHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_paymentGatewayInterface this) jm_toHashMap_1 #f)))))
    (define/public (jm_toVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_paymentGatewayInterface this) jm_toVector_1 #f)))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_paymentGatewayInterface this) jm_getKey_0)))))))
(define (PaymentGatewayMapping.jclassValue) PaymentGatewayMapping%)
(JR.registerType "PaymentGatewayMapping" PaymentGatewayMapping%)

(define (PaymentGatewayMapping.jinit_1 this _paymentGatewayInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paymentGatewayInterface this _paymentGatewayInterface))))
(define (PaymentGatewayMapping.jnew_1 _paymentGatewayInterface)
  (define this (new PaymentGatewayMapping% [jclass "PaymentGatewayMapping"]))
  (PaymentGatewayMapping.jinit_1 this _paymentGatewayInterface)
  this)



