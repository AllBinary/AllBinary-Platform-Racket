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
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./OrderView.rkt")
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryFactory.rkt" (OrderHistoryFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntity.rkt" (OrderItemsEntity.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./OrderView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define ValidationView%
  (class OrderView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.order.ValidationView")
    (define/public (jm_isValid_0)
    (let ([_valid JR.null][_orderItems JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (if (eq? (JR.send (JR.get-field f_order this) jm_isIdValid_0) #f)
                (begin
                (jreturn #f))
                (begin
                (JR.set-field! f_orderHistory this (OrderHistoryFactory.jm_getInstance_1 (JR.send (JR.get-field f_order this) jm_getId_0)))
                (when (or (JR.null? (JR.get-field f_orderHistory this)) (eq? (JR.send (JR.get-field f_orderHistory this) jm_isValid_0) #f))
                    (begin
                    (jreturn #f)))
                (set! _orderItems (OrderItemsEntity.jnew_0))
                (JR.set-field! f_basketReview this (JR.send _orderItems jm_getBasketReview_1 (JR.send (JR.get-field f_order this) jm_getId_0)))
                (when (or (JR.null? (JR.get-field f_basketReview this)) (eq? (JR.send (JR.get-field f_basketReview this) jm_isValid_0) #f))
                    (begin
                    (jreturn #f)))))
            (jreturn _valid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_orderItems JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (if (eq? (JR.send (JR.get-field f_order this) jm_isIdValid_0) #f)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_order this) jm_getIdValidationInfo_0)))
                (begin
                (JR.set-field! f_orderHistory this (OrderHistoryFactory.jm_getInstance_1 (JR.send (JR.get-field f_order this) jm_getId_0)))
                (when (or (JR.null? (JR.get-field f_orderHistory this)) (eq? (JR.send (JR.get-field f_orderHistory this) jm_isValid_0) #f))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Order History data error for: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_order this) jm_getId_0))
                    (JR.send _stringBuffer jm_append_1 "<br />")))
                (set! _orderItems (OrderItemsEntity.jnew_0))
                (JR.set-field! f_basketReview this (JR.send _orderItems jm_getBasketReview_1 (JR.send (JR.get-field f_order this) jm_getId_0)))
                (if (JR.null? (JR.get-field f_basketReview this))
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Order Items data error - does not exist for: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_order this) jm_getId_0))
                    (JR.send _stringBuffer jm_append_1 "<br />"))
                    (when (eq? (JR.send (JR.get-field f_basketReview this) jm_isValid_0) #f)
                    (begin
                    (JR.send _stringBuffer jm_append_1 "Order Items data error - not valid for: ")
                    (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_order this) jm_getId_0))
                    (JR.send _stringBuffer jm_append_1 "<br />"))))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (ValidationView.jclassValue) ValidationView%)
(JR.registerType "ValidationView" ValidationView%)

(JR.registerClass! ValidationView% OrderView% #f)

(define (ValidationView.jinit_1 this _transformInfoInterface)
  (OrderView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (ValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain OrderView%)
  (define this (new ValidationView% [jclass "ValidationView"]))
  (ValidationView.jinit_1 this _transformInfoInterface)
  this)



