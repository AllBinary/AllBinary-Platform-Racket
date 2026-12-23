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
(lazy-require ["../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingAddressView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define NewValidationView%
  (class ShippingAddressView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.NewValidationView")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_streetAddress this (StreetAddress.jnew_0))
        (jreturn #t))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn "Please contact the administrator."))))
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
(define (NewValidationView.jclassValue) NewValidationView%)
(JR.registerType "NewValidationView" NewValidationView%)

(JR.registerClass! NewValidationView% ShippingAddressView% #f)

(define (NewValidationView.jinit_1 this _transformInfoInterface)
  (ShippingAddressView.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (NewValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ShippingAddressView%)
  (define this (new NewValidationView% [jclass "NewValidationView"]))
  (NewValidationView.jinit_1 this _transformInfoInterface)
  this)



