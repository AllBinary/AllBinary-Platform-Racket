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
;; package views.generic.address.shipping

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Boolean.rkt"
  "./ShippingAddressView.rkt")
(lazy-require ["../../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_ID)])
(lazy-require ["../../../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity.rkt" (ShippingAddressesEntity.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingAddressView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define DeleteValidationView%
  (class ShippingAddressView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.DeleteValidationView")
    (field [f_value JR.null])
    (define/public (jm_isValid_0)
    (let ([_billingAddressesEntity JR.null])
      (let/ec jreturn
        (when (not (JR.null? (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)))
            (begin
            (jreturn #f)))
        (set! _billingAddressesEntity (ShippingAddressesEntity.jnew_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)))
        (JR.set-field! f_streetAddress this (JR.send _billingAddressesEntity jm_get_1 (JR.get-field f_value this)))
        (when (JR.null? (JR.get-field f_streetAddress this))
            (begin
            (jreturn #f)))
        (jreturn (JR.send (JR.get-field f_streetAddress this) jm_isValid_0)))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_streetAddress this) jm_validationInfo_0)))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (DeleteValidationView.jclassValue) DeleteValidationView%)
(JR.registerType "DeleteValidationView" DeleteValidationView%)

(JR.registerClass! DeleteValidationView% ShippingAddressView% #f)

(define (DeleteValidationView.jinit_1 this _transformInfoInterface)
  (ShippingAddressView.jinit_1 this _transformInfoInterface)
    
    (let ([_httpTransformInfoInterface JR.null])
      (let/ec jreturn
        (void)
        (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
        (JR.set-field! f_value this (JR.send (JR.send (JR.send _httpTransformInfoInterface jm_getPageContext_0) jm_getRequest_0) jm_getParameter_1 (StreetAddressData.jstatic_ID))))))
(define (DeleteValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ShippingAddressView%)
  (define this (new DeleteValidationView% [jclass "DeleteValidationView"]))
  (DeleteValidationView.jinit_1 this _transformInfoInterface)
  this)



