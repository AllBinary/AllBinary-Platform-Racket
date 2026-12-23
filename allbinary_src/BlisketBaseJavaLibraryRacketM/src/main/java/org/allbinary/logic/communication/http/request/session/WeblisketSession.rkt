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
;; package org.allbinary.logic.communication.http.request.session

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "./WeblisketSessionInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_PASSWORD UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/inventory/basket/Basket.rkt" (Basket.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/inventory/order/Order.rkt" (Order.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/business/user/role/UserRoleB.rkt" (UserRoleB.jm_getRole_1)])
(lazy-require ["../../../../../../../org/allbinary/business/user/role/UserRoleData.rkt" (UserRoleData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_WEBAPPPATH)])
(lazy-require ["./WeblisketSessionData.rkt" (WeblisketSessionData.jstatic_ATTEMPTS WeblisketSessionData.jstatic_AUTHENTICATED WeblisketSessionData.jstatic_TIMEOUT)])
(provide (all-defined-out))
(provide (all-from-out "./WeblisketSessionInterface.rkt"))

(define WeblisketSession%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.session.WeblisketSession")
    (field [f_session JR.null])
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getId_0)))))
    (define/public (jm_setPassword_1 _password)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (UserData.jstatic_PASSWORD) _password))))
    (define/public (jm_setUserName_1 _userName)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (UserData.jstatic_USERNAME) _userName))))
    (define/public (jm_setPaymentMethod_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (JR.toString (PaymentGatewayData.jstatic_NAME)) _value))))
    (define/public (jm_setAuthenticated_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (WeblisketSessionData.jstatic_AUTHENTICATED) (JR.get-field f_TRUE_STRING (BooleanFactory.jm_getInstance_0))))))
    (define/public (jm_setRole_1 _aRole)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (JR.toString (UserRoleData.jstatic_NAME)) _aRole))))
    (define/public (jm_setAttempts_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (WeblisketSessionData.jstatic_ATTEMPTS) _value))))
    (define/public (jm_setTimeout_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (WeblisketSessionData.jstatic_TIMEOUT) _value))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _value))))
    (define/public (jm_getWebAppPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (GLOBALS2.jstatic_WEBAPPPATH))))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (UserData.jstatic_USERNAME))))))
    (define/public (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (UserData.jstatic_PASSWORD))))))
    (define/public (jm_getPaymentMethod_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (JR.toString (PaymentGatewayData.jstatic_NAME)))))))
    (define/public (jm_getAuthentication_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (WeblisketSessionData.jstatic_AUTHENTICATED))))))
    (define/public (jm_getAttempts_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (WeblisketSessionData.jstatic_ATTEMPTS))))))
    (define/public (jm_getTimeout_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (WeblisketSessionData.jstatic_TIMEOUT))))))
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)))))))
    (define/public (jm_getRole_0)
    (let ([_userRole JR.null])
      (let/ec jreturn
        (set! _userRole (JR.send (JR.get-field f_session this) jm_getAttribute_1 (JR.toString (UserRoleData.jstatic_NAME))))
        (if (not (JR.null? _userRole))
            (begin
            (jreturn (UserRoleB.jm_getRole_1 (JR.send (JR.send _userRole jm_getBasicUserRole_0) jm_getRole_0))))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_getOrder_0)
    (let ([_storeFrontInterface JR.null][_basketName JR.null][_orderInterface JR.null])
      (let/ec jreturn
        (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send this jm_getStoreName_0)))
        (set! _basketName (JR.send _storeFrontInterface jm_getBasketName_0))
        (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _basketName))
            (begin
            (set! _orderInterface (JR.send (JR.get-field f_session this) jm_getAttribute_1 _basketName))
            (when (JR.null? _orderInterface)
                (begin
                (set! _orderInterface (Order.jnew_1 (Basket.jnew_0)))))
            (JR.send (JR.get-field f_session this) jm_setAttribute_2 _basketName _orderInterface)
            (jreturn _orderInterface))
            (begin
            (raise (JR.newException "Exception" "Basket Name Not Found")))))))
    (define/public (jm_setAuthenticated_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (WeblisketSessionData.jstatic_AUTHENTICATED) (JR.get-field f_FALSE_STRING (BooleanFactory.jm_getInstance_0))))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_AUTHENTICATED))
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_TIMEOUT))
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (JR.toString (UserRoleData.jstatic_NAME)))
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (UserData.jstatic_USERNAME)))))
    (define/public (jm_getCreationTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getCreationTime_0)))))
    (define/public (jm_getLastAccessedTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getLastAccessedTime_0)))))
    (define/public (jm_removeBasket_0)
    (let ([_storeFrontInterface JR.null][_basketName JR.null])
      (let/ec jreturn
        (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send this jm_getStoreName_0)))
        (set! _basketName (JR.send _storeFrontInterface jm_getBasketName_0))
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _basketName))
            (begin
            (JR.send (JR.get-field f_session this) jm_removeAttribute_1 _basketName))))))))
(define (WeblisketSession.jclassValue) WeblisketSession%)
(JR.registerType "WeblisketSession" WeblisketSession%)

(define (WeblisketSession.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap") (JR.namedInstance? jp2 "PageContext"))
         ((lambda (_hashMap _pageContext)
  (WeblisketSession.jinit_2 this _hashMap (JR.send _pageContext jm_getRequest_0))
    (let ()
      (let/ec jreturn
        (void)))) jp1 jp2)]
        [else
         ((lambda (_hashMap _httpServletRequest)
    
    (let ([_propertiesHashMap JR.null][_request JR.null])
      (let/ec jreturn
        (set! _propertiesHashMap _hashMap)
        (set! _request _httpServletRequest)
        (JR.set-field! f_session this (JR.send _request jm_getSession_1 #t))
        (when (JR.null? (JR.send this jm_getStoreName_0))
            (begin
            (JR.send this jm_setStoreName_1 (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))))))) jp1 jp2)]))

(define (WeblisketSession.jnew_2 jp1 jp2)
  (define this (new WeblisketSession% [jclass "WeblisketSession"]))
  (WeblisketSession.jinit_2 this jp1 jp2)
  this)



