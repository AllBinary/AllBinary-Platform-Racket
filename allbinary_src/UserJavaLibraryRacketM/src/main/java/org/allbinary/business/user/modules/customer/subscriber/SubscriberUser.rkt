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
;; package org.allbinary.business.user.modules.customer.subscriber

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/business/user/modules/User.rkt"
  "../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/user/subscription/Subscription.rkt" (Subscription.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/business/user/modules/User.rkt"))

(define SubscriberUser%
  (class User%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.customer.subscriber.SubscriberUser")
    (field [f_subscription JR.null])
    (define/override (jm_validateSession_1 _weblisketSession)
    (let ()
      (let/ec jreturn
        (super jm_validateSession_1 _weblisketSession)
        (JR.send this jm_updateSession_1 _weblisketSession))))
    (define/override (jm_updateSession_1 _weblisketSession)
    (let ()
      (let/ec jreturn
        (JR.send _weblisketSession jm_setStoreName_1 (JR.send this jm_getPermissions_0)))))
    (define/override (jm_isSessionValid_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_subscription this) jm_isSubscribed_0)))))))
(define (SubscriberUser.jclassValue) SubscriberUser%)
(JR.registerType "SubscriberUser" SubscriberUser%)

(JR.registerClass! SubscriberUser% User% #f)

(define (SubscriberUser.jinit_0 this)
  (User.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_subscription this (Subscription.jnew_0)))))
(define (SubscriberUser.jnew_0)
  (JR.clinitChain User%)
  (define this (new SubscriberUser% [jclass "SubscriberUser"]))
  (SubscriberUser.jinit_0 this)
  this)

(define (SubscriberUser.jinit_1 this _userHashMap)
  (User.jinit_1 this _userHashMap)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_subscription this (Subscription.jnew_0)))))
(define (SubscriberUser.jnew_1 _userHashMap)
  (JR.clinitChain User%)
  (define this (new SubscriberUser% [jclass "SubscriberUser"]))
  (SubscriberUser.jinit_1 this _userHashMap)
  this)



