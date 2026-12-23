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
;; package views.generic.shipping

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"
  "../../../java/lang/Float.rkt")
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/money/tax/TaxFactory.rkt" (TaxFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/shipping/ShippingMethods.rkt" (ShippingMethods.jnew_2)])
(lazy-require ["../../../org/allbinary/business/user/commerce/shipping/ShippingMethodsData.rkt" (ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY ShippingMethodsData.jstatic_SHIPPINGCOST ShippingMethodsData.jstatic_TAXRATE ShippingMethodsData.jstatic_SUBTOTAL ShippingMethodsData.jstatic_TAX ShippingMethodsData.jstatic_TOTAL)])
(lazy-require ["../../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntityFactory.rkt" (ShippingAddressesEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ShippingMethodsView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.shipping.ShippingMethodsView")
    (field [f_shippingMethods JR.null])
    (field [f_storeFrontInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_shippingMethodsNode JR.null][_order JR.null][_basket JR.null][_shippingAddressesEntityInterface JR.null][_streetAddress JR.null][_shippingVector JR.null][_size JR.null][_shippingMethodNode JR.null][_shipping JR.null][_shippingView JR.null][_shippingCost JR.null][_subTotal JR.null][_taxRate JR.null][_tax JR.null][_total JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (set! _shippingMethodsNode (JR.send _document jm_createElement_1 (ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES)))
            (set! _order (JR.send (JR.send this jm_getWeblisketSession_0) jm_getOrder_0))
            (set! _basket (JR.send (JR.send (JR.send this jm_getWeblisketSession_0) jm_getOrder_0) jm_getBasket_0))
            (set! _shippingAddressesEntityInterface (JR.send (ShippingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getUserName_0)))
            (set! _streetAddress (JR.send _shippingAddressesEntityInterface jm_getDefault_0))
            (set! _shippingVector (JR.send (JR.get-field f_shippingMethods this) jm_get_0))
            (set! _size (JR.send _shippingVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _shippingMethodNode (JR.send _document jm_createElement_1 (ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY)))
                (set! _shipping (JR.send _shippingVector jm_get_1 _index))
                (set! _shippingView _shipping)
                (JR.send _shippingMethodNode jm_appendChild_1 (JR.send _shippingView jm_toXmlNode_1 _document))
                (set! _shippingCost (JR.send _shipping jm_getCost_1 _order))
                (set! _subTotal (JR.send _basket jm_getSubTotal_0))
                (set! _taxRate (JR.send (JR.send (TaxFactory.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) (JR.get-field f_storeFrontInterface this)) jm_getTaxRate_2 _streetAddress (JR.get-field f_storeFrontInterface this)))
                (set! _tax (Money.jnew_0))
                (set! _total (Money.jnew_0))
                (JR.send _total jm_add_1 (JR.send _shippingCost jm_toString_0))
                (JR.send _total jm_add_1 (JR.send _subTotal jm_toString_0))
                (JR.send _tax jm_add_1 (JR.send _total jm_toString_0))
                (JR.send _tax jm_multiply_1 _taxRate)
                (JR.send _total jm_add_1 (JR.send _tax jm_toString_0))
                (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (ShippingMethodsData.jstatic_SHIPPINGCOST) (JR.send _shippingCost jm_toString_0)))
                (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (ShippingMethodsData.jstatic_TAXRATE) (JR.str _taxRate)))
                (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (ShippingMethodsData.jstatic_SUBTOTAL) (JR.send _subTotal jm_toString_0)))
                (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (ShippingMethodsData.jstatic_TAX) (JR.send _tax jm_toString_0)))
                (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (ShippingMethodsData.jstatic_TOTAL) (JR.send _total jm_toString_0)))
                (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_DEFAULT (EntryData.jm_getInstance_0)) (JR.send (JR.send (JR.get-field f_shippingMethods this) jm_getDefault_0) jm_getName_0)))
                (JR.send _shippingMethodsNode jm_appendChild_1 _shippingMethodNode))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _shippingMethodsNode)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ([_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view ShippingMethods")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (jreturn _error)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (ShippingMethodsView.jclassValue) ShippingMethodsView%)
(JR.registerType "ShippingMethodsView" ShippingMethodsView%)

(JR.registerClass! ShippingMethodsView% HttpStoreComponentView% #f)

(define (ShippingMethodsView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0)))
        (JR.set-field! f_shippingMethods this (ShippingMethods.jnew_2 (JR.get-field f_abeClientInformation this) (JR.get-field f_storeFrontInterface this))))))
(define (ShippingMethodsView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new ShippingMethodsView% [jclass "ShippingMethodsView"]))
  (ShippingMethodsView.jinit_1 this _transformInfoInterface)
  this)



