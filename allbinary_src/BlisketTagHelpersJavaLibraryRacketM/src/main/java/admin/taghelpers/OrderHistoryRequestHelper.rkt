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
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_STATUS OrderHistoryData.jstatic_PARTIALLYSHIPPED OrderHistoryData.jstatic_SHIPPED)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/status/OrderStatusEmail.rkt" (OrderStatusEmail.jnew_2)])
(lazy-require ["../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_GROUP)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.rkt" (OrderHistoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityFactory.rkt" (OrderItemsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define OrderHistoryRequestHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderHistoryRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_abeClientInformation JR.null])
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
    (define/public (jm_setOrderStatus_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set order status")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setOrderStatus()" _e)))
            (jreturn _error)))])
            (when (not (eq? (JR.compareTo (JR.get-field f_groupId this) (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0))) 0))
                (begin
                (if (JR.send (OrderItemsEntityFactory.jm_getInstance_0) jm_isEverythingShipped_1 (JR.get-field f_id this))
                    (begin
                    (JR.set-field! f_status this (OrderHistoryData.jstatic_SHIPPED)))
                    (begin
                    (JR.set-field! f_status this (OrderHistoryData.jstatic_PARTIALLYSHIPPED))))))
            (set! _success (JR.concat "Status successfully set to: " (JR.get-field f_status this)))
            (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_setStatus_2 (JR.get-field f_id this) (JR.get-field f_status this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Success" this "setOrderStatus()")))
            (jreturn _success)))))
    (define/public (jm_setOrderStatus_1 _newStatus)
    (let ([_success JR.null][_orderHistory JR.null][_error JR.null])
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
            (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_setStatus_2 (JR.get-field f_id this) _newStatus)
            (set! _orderHistory (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_getOrder_1 (JR.get-field f_id this)))
            (JR.send (OrderStatusEmail.jnew_2 (JR.get-field f_abeClientInformation this) _orderHistory) jm_process_0)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Success" this "setOrderStatus()")))
            (jreturn _success)))))))
(define (OrderHistoryRequestHelper.jclassValue) OrderHistoryRequestHelper%)
(JR.registerType "OrderHistoryRequestHelper" OrderHistoryRequestHelper%)

(JR.registerClass! OrderHistoryRequestHelper% TagHelper% #f)

(define (OrderHistoryRequestHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (OrderHistoryRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new OrderHistoryRequestHelper% [jclass "OrderHistoryRequestHelper"]))
  (OrderHistoryRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



