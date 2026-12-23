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
;; package org.allbinary.business.user.commerce.inventory.order

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity.rkt" (OrderHistoryEntity.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

;Retrieves a single order for a user
(define OrderHistoryFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory")
    (field [f_logUtil JR.null])))
(define (OrderHistoryFactory.jclassValue) OrderHistoryFactory%)
(JR.registerType "OrderHistoryFactory" OrderHistoryFactory%)

(define (OrderHistoryFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (OrderHistoryFactory.jnew_0)
  (define this (new OrderHistoryFactory% [jclass "OrderHistoryFactory"]))
  (OrderHistoryFactory.jinit_0 this)
  this)

(define (OrderHistoryFactory.jm_getInstance_1 _id)
    (let ([_logUtil JR.null][_orderHistoryEntityInterface JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "OrderHistoryFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (set! _orderHistoryEntityInterface (OrderHistoryEntity.jnew_0))
            (jreturn (JR.send _orderHistoryEntityInterface jm_getOrder_1 _id))))))



