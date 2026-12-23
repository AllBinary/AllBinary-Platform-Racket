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
  "../../../../java/lang/Boolean.rkt"
  "./ShippingAddressView.rkt")
(lazy-require ["../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingAddressView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define UpdateValidationView%
  (class ShippingAddressView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.UpdateValidationView")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_streetAddress this (StreetAddress.jnew_1 (JR.send this jm_getRequest_0)))
        (when (eq? (JR.send (JR.get-field f_streetAddress this) jm_isValid_0) #f)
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
(define (UpdateValidationView.jclassValue) UpdateValidationView%)
(JR.registerType "UpdateValidationView" UpdateValidationView%)

(JR.registerClass! UpdateValidationView% ShippingAddressView% #f)

(define (UpdateValidationView.jinit_1 this _transformInfoInterface)
  (ShippingAddressView.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (UpdateValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ShippingAddressView%)
  (define this (new UpdateValidationView% [jclass "UpdateValidationView"]))
  (UpdateValidationView.jinit_1 this _transformInfoInterface)
  this)



