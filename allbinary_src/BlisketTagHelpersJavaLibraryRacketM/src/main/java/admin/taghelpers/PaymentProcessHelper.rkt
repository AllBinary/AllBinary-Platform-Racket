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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/logic/visual/transform/info/TransformInfoHttpFactory.rkt" (TransformInfoHttpFactory.jm_getInstance_2)])
(lazy-require ["../../views/admin/payment/PaymentProcessorComponent.rkt" (PaymentProcessorComponent.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define PaymentProcessHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentProcessHelper")
    (field [f_paymentProcessorComponent JR.null])
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_paymentProcessorComponent this) jm_view_0)))))))
(define (PaymentProcessHelper.jclassValue) PaymentProcessHelper%)
(JR.registerType "PaymentProcessHelper" PaymentProcessHelper%)

(JR.registerClass! PaymentProcessHelper% TagHelper% #f)

(define (PaymentProcessHelper.jinit_2 this _propertiesHashMap _pageContext)
  (TagHelper.jinit_0 this)
    
    (let ([_transformInfoInterface JR.null])
      (let/ec jreturn
        (set! _transformInfoInterface (TransformInfoHttpFactory.jm_getInstance_2 _propertiesHashMap _pageContext))
        (JR.set-field! f_paymentProcessorComponent this (PaymentProcessorComponent.jnew_1 _transformInfoInterface)))))
(define (PaymentProcessHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new PaymentProcessHelper% [jclass "PaymentProcessHelper"]))
  (PaymentProcessHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



