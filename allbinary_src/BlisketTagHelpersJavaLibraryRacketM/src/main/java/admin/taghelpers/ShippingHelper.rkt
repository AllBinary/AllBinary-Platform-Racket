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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_NAME)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define ShippingHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.ShippingHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_propertiesHashMap JR.null])
    (field [f_pageContext JR.null])
    (field [f_request JR.null])
    (field [f_shippingType JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shippingType this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingMethodData.jstatic_NAME))))))
    (define/public (jm_setShippingType_0)
    (let ([_success JR.null][_order JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view Shipping Type")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setShippingType()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Set Shipping Type")
            (set! _order (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0))
            (JR.send _order jm_setShippingMethod_1 (JR.get-field f_shippingType this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "setShippingType()")))
            (jreturn _success)))))))
(define (ShippingHelper.jclassValue) ShippingHelper%)
(JR.registerType "ShippingHelper" ShippingHelper%)

(JR.registerClass! ShippingHelper% TagHelper% #f)

(define (ShippingHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_storeName JR.null])
      (let/ec jreturn
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (set! _storeName (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (when (not (JR.null? _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName))))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.send this jm_getFormData_0))))
(define (ShippingHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new ShippingHelper% [jclass "ShippingHelper"]))
  (ShippingHelper.jinit_2 this _hashMap _pageContext)
  this)



