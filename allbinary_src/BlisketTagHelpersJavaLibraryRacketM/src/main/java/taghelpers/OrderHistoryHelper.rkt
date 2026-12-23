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
;; package taghelpers

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt"
  "../admin/taghelpers/TagHelper.rkt")
(lazy-require ["../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../org/allbinary/business/user/commerce/inventory/order/OrderData.rkt" (OrderData.jstatic_ID)])
(lazy-require ["../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_STATUS OrderHistoryData.jstatic_CANCELLED OrderHistoryData.jstatic_SHIPPED OrderHistoryData.jstatic_PREPROCESSING OrderHistoryData.jstatic_PARTIALLYSHIPPED OrderHistoryData.jstatic_PROCESSING)])
(lazy-require ["../org/allbinary/business/user/commerce/inventory/order/OrderHistoryFactory.rkt" (OrderHistoryFactory.jm_getInstance_1)])
(lazy-require ["../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_GROUP)])
(lazy-require ["../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.rkt" (OrderHistoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../admin/taghelpers/TagHelper.rkt"))

(define OrderHistoryHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.OrderHistoryHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_propertiesHashMap JR.null])
    (field [f_pageContext JR.null])
    (field [f_request JR.null])
    (field [f_streetAddress JR.null])
    (field [f_id JR.null])
    (field [f_groupId JR.null])
    (field [f_status JR.null])
    (field [f_newStatus JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_ID)))
        (JR.set-field! f_groupId this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingMethodData.jstatic_GROUP)))
        (when (JR.null? (JR.get-field f_newStatus this))
            (begin
            (JR.set-field! f_newStatus this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_STATUS))))))))
    (define/public (jm_setOrderStatus_0)
    (let ([_success JR.null][_orderReviewInterface JR.null][_status JR.null][_orderHistoryEntityInterface JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set order status")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setOrderStatus()" _e)))
            (jreturn (JR.concat (JR.concat (JR.concat (JR.concat _error "<br/>") "Exception: ") (JR.str _e)) "<br/>"))))])
            (set! _success (JR.concat "Status successfully set to: " (JR.get-field f_status this)))
            (set! _orderReviewInterface (OrderHistoryFactory.jm_getInstance_1 (JR.get-field f_id this)))
            (set! _status (JR.send _orderReviewInterface jm_getStatus_0))
            (if (eq? (JR.compareTo _status (OrderHistoryData.jstatic_CANCELLED)) 0)
                (begin
                (jreturn (JR.concat (JR.concat "Order " (JR.get-field f_id this)) " Already Cancelled<br/>")))
                (if (eq? (JR.compareTo _status (OrderHistoryData.jstatic_SHIPPED)) 0)
                (begin
                (jreturn (JR.concat (JR.concat "Order " (JR.get-field f_id this)) " Already Shipped. You can't cancel a shipped order.<br/>")))
                (if (eq? (JR.compareTo _status (OrderHistoryData.jstatic_PREPROCESSING)) 0)
                (begin
                (jreturn (JR.concat (JR.concat "Order " (JR.get-field f_id this)) " has been cancelled.<br/>")))
                (if (eq? (JR.compareTo _status (OrderHistoryData.jstatic_PARTIALLYSHIPPED)) 0)
                (begin
                (jreturn (JR.concat (JR.concat "Order " (JR.get-field f_id this)) " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>")))
                (when (eq? (JR.compareTo _status (OrderHistoryData.jstatic_PROCESSING)) 0)
                (begin
                (set! _orderHistoryEntityInterface (OrderHistoryEntityFactory.jm_getInstance_0))
                (JR.send _orderHistoryEntityInterface jm_setStatus_2 (JR.get-field f_id this) (JR.get-field f_newStatus this))
                (jreturn (JR.concat (JR.concat "Order " (JR.get-field f_id this)) " has been cancelled.<br/>"))))))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "setOrderStatus()")))
            (jreturn "Error Setting Order Status")))))))
(define (OrderHistoryHelper.jclassValue) OrderHistoryHelper%)
(JR.registerType "OrderHistoryHelper" OrderHistoryHelper%)

(JR.registerClass! OrderHistoryHelper% TagHelper% #f)

(define (OrderHistoryHelper.jinit_2 this _propertiesHashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    (let ([_storeName JR.null])
      (let/ec jreturn
        (JR.set-field! f_propertiesHashMap this _propertiesHashMap)
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (set! _storeName (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (JR.set-field! f_newStatus this (JR.send _propertiesHashMap jm_get_1 (OrderHistoryData.jstatic_STATUS)))
        (when (not (JR.null? _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName))))
        (JR.send this jm_getFormData_0))))
(define (OrderHistoryHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new OrderHistoryHelper% [jclass "OrderHistoryHelper"]))
  (OrderHistoryHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



