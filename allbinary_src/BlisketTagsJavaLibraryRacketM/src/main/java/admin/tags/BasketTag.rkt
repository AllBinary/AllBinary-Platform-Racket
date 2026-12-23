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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "../../tags/CustomTagSupport.rkt"
  "../../java/lang/Boolean.rkt")
(lazy-require ["../../admin/taghelpers/BasketHelperFactory.rkt" (BasketHelperFactory.jnew_0)])
(lazy-require ["../../admin/taghelpers/BasketRequestHelperFactory.rkt" (BasketRequestHelperFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/basket/BasketData.rkt" (BasketData.jstatic_INSERT BasketData.jstatic_DELETE BasketData.jstatic_ADJUST BasketData.jstatic_ISEMPTY)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define BasketTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.BasketTag")
    (field [f_logUtil JR.null])
    (field [f_command JR.null])
    (field [f_storeName JR.null])
    (field [f_propertiesHashMap JR.null])
    (define/public (jm_setCommand_1 _command)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _value))))
    (define/public (jm_isBasketEmpty_0)
    (let ([_anyType JR.null][_method JR.null][_emptyBoolean JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isBasketEmpty()" _e)))
            (jreturn #t)))])
            (set! _anyType (JR.send (BasketHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "isBasketEmpty" JR.null))
            (set! _emptyBoolean (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _emptyBoolean)))))
    (define/public (jm_addItemToBasket_0)
    (let ([_anyType JR.null][_method JR.null][_emptyBoolean JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add item from Basket")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "addItemToBasket()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (BasketRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "addItemToBasket" JR.null))
            (set! _emptyBoolean (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _emptyBoolean)))))
    (define/public (jm_removeItemFromBasket_0)
    (let ([_anyType JR.null][_method JR.null][_emptyBoolean JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to remove item from Basket")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removeItemFromBasket()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (BasketRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "removeItemFromBasket" JR.null))
            (set! _emptyBoolean (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _emptyBoolean)))))
    (define/public (jm_adjustBasket_0)
    (let ([_anyType JR.null][_method JR.null][_emptyBoolean JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to Adjust Basket")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "adjustBasket()" _e)))
            (jreturn #f)))])
            (set! _anyType (JR.send (BasketRequestHelperFactory.jnew_0) jm_getInstance_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this)))
            (set! _method (JR.send (JR.javaClass _anyType) jm_getMethod_2 "adjustBasket" JR.null))
            (set! _emptyBoolean (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _emptyBoolean)))))
    (define/public (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))])
            (when (not (JR.null? (JR.get-field f_command this)))
                (begin
                (JR.set-field! f_propertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
                (JR.send (JR.get-field f_propertiesHashMap this) jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_storeName this))
                (if (eq? (JR.compareTo (JR.get-field f_command this) (BasketData.jstatic_INSERT)) 0)
                    (begin
                    (when (not (JR.send this jm_addItemToBasket_0))
                        (begin
                        (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_println_1 "Item is not currently being sold.<p/>"))))
                    (if (eq? (JR.compareTo (JR.get-field f_command this) (BasketData.jstatic_DELETE)) 0)
                    (begin
                    (JR.send this jm_removeItemFromBasket_0))
                    (if (eq? (JR.compareTo (JR.get-field f_command this) (BasketData.jstatic_ADJUST)) 0)
                    (begin
                    (JR.send this jm_adjustBasket_0))
                    (when (eq? (JR.compareTo (JR.get-field f_command this) (BasketData.jstatic_ISEMPTY)) 0)
                    (begin
                    (if (JR.send this jm_isBasketEmpty_0)
                        (begin
                        (jreturn (JR.get-field f_EVAL_BODY_INCLUDE this)))
                        (begin
                        (jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))))))))
            (jreturn (CustomTagSupport.jstatic_SKIP_BODY))))))))
(define (BasketTag.jclassValue) BasketTag%)
(JR.registerType "BasketTag" BasketTag%)

(JR.registerClass! BasketTag% CustomTagSupport% #f)

(define (BasketTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (BasketTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new BasketTag% [jclass "BasketTag"]))
  (BasketTag.jinit_0 this)
  this)



