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
  "../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_PASSWORD UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/business/user/role/BasicUserRoleData.rkt" (BasicUserRoleData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_WEBAPPPATH)])
(lazy-require ["./WeblisketSessionData.rkt" (WeblisketSessionData.jstatic_ATTEMPTS WeblisketSessionData.jstatic_AUTHENTICATED WeblisketSessionData.jstatic_TIMEOUT)])
(provide (all-defined-out))

(define BasicWeblisketSession%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession")
    (field [f_session JR.null])
    (field [f_pageContext JR.null])
    (define/public (jm_setRole_1 _aRole)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (JR.toString (BasicUserRoleData.jstatic_NAME)) _aRole))))
    (define/public (jm_getRole_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getAttribute_1 (JR.toString (BasicUserRoleData.jstatic_NAME)))))))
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
    (define/public (jm_setAuthenticated_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_setAttribute_2 (WeblisketSessionData.jstatic_AUTHENTICATED) (JR.get-field f_FALSE_STRING (BooleanFactory.jm_getInstance_0))))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_AUTHENTICATED))
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (WeblisketSessionData.jstatic_TIMEOUT))
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (JR.toString (BasicUserRoleData.jstatic_NAME)))
        (JR.send (JR.get-field f_session this) jm_removeAttribute_1 (UserData.jstatic_USERNAME)))))
    (define/public (jm_getCreationTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_session this) jm_getCreationTime_0)))))
    (define/public (jm_getLastAccessedTime_0)
    (let ([_lastAccessedTime JR.null])
      (let/ec jreturn
        (set! _lastAccessedTime (JR.send (JR.get-field f_session this) jm_getLastAccessedTime_0))
        (jreturn _lastAccessedTime))))))
(define (BasicWeblisketSession.jclassValue) BasicWeblisketSession%)
(JR.registerType "BasicWeblisketSession" BasicWeblisketSession%)

(define (BasicWeblisketSession.jinit_1 this _pageContext)
    
    
    (let ([_request JR.null])
      (let/ec jreturn
        (JR.set-field! f_pageContext this _pageContext)
        (set! _request (JR.send _pageContext jm_getRequest_0))
        (JR.set-field! f_session this (JR.send _request jm_getSession_1 #t)))))
(define (BasicWeblisketSession.jnew_1 _pageContext)
  (define this (new BasicWeblisketSession% [jclass "BasicWeblisketSession"]))
  (BasicWeblisketSession.jinit_1 this _pageContext)
  this)



