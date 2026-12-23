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
;; package views.admin.orderhistory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"
  "../../../java/lang/Boolean.rkt")
(lazy-require ["../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/order/OrderData.rkt" (OrderData.jstatic_ORDERS)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_PREPROCESSINGNAME OrderHistoryData.jstatic_PREPROCESSING OrderHistoryData.jstatic_PROCESSINGNAME OrderHistoryData.jstatic_PROCESSING OrderHistoryData.jstatic_CANCELLEDNAME OrderHistoryData.jstatic_CANCELLED OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME OrderHistoryData.jstatic_PARTIALLYSHIPPED OrderHistoryData.jstatic_SHIPPEDNAME OrderHistoryData.jstatic_SHIPPED)])
(lazy-require ["../../../org/allbinary/business/user/username/UserName.rkt" (UserName.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity.rkt" (OrderHistoryEntity.jnew_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_VIEWNAME GLOBALS2.jstatic_VIEW)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UserNameOrderHistoryView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.orderhistory.UserNameOrderHistoryView")
    (field [f_request JR.null])
    (field [f_userName JR.null])
    (field [f_shipped JR.null])
    (field [f_partiallyShipped JR.null])
    (field [f_processing JR.null])
    (field [f_preprocessing JR.null])
    (field [f_cancelled JR.null])
    (field [f_ON JR.null])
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
            (jreturn (super jm_view_0))))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_orderHistoryEntity JR.null][_orderReviewVector JR.null][_size JR.null][_orderHistory JR.null][_orderHistoryNode JR.null][_orderNode JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (jreturn JR.null)))])
            (set! _node (JR.send _document jm_createElement_1 (OrderData.jstatic_ORDERS)))
            (set! _orderHistoryEntity (OrderHistoryEntity.jnew_0))
            (set! _orderReviewVector (JR.send _orderHistoryEntity jm_getOrders_1 (JR.get-field f_userName this)))
            (set! _size (JR.send _orderReviewVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _orderHistory (JR.send _orderReviewVector jm_get_1 _index))
                (set! _orderHistoryNode (JR.send _orderHistory jm_toXmlNode_1 _document))
                (set! _orderNode (JR.send _document jm_createElement_1 (JR.send _orderHistory jm_getPaymentMethod_0)))
                (JR.send _node jm_appendChild_1 (JR.send _orderHistory jm_toXmlNode_1 _document)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Attempt to View a users order history" this "view")))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_PREPROCESSINGNAME) (OrderHistoryData.jstatic_PREPROCESSING)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_PROCESSINGNAME) (OrderHistoryData.jstatic_PROCESSING)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_CANCELLEDNAME) (OrderHistoryData.jstatic_CANCELLED)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME) (OrderHistoryData.jstatic_PARTIALLYSHIPPED)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_SHIPPEDNAME) (OrderHistoryData.jstatic_SHIPPED)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (GLOBALS2.jstatic_VIEWNAME) (GLOBALS2.jstatic_VIEW)))
            (jreturn _node)))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Started" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
        (when (eq? (JR.send (UserName.jm_getInstance_0) jm_isValid_1 (JR.get-field f_userName this)) #t)
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_userName this))
            (begin
            (jreturn "No User Name Specified<br />")))
        (when (eq? (JR.send (UserName.jm_getInstance_0) jm_isValid_1 (JR.get-field f_userName this)) #f)
            (begin
            (jreturn "Invalid User Name<br />")))
        (jreturn "Unknown Error<br />"))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (UserNameOrderHistoryView.jclassValue) UserNameOrderHistoryView%)
(JR.registerType "UserNameOrderHistoryView" UserNameOrderHistoryView%)

(JR.registerClass! UserNameOrderHistoryView% HttpStoreComponentView% #f)

(define (UserNameOrderHistoryView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_ON this "on")
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0))
        (JR.set-field! f_userName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (UserData.jstatic_USERNAME)))
        (JR.set-field! f_preprocessing this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_PREPROCESSINGNAME)))
        (JR.set-field! f_shipped this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_SHIPPEDNAME)))
        (JR.set-field! f_partiallyShipped this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME)))
        (JR.set-field! f_processing this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_PROCESSINGNAME)))
        (JR.set-field! f_cancelled this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_CANCELLEDNAME))))))
(define (UserNameOrderHistoryView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new UserNameOrderHistoryView% [jclass "UserNameOrderHistoryView"]))
  (UserNameOrderHistoryView.jinit_1 this _transformInfoInterface)
  this)



