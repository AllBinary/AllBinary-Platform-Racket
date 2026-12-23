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
;; package org.allbinary.business.user.commerce.inventory.order.status

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.rkt" (UserEmailEventNameData.jm_getInstance_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons.rkt" (AdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons.rkt" (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/event/handler/factory/UserEmailEventHandlerSingletons.rkt" (UserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/info/AdminEmailInfo.rkt" (AdminEmailInfo.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/info/EmailInfo.rkt" (EmailInfo.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/smtp/info/StoreEmailInfo.rkt" (StoreEmailInfo.jnew_3)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define OrderStatusEmail%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_orderHistory JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_user JR.null])
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_notifyStoreAdmin_0)
        (JR.send this jm_notifyUser_0))))
    (define/public (jm_notifyStoreAdmin_0)
    (let ([_adminEmailSubject JR.null][_adminEmailTextBody JR.null][_adminBasicEmailInfo JR.null][_storeAdminBasicEmailInfo JR.null][_storeAdminEmailInfo JR.null][_adminEmailInfo JR.null][_userEmailEventNameData JR.null][_adminUserEmailEventHandler JR.null][_storeAdminUserEmailEventHandler JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "emailAdmin" _e)))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Order Email" this "emailStoreAdmin")))
            (set! _adminEmailSubject (JR.concat (JR.concat "Order " (JR.send (JR.get-field f_orderHistory this) jm_getStatus_0)) " Attempt"))
            (set! _adminEmailTextBody (JR.concat (JR.concat (JR.concat "Order attempt: " (JR.send (JR.get-field f_orderHistory this) jm_getId_0)) " Preprocessing by: ") (JR.send (JR.get-field f_user this) jm_getUserName_0)))
            (set! _adminBasicEmailInfo (AdminEmailInfo.jnew_2 _adminEmailSubject _adminEmailTextBody))
            (set! _storeAdminBasicEmailInfo (StoreEmailInfo.jnew_3 (JR.get-field f_storeFrontInterface this) _adminEmailSubject _adminEmailTextBody))
            (set! _storeAdminEmailInfo (EmailInfo.jnew_1 _storeAdminBasicEmailInfo))
            (set! _adminEmailInfo (EmailInfo.jnew_1 _adminBasicEmailInfo))
            (set! _userEmailEventNameData (UserEmailEventNameData.jm_getInstance_1 (JR.send (JR.get-field f_orderHistory this) jm_getStatus_0)))
            (set! _adminUserEmailEventHandler (JR.send (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) _userEmailEventNameData))
            (set! _storeAdminUserEmailEventHandler (JR.send (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_3 _userEmailEventNameData (JR.get-field f_abeClientInformation this) (JR.get-field f_storeFrontInterface this)))
            (JR.send _storeAdminUserEmailEventHandler jm_receiveEmailInfo_2 _userEmailEventNameData _storeAdminEmailInfo)
            (JR.send _adminUserEmailEventHandler jm_receiveEmailInfo_2 _userEmailEventNameData _adminEmailInfo)))))
    (define/public (jm_notifyUser_0)
    (let ([_subject JR.null][_textBody JR.null][_basicEmailInfo JR.null][_emailInfo JR.null][_userEmailEventNameData JR.null][_userEmailEventHandler JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "notifyUser" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Email User" this "notifyUser()")))
            (set! _subject (JR.concat (JR.concat "Order " (JR.send (JR.get-field f_orderHistory this) jm_getStatus_0)) " Attempt"))
            (set! _textBody (JR.concat (JR.concat (JR.concat "Order attempt: " (JR.send (JR.get-field f_orderHistory this) jm_getId_0)) " Preprocessing by: ") (JR.send (JR.get-field f_user this) jm_getUserName_0)))
            (set! _basicEmailInfo (StoreEmailInfo.jnew_3 (JR.get-field f_storeFrontInterface this) _subject _textBody))
            (set! _emailInfo (EmailInfo.jnew_1 _basicEmailInfo))
            (set! _userEmailEventNameData (UserEmailEventNameData.jm_getInstance_1 (JR.send (JR.get-field f_orderHistory this) jm_getStatus_0)))
            (set! _userEmailEventHandler (JR.send (UserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) _userEmailEventNameData (JR.get-field f_user this)))
            (JR.send _userEmailEventHandler jm_receiveEmailInfo_2 _userEmailEventNameData _emailInfo)))))))
(define (OrderStatusEmail.jclassValue) OrderStatusEmail%)
(JR.registerType "OrderStatusEmail" OrderStatusEmail%)

(define (OrderStatusEmail.jinit_2 this _abeClientInformation _orderHistory)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    (let ([_storeName JR.null])
      (let/ec jreturn
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_orderHistory this _orderHistory)
        (set! _storeName (JR.send _orderHistory jm_getStoreName_0))
        (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName))
        (JR.set-field! f_user this (JR.send (UserEntityFactory.jm_getInstance_0) jm_getUser_1 (JR.send _orderHistory jm_getUserName_0))))))
(define (OrderStatusEmail.jnew_2 _abeClientInformation _orderHistory)
  (define this (new OrderStatusEmail% [jclass "OrderStatusEmail"]))
  (OrderStatusEmail.jinit_2 this _abeClientInformation _orderHistory)
  this)



