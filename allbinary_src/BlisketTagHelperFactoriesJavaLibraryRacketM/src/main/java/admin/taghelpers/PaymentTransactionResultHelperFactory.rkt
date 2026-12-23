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
  "./TagHelperFactory.rkt")
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./PaymentTransactionResultHelper.rkt" (PaymentTransactionResultHelper.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelperFactory.rkt"))

(define PaymentTransactionResultHelperFactory%
  (class TagHelperFactory%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentTransactionResultHelperFactory")
    (field [f_logUtil JR.null])
    (define/override (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)) _e)))
            (jreturn JR.null)))])
            (jreturn (PaymentTransactionResultHelper.jnew_2 _hashMap _pageContext))))))))
(define (PaymentTransactionResultHelperFactory.jclassValue) PaymentTransactionResultHelperFactory%)
(JR.registerType "PaymentTransactionResultHelperFactory" PaymentTransactionResultHelperFactory%)

(JR.registerClass! PaymentTransactionResultHelperFactory% TagHelperFactory% #f)

(define (PaymentTransactionResultHelperFactory.jinit_0 this)
  (TagHelperFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PaymentTransactionResultHelperFactory.jnew_0)
  (JR.clinitChain TagHelperFactory%)
  (define this (new PaymentTransactionResultHelperFactory% [jclass "PaymentTransactionResultHelperFactory"]))
  (PaymentTransactionResultHelperFactory.jinit_0 this)
  this)



