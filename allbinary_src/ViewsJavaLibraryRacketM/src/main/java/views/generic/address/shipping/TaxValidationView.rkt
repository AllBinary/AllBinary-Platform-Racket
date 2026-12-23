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
(lazy-require ["../../../../org/allbinary/business/user/address/ShippingAddressData.rkt" (ShippingAddressData.jstatic_TAX)])
(lazy-require ["../../../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity.rkt" (ShippingAddressesEntity.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingAddressView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define TaxValidationView%
  (class ShippingAddressView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.TaxValidationView")
    (define/public (jm_isValid_0)
    (let ([_billingAddressesEntity JR.null][_streetAddressList JR.null][_size JR.null][_aStreetAddress JR.null][_index JR.null])
      (let/ec jreturn
        (set! _billingAddressesEntity (ShippingAddressesEntity.jnew_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)))
        (set! _streetAddressList (JR.send _billingAddressesEntity jm_get_0))
        (when (JR.null? _streetAddressList)
            (begin
            (jreturn #f)))
        (set! _size (JR.send _streetAddressList jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _aStreetAddress (JR.send _streetAddressList jm_get_1 _index))
            (when (eq? (JR.send (JR.send _aStreetAddress jm_getName_0) jm_compareTo_1 (ShippingAddressData.jstatic_TAX)) 0)
                (begin
                (JR.set-field! f_streetAddress this _aStreetAddress)
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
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
(define (TaxValidationView.jclassValue) TaxValidationView%)
(JR.registerType "TaxValidationView" TaxValidationView%)

(JR.registerClass! TaxValidationView% ShippingAddressView% #f)

(define (TaxValidationView.jinit_1 this _transformInfoInterface)
  (ShippingAddressView.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (TaxValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ShippingAddressView%)
  (define this (new TaxValidationView% [jclass "TaxValidationView"]))
  (TaxValidationView.jinit_1 this _transformInfoInterface)
  this)



