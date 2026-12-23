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
;; package views.generic.order

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/basket/Basket.rkt" (Basket.jnew_0)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/order/Order.rkt" (Order.jnew_1)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/order/OrderData.rkt" (OrderData.jstatic_ID)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define OrderView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.order.OrderView")
    (field [f_request JR.null])
    (field [f_order JR.null])
    (field [f_orderHistory JR.null])
    (field [f_basketReview JR.null])
    (define/public (jm_getFormData_0)
    (let ([_id JR.null])
      (let/ec jreturn
        (set! _id (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_ID)))
        (when (JR.null? _id)
            (begin
            (set! _id (JR.send (JR.send (JR.send this jm_getWeblisketSession_0) jm_getOrder_0) jm_getId_0))))
        (JR.set-field! f_order this (Order.jnew_1 (Basket.jnew_0)))
        (JR.send (JR.get-field f_order this) jm_setId_1 _id))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_orderHistoryNode JR.null][_node JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (jreturn JR.null)))])
            (set! _orderHistoryNode (JR.send (JR.get-field f_orderHistory this) jm_toXmlNode_1 _document))
            (set! _node (JR.send _document jm_createElement_1 (JR.send (JR.get-field f_orderHistory this) jm_getPaymentMethod_0)))
            (JR.send _orderHistoryNode jm_appendChild_1 (JR.send (JR.get-field f_basketReview this) jm_toXmlNode_1 _document))
            (JR.send _node jm_appendChild_1 _orderHistoryNode)
            (jreturn _node)))))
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
(define (OrderView.jclassValue) OrderView%)
(JR.registerType "OrderView" OrderView%)

(JR.registerClass! OrderView% HttpStoreComponentView% #f)

(define (OrderView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (OrderView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new OrderView% [jclass "OrderView"]))
  (OrderView.jinit_1 this _transformInfoInterface)
  this)



