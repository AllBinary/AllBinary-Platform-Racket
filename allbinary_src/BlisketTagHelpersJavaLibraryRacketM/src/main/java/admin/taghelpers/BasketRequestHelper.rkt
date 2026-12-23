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
  "../../java/lang/Boolean.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFront.rkt" (StoreFront.jnew_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/basket/BasketData.rkt" (BasketData.jstatic_ITEMTOTALINBASKET)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define BasketRequestHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasketRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_basicItemData JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_propertiesHashMap JR.null])
    (field [f_pageContext JR.null])
    (field [f_request JR.null])
    (field [f_id JR.null])
    (field [f_num JR.null])
    (field [f_MAX 0])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_ID (JR.get-field f_basicItemData this))))
        (JR.set-field! f_num this (JR.send (JR.get-field f_request this) jm_getParameter_1 (BasketData.jstatic_ITEMTOTALINBASKET))))))
    (define/public (jm_addItemToBasket_0)
    (let ([_basket JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "addItemToBasket()" _e)))
            (jreturn #f)))])
            (when (and (not (JR.null? (JR.get-field f_id this))) (not (JR.null? (JR.get-field f_num this))))
                (begin
                (set! _basket (JR.send (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0) jm_getBasket_0))
                (when (JR.null? (JR.send (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0) jm_getItem_1 (JR.get-field f_id this)))
                    (begin
                    (jreturn #f)))
                (JR.send _basket jm_addItem_2 (JR.get-field f_id this) (JR.get-field f_num this))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Successfully added item to Basket" this "addItemToBasket()")))
            (jreturn #t)))))
    (define/public (jm_removeItemFromBasket_0)
    (let ([_basket JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removeItemFromBasket()" _e)))
            (jreturn #f)))])
            (when (not (JR.null? (JR.get-field f_id this)))
                (begin
                (set! _basket (JR.send (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0) jm_getBasket_0))
                (JR.send _basket jm_removeItem_1 (JR.get-field f_id this))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Successfully removed item from Basket" this "removeItemFromBasket()")))
            (jreturn #t)))))
    (define/public (jm_adjustBasket_0)
    (let ([_basket JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "adjustBasket()" _e)))
            (jreturn #f)))])
            (set! _basket (JR.send (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0) jm_getBasket_0))
            (when (and (not (JR.null? (JR.get-field f_id this))) (not (JR.null? (JR.get-field f_num this))))
                (begin
                (JR.send _basket jm_adjustItem_2 (JR.get-field f_id this) (JR.get-field f_num this))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Successfull Adjusted Basket" this "adjustBasket()")))
            (jreturn #t)))))))
(define (BasketRequestHelper.jclassValue) BasketRequestHelper%)
(JR.registerType "BasketRequestHelper" BasketRequestHelper%)

(JR.registerClass! BasketRequestHelper% TagHelper% #f)

(define (BasketRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_MAX this 200)
    (let ([_storeName JR.null])
      (let/ec jreturn
        (JR.set-field! f_propertiesHashMap this _propertiesHashMap)
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (set! _storeName (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (if (not (JR.null? _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName)))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFront.jnew_0))))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _propertiesHashMap _pageContext))
        (JR.send this jm_getFormData_0))))
(define (BasketRequestHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new BasketRequestHelper% [jclass "BasketRequestHelper"]))
  (BasketRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



