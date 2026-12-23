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
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/OrderData.rkt" (OrderData.jstatic_ID)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_STATUS)])
(lazy-require ["../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_GROUP)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityFactory.rkt" (OrderItemsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define OrderItemsRequestHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderItemsRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_request JR.null])
    (field [f_id JR.null])
    (field [f_groupId JR.null])
    (field [f_status JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_ID)))
        (JR.set-field! f_groupId this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingMethodData.jstatic_GROUP)))
        (JR.set-field! f_status this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_STATUS))))))
    (define/public (jm_setOrderStatus_1 _newStatus)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view order table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setOrderStatus(newStatus)" _e)))
            (jreturn _error)))])
            (when (JR.null? _newStatus)
                (begin
                (set! _newStatus (JR.get-field f_status this))))
            (set! _success (JR.concat "Status successfully set to: " _newStatus))
            (JR.send (OrderItemsEntityFactory.jm_getInstance_0) jm_setStatus_3 (JR.get-field f_id this) (JR.get-field f_groupId this) _newStatus)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "setOrderStatus(newStatus)")))
            (jreturn _success)))))
    (define/public (jm_setOrderStatus_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to view order table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setOrderStatus(newStatus)" _e)))
            (jreturn _error)))])
            (set! _success (JR.concat "Status successfully set to: " (JR.get-field f_status this)))
            (JR.send (OrderItemsEntityFactory.jm_getInstance_0) jm_setStatus_3 (JR.get-field f_id this) (JR.get-field f_groupId this) (JR.get-field f_status this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "setOrderStatus(newStatus)")))
            (jreturn _success)))))))
(define (OrderItemsRequestHelper.jclassValue) OrderItemsRequestHelper%)
(JR.registerType "OrderItemsRequestHelper" OrderItemsRequestHelper%)

(JR.registerClass! OrderItemsRequestHelper% TagHelper% #f)

(define (OrderItemsRequestHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (OrderItemsRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new OrderItemsRequestHelper% [jclass "OrderItemsRequestHelper"]))
  (OrderItemsRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



