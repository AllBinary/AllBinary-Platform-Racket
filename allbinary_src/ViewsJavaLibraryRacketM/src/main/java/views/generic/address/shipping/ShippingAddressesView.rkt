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
  "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/business/user/address/ShippingAddressData.rkt" (ShippingAddressData.jstatic_MULTIPLE)])
(lazy-require ["../../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_NUMBEROFADDRESSES)])
(lazy-require ["../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ShippingAddressesView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.ShippingAddressesView")
    (field [f_request JR.null])
    (field [f_streetAddressList JR.null])
    (define/public (jm_getRequest_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_request this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_billingAddressesNode JR.null][_size JR.null][_streetAddress JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (set! _billingAddressesNode (JR.send _document jm_createElement_1 (ShippingAddressData.jstatic_MULTIPLE)))
            (set! _size (JR.send (JR.get-field f_streetAddressList this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _streetAddress (JR.send (JR.get-field f_streetAddressList this) jm_get_1 _index))
                (JR.send _billingAddressesNode jm_appendChild_1 (JR.send _streetAddress jm_toXmlNode_1 _document)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _billingAddressesNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (StreetAddressData.jstatic_NUMBEROFADDRESSES) (JR.str (JR.send (JR.get-field f_streetAddressList this) jm_size_0))))
            (jreturn _billingAddressesNode)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (ShippingAddressesView.jclassValue) ShippingAddressesView%)
(JR.registerType "ShippingAddressesView" ShippingAddressesView%)

(JR.registerClass! ShippingAddressesView% HttpStoreComponentView% #f)

(define (ShippingAddressesView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_httpTransformInfoInterface JR.null])
      (let/ec jreturn
        (void)
        (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
        (JR.set-field! f_request this (JR.send (JR.send _httpTransformInfoInterface jm_getPageContext_0) jm_getRequest_0)))))
(define (ShippingAddressesView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new ShippingAddressesView% [jclass "ShippingAddressesView"]))
  (ShippingAddressesView.jinit_1 this _transformInfoInterface)
  this)



