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
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_FORM)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../views/generic/address/StatesView.rkt" (StatesView.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ShippingAddressView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.shipping.ShippingAddressView")
    (field [f_request JR.null])
    (field [f_streetAddress JR.null])
    (define/public (jm_getRequest_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_request this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_formNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (raise _e)))])
            (set! _formNode (JR.send _document jm_createElement_1 (StreetAddressData.jstatic_FORM)))
            (JR.send _formNode jm_appendChild_1 (JR.send (JR.get-field f_streetAddress this) jm_toXmlNode_1 _document))
            (jreturn _formNode)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this)
        (JR.send this jm_addDomNodeInterface_1 (StatesView.jnew_0)))))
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
(define (ShippingAddressView.jclassValue) ShippingAddressView%)
(JR.registerType "ShippingAddressView" ShippingAddressView%)

(JR.registerClass! ShippingAddressView% HttpStoreComponentView% #f)

(define (ShippingAddressView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_httpTransformInfoInterface JR.null])
      (let/ec jreturn
        (void)
        (set! _httpTransformInfoInterface (JR.send this jm_getTransformInfoInterface_0))
        (JR.set-field! f_request this (JR.send (JR.send _httpTransformInfoInterface jm_getPageContext_0) jm_getRequest_0)))))
(define (ShippingAddressView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new ShippingAddressView% [jclass "ShippingAddressView"]))
  (ShippingAddressView.jinit_1 this _transformInfoInterface)
  this)



