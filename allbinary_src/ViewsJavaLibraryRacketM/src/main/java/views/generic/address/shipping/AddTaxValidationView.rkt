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
(lazy-require ["../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/business/user/address/ShippingAddressData.rkt" (ShippingAddressData.jstatic_TAX)])
(lazy-require ["../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/user/commerce/money/tax/TaxFactory.rkt" (TaxFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity.rkt" (ShippingAddressesEntity.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ShippingAddressView.rkt"))
(provide (all-from-out "../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define AddTaxValidationView%
  (class ShippingAddressView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.AddTaxValidationView")
    (define/public (jm_isValid_0)
    (let ([_storeFrontInterface JR.null][_taxInterface JR.null][_billingAddressesEntity JR.null][_streetAddressList JR.null][_size JR.null][_aStreetAddress JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (JR.set-field! f_streetAddress this (StreetAddress.jnew_1 (JR.send this jm_getRequest_0)))
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0)))
            (set! _taxInterface (JR.send (TaxFactory.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) _storeFrontInterface))
            (when (JR.null? _taxInterface)
                (begin
                (jreturn #f)))
            (when (eq? (JR.send _taxInterface jm_isValid_2 (JR.get-field f_streetAddress this) _storeFrontInterface) #f)
                (begin
                (jreturn #f)))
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
                    (jreturn #f))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #t)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_storeFrontInterface JR.null][_taxInterface JR.null][_billingAddressesEntity JR.null][_streetAddressList JR.null][_size JR.null][_aStreetAddress JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to create validateInfo" this "validationInfo()" _e)))
            (jreturn "Error Creating ValidationInfo")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0)))
            (set! _taxInterface (JR.send (TaxFactory.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) _storeFrontInterface))
            (if (JR.null? _taxInterface)
                (begin
                (JR.send _stringBuffer jm_append_1 "Unable to Load Tax Component<br/>"))
                (begin
                (when (eq? (JR.send _taxInterface jm_isValid_2 (JR.get-field f_streetAddress this) _storeFrontInterface) #f)
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Unable to validate address with Tax Component<br/>")))))
            (set! _billingAddressesEntity (ShippingAddressesEntity.jnew_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)))
            (set! _streetAddressList (JR.send _billingAddressesEntity jm_get_0))
            (set! _size (JR.send _streetAddressList jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _aStreetAddress (JR.send _streetAddressList jm_get_1 _index))
                (when (eq? (JR.send (JR.send _aStreetAddress jm_getName_0) jm_compareTo_1 (ShippingAddressData.jstatic_TAX)) 0)
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Not a valid tax location<br/>"))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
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
(define (AddTaxValidationView.jclassValue) AddTaxValidationView%)
(JR.registerType "AddTaxValidationView" AddTaxValidationView%)

(JR.registerClass! AddTaxValidationView% ShippingAddressView% #f)

(define (AddTaxValidationView.jinit_1 this _transformInfoInterface)
  (ShippingAddressView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (AddTaxValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ShippingAddressView%)
  (define this (new AddTaxValidationView% [jclass "AddTaxValidationView"]))
  (AddTaxValidationView.jinit_1 this _transformInfoInterface)
  this)



