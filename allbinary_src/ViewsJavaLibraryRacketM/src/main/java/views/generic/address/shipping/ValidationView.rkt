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
  "./ShippingAddressesView.rkt")
(lazy-require ["../../../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity.rkt" (ShippingAddressesEntity.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingAddressesView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define ValidationView%
  (class ShippingAddressesView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.ValidationView")
    (define/public (jm_isValid_0)
    (let ([_billingAddressesEntity JR.null][_size JR.null][_streetAddress JR.null][_index JR.null])
      (let/ec jreturn
        (set! _billingAddressesEntity (ShippingAddressesEntity.jnew_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)))
        (JR.set-field! f_streetAddressList this (JR.send _billingAddressesEntity jm_get_0))
        (when (JR.null? (JR.get-field f_streetAddressList this))
            (begin
            (jreturn #f)))
        (set! _size (JR.send (JR.get-field f_streetAddressList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _streetAddress (JR.send (JR.get-field f_streetAddressList this) jm_get_1 _index))
            (when (eq? (JR.send _streetAddress jm_isValid_0) #f)
                (begin
                (JR.send (JR.get-field f_streetAddressList this) jm_remove_1 _streetAddress))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (< (JR.send (JR.get-field f_streetAddressList this) jm_size_0) 1)
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn "No Shipping Addresses to display.<br />"))))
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
(define (ValidationView.jclassValue) ValidationView%)
(JR.registerType "ValidationView" ValidationView%)

(JR.registerClass! ValidationView% ShippingAddressesView% #f)

(define (ValidationView.jinit_1 this _transformInfoInterface)
  (ShippingAddressesView.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (ValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ShippingAddressesView%)
  (define this (new ValidationView% [jclass "ValidationView"]))
  (ValidationView.jinit_1 this _transformInfoInterface)
  this)



