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
  "../../../java/util/Calendar.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"
  "../../../java/lang/Long.rkt"
  "../../../java/lang/Boolean.rkt")
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/order/OrderData.rkt" (OrderData.jstatic_ORDERS)])
(lazy-require ["../../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_DATETYPE OrderHistoryData.jstatic_FROMYEAR OrderHistoryData.jstatic_FROMMONTH OrderHistoryData.jstatic_FROMDAY OrderHistoryData.jstatic_FROMHOUR OrderHistoryData.jstatic_TOYEAR OrderHistoryData.jstatic_TOMONTH OrderHistoryData.jstatic_TODAY OrderHistoryData.jstatic_TOHOUR OrderHistoryData.jstatic_PREPROCESSINGNAME OrderHistoryData.jstatic_PREPROCESSING OrderHistoryData.jstatic_PROCESSINGNAME OrderHistoryData.jstatic_PROCESSING OrderHistoryData.jstatic_CANCELLEDNAME OrderHistoryData.jstatic_CANCELLED OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME OrderHistoryData.jstatic_PARTIALLYSHIPPED OrderHistoryData.jstatic_SHIPPEDNAME OrderHistoryData.jstatic_SHIPPED OrderHistoryData.jstatic_TYPELONG OrderHistoryData.jstatic_TYPECAESAR)])
(lazy-require ["../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.rkt" (OrderHistoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_ADMINCOMMAND GLOBALS2.jstatic_VIEWNAME GLOBALS2.jstatic_VIEW)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/time/TimeUtil.rkt" (TimeUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define DateRangeOrderHistoryView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.orderhistory.DateRangeOrderHistoryView")
    (field [f_VIEWALLORDERS JR.null])
    (field [f_VIEWORDERSINLASTHOUR JR.null])
    (field [f_VIEWORDERSINLASTDAY JR.null])
    (field [f_VIEWORDERSINLASTWEEK JR.null])
    (field [f_VIEWORDERSINLAST30DAYS JR.null])
    (field [f_request JR.null])
    (field [f_shipped JR.null])
    (field [f_partiallyShipped JR.null])
    (field [f_processing JR.null])
    (field [f_preprocessing JR.null])
    (field [f_cancelled JR.null])
    (field [f_dateType JR.null])
    (field [f_toDate JR.null])
    (field [f_fromDate JR.null])
    (field [f_fromYear JR.null])
    (field [f_fromMonth JR.null])
    (field [f_fromDay JR.null])
    (field [f_fromHour JR.null])
    (field [f_toYear JR.null])
    (field [f_toMonth JR.null])
    (field [f_toDay JR.null])
    (field [f_toHour JR.null])
    (field [f_command JR.null])
    (field [f_ON JR.null])
    (field [f_MAXLEN 0])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dateType this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_DATETYPE)))
        (JR.set-field! f_preprocessing this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_PREPROCESSINGNAME)))
        (JR.set-field! f_shipped this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_SHIPPEDNAME)))
        (JR.set-field! f_partiallyShipped this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME)))
        (JR.set-field! f_processing this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_PROCESSINGNAME)))
        (JR.set-field! f_cancelled this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_CANCELLEDNAME)))
        (JR.set-field! f_fromYear this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_FROMYEAR)))
        (JR.set-field! f_fromMonth this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_FROMMONTH)))
        (JR.set-field! f_fromDay this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_FROMDAY)))
        (JR.set-field! f_fromHour this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_FROMHOUR)))
        (JR.set-field! f_toYear this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_TOYEAR)))
        (JR.set-field! f_toMonth this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_TOMONTH)))
        (JR.set-field! f_toDay this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_TODAY)))
        (JR.set-field! f_toHour this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_TOHOUR)))
        (JR.set-field! f_command this (JR.send (JR.get-field f_request this) jm_getParameter_1 (GLOBALS2.jstatic_ADMINCOMMAND))))))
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
    (let ([_stringBuffer JR.null][_node JR.null][_orderHistoryVector JR.null][_size JR.null][_orderHistory JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (jreturn JR.null)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Attempt to View orders in (fromDate=")
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_fromDate this))
                (JR.send _stringBuffer jm_append_1 ",toDate=")
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_toDate this))
                (JR.send _stringBuffer jm_append_1 ") and status")
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "view")))
            (set! _node (JR.send _document jm_createElement_1 (OrderData.jstatic_ORDERS)))
            (when (and (not (JR.null? (JR.get-field f_preprocessing this))) (eq? (JR.compareTo (JR.get-field f_preprocessing this) (JR.get-field f_ON this)) 0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Adding Preprocessing Orders" this "toXmlNode")))
                (set! _orderHistoryVector (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_getOrders_3 (OrderHistoryData.jstatic_PREPROCESSING) (JR.get-field f_fromDate this) (JR.get-field f_toDate this)))
                (set! _size (JR.send _orderHistoryVector jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _orderHistory (JR.send _orderHistoryVector jm_get_1 _index))
                    (JR.send _node jm_appendChild_1 (JR.send _orderHistory jm_toXmlNode_1 _document)))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (and (not (JR.null? (JR.get-field f_shipped this))) (eq? (JR.compareTo (JR.get-field f_shipped this) (JR.get-field f_ON this)) 0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Adding Shipped Orders" this "toXmlNode")))
                (set! _orderHistoryVector (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_getOrders_3 (OrderHistoryData.jstatic_SHIPPED) (JR.get-field f_fromDate this) (JR.get-field f_toDate this)))
                (set! _size (JR.send _orderHistoryVector jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _orderHistory (JR.send _orderHistoryVector jm_get_1 _index))
                    (JR.send _node jm_appendChild_1 (JR.send _orderHistory jm_toXmlNode_1 _document)))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (and (not (JR.null? (JR.get-field f_partiallyShipped this))) (eq? (JR.compareTo (JR.get-field f_partiallyShipped this) (JR.get-field f_ON this)) 0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Adding Partially Shipped Orders" this "toDomNode")))
                (set! _orderHistoryVector (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_getOrders_3 (OrderHistoryData.jstatic_PARTIALLYSHIPPED) (JR.get-field f_fromDate this) (JR.get-field f_toDate this)))
                (set! _size (JR.send _orderHistoryVector jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _orderHistory (JR.send _orderHistoryVector jm_get_1 _index))
                    (JR.send _node jm_appendChild_1 (JR.send _orderHistory jm_toXmlNode_1 _document)))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (and (not (JR.null? (JR.get-field f_processing this))) (eq? (JR.compareTo (JR.get-field f_processing this) (JR.get-field f_ON this)) 0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Adding Processing Orders" this "toXmlNode")))
                (set! _orderHistoryVector (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_getOrders_3 (OrderHistoryData.jstatic_PROCESSING) (JR.get-field f_fromDate this) (JR.get-field f_toDate this)))
                (set! _size (JR.send _orderHistoryVector jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _orderHistory (JR.send _orderHistoryVector jm_get_1 _index))
                    (JR.send _node jm_appendChild_1 (JR.send _orderHistory jm_toXmlNode_1 _document)))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (and (not (JR.null? (JR.get-field f_cancelled this))) (eq? (JR.compareTo (JR.get-field f_cancelled this) (JR.get-field f_ON this)) 0))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Adding Cancelled Orders" this "view")))
                (set! _orderHistoryVector (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_getOrders_3 (OrderHistoryData.jstatic_CANCELLED) (JR.get-field f_fromDate this) (JR.get-field f_toDate this)))
                (set! _size (JR.send _orderHistoryVector jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _orderHistory (JR.send _orderHistoryVector jm_get_1 _index))
                    (JR.send _node jm_appendChild_1 (JR.send _orderHistory jm_toXmlNode_1 _document)))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_PREPROCESSINGNAME) (OrderHistoryData.jstatic_PREPROCESSING)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_PROCESSINGNAME) (OrderHistoryData.jstatic_PROCESSING)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_CANCELLEDNAME) (OrderHistoryData.jstatic_CANCELLED)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME) (OrderHistoryData.jstatic_PARTIALLYSHIPPED)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (OrderHistoryData.jstatic_SHIPPEDNAME) (OrderHistoryData.jstatic_SHIPPED)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (GLOBALS2.jstatic_VIEWNAME) (GLOBALS2.jstatic_VIEW)))
            (jreturn _node)))))
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null][_calendar JR.null][_currentTime JR.null][_rangeDate JR.null][_thirtyDays JR.null][_oneWeek JR.null][_oneDay JR.null][_oneHour JR.null][_rangeDateLong JR.null][_time JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception in validation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _isValid #t)
            (when (or (JR.null? (JR.get-field f_dateType this)) (and (not (eq? (JR.compareTo (JR.get-field f_dateType this) (OrderHistoryData.jstatic_TYPELONG)) 0)) (not (eq? (JR.compareTo (JR.get-field f_dateType this) (OrderHistoryData.jstatic_TYPECAESAR)) 0))))
                (begin
                (set! _isValid #f)))
            (when (not (JR.null? (JR.get-field f_dateType this)))
                (begin
                (if (eq? (JR.compareTo (JR.get-field f_dateType this) (OrderHistoryData.jstatic_TYPELONG)) 0)
                    (begin
                    (set! _calendar (Calendar.jm_getInstance_0))
                    (set! _currentTime (JR.send _calendar jm_getTimeInMillis_0))
                    (set! _rangeDate (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
                    (if (eq? (JR.compareTo (JR.get-field f_command this) (JR.get-field f_VIEWORDERSINLASTHOUR this)) 0)
                        (begin
                        (set! _oneHour (JR.i64 (* (JR.i64 (* (JR.castIntegral 'LONG 60) 60)) 1000)))
                        (set! _rangeDate (JR.str _oneHour)))
                        (if (eq? (JR.compareTo (JR.get-field f_command this) (JR.get-field f_VIEWORDERSINLASTDAY this)) 0)
                        (begin
                        (set! _oneDay (JR.i64 (* (JR.i64 (* (JR.i64 (* (JR.castIntegral 'LONG 24) 60)) 60)) 1000)))
                        (set! _rangeDate (JR.str _oneDay)))
                        (if (eq? (JR.compareTo (JR.get-field f_command this) (JR.get-field f_VIEWORDERSINLASTWEEK this)) 0)
                        (begin
                        (set! _oneWeek (JR.i64 (* (JR.i64 (* (JR.i64 (* (JR.i64 (* (JR.castIntegral 'LONG 7) 24)) 60)) 60)) 1000)))
                        (set! _rangeDate (JR.str _oneWeek)))
                        (if (eq? (JR.compareTo (JR.get-field f_command this) (JR.get-field f_VIEWORDERSINLAST30DAYS this)) 0)
                        (begin
                        (set! _thirtyDays (JR.i64 (* (JR.i64 (* (JR.i64 (* (JR.i64 (* (JR.castIntegral 'LONG 30) 24)) 60)) 60)) 1000)))
                        (set! _rangeDate (JR.str _thirtyDays)))
                        (when (eq? (JR.compareTo (JR.get-field f_command this) (JR.get-field f_VIEWALLORDERS this)) 0)
                        (begin
                        (set! _rangeDate (JR.str _currentTime))))))))
                    (set! _rangeDateLong (JR.i64 (JR.toIntegral _rangeDate)))
                    (JR.set-field! f_fromDate this (JR.str (JR.i64 (- _currentTime _rangeDateLong))))
                    (set! _time (JR.copyString (JR.str _currentTime)))
                    (JR.set-field! f_toDate this _time))
                    (when (eq? (JR.compareTo (JR.get-field f_dateType this) (OrderHistoryData.jstatic_TYPECAESAR)) 0)
                    (begin
                    (set! _calendar (Calendar.jm_getInstance_0))
                    (JR.send (TimeUtil.jm_getInstance_0) jm_setCalendar_5 _calendar (JR.get-field f_fromYear this) (JR.get-field f_fromMonth this) (JR.get-field f_fromDay this) (JR.get-field f_fromHour this))
                    (JR.set-field! f_fromDate this (JR.str (JR.send _calendar jm_getTimeInMillis_0)))
                    (JR.send (TimeUtil.jm_getInstance_0) jm_setCalendar_5 _calendar (JR.get-field f_toYear this) (JR.get-field f_toMonth this) (JR.get-field f_toDay this) (JR.get-field f_toHour this))
                    (JR.set-field! f_toDate this (JR.str (JR.send _calendar jm_getTimeInMillis_0))))))
                (when (or (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_toDate this)) (> (string-length (JR.get-field f_toDate this)) (JR.get-field f_MAXLEN this)))
                    (begin
                    (set! _isValid #f)))
                (when (or (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_fromDate this)) (> (string-length (JR.get-field f_fromDate this)) (JR.get-field f_MAXLEN this)))
                    (begin
                    (set! _isValid #f)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Attempt to View orders in (fromDate=")
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_fromDate this))
                (JR.send _stringBuffer jm_append_1 ",toDate=")
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_toDate this))
                (JR.send _stringBuffer jm_append_1 ")")
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _isValid)))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ([_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (set! _result (StringMaker.jnew_0))
            (when (or (JR.null? (JR.get-field f_dateType this)) (and (not (eq? (JR.compareTo (JR.get-field f_dateType this) (OrderHistoryData.jstatic_TYPELONG)) 0)) (not (eq? (JR.compareTo (JR.get-field f_dateType this) (OrderHistoryData.jstatic_TYPECAESAR)) 0))))
                (begin
                (JR.send _result jm_append_1 "DATETYPE not recognized")))
            (when (or (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_toDate this)) (> (string-length (JR.get-field f_toDate this)) (JR.get-field f_MAXLEN this)))
                (begin
                (JR.send _result jm_append_1 "Invalid To Date")))
            (when (or (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_fromDate this)) (> (string-length (JR.get-field f_fromDate this)) (JR.get-field f_MAXLEN this)))
                (begin
                (JR.send _result jm_append_1 "Invalid From Date")))
            (jreturn (JR.send _result jm_toString_0))))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (DateRangeOrderHistoryView.jclassValue) DateRangeOrderHistoryView%)
(JR.registerType "DateRangeOrderHistoryView" DateRangeOrderHistoryView%)

(JR.registerClass! DateRangeOrderHistoryView% HttpStoreComponentView% #f)

(define (DateRangeOrderHistoryView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_VIEWALLORDERS this "View All")
    (set-field! f_VIEWORDERSINLASTHOUR this "Last Hour")
    (set-field! f_VIEWORDERSINLASTDAY this "Last Day")
    (set-field! f_VIEWORDERSINLASTWEEK this "Last Week")
    (set-field! f_VIEWORDERSINLAST30DAYS this "30 Days")
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_ON this "on")
    (set-field! f_MAXLEN this 15)
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (DateRangeOrderHistoryView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new DateRangeOrderHistoryView% [jclass "DateRangeOrderHistoryView"]))
  (DateRangeOrderHistoryView.jinit_1 this _transformInfoInterface)
  this)



