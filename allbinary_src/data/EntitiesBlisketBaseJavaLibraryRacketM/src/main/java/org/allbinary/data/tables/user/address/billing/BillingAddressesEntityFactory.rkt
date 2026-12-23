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
;; package org.allbinary.data.tables.user.address.billing

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BillingAddressesEntity.rkt" (BillingAddressesEntity.jnew_1)])
(provide (all-defined-out))

(define BillingAddressesEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 _userName)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (BillingAddressesEntity.jnew_1 _userName))))))))
(define (BillingAddressesEntityFactory.jclassValue) BillingAddressesEntityFactory%)
(JR.registerType "BillingAddressesEntityFactory" BillingAddressesEntityFactory%)

(define BillingAddressesEntityFactory.jcell_instance 'jnone)
(define (BillingAddressesEntityFactory.jstatic_instance)
  (when (eq? BillingAddressesEntityFactory.jcell_instance 'jnone) (set! BillingAddressesEntityFactory.jcell_instance (BillingAddressesEntityFactory.jnew_0)))
  BillingAddressesEntityFactory.jcell_instance)
(define (BillingAddressesEntityFactory.jsetstatic_instance value) (set! BillingAddressesEntityFactory.jcell_instance value))

(define (BillingAddressesEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BillingAddressesEntityFactory.jnew_0)
  (define this (new BillingAddressesEntityFactory% [jclass "BillingAddressesEntityFactory"]))
  (BillingAddressesEntityFactory.jinit_0 this)
  this)

(define (BillingAddressesEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BillingAddressesEntityFactory.jstatic_instance)))))



