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
;; package org.allbinary.logic.communication.smtp.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/EventListener.rkt")
(provide (all-defined-out))

(define UserEmailEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface")
    (define/public (jm_onEmailSendRequest_1 _userEmailInfoEvent)
      (raise (JR.newException "AbstractMethodError" "onEmailSendRequest")))))
(define (UserEmailEventListenerInterface.jclassValue) UserEmailEventListenerInterface%)
(JR.registerType "UserEmailEventListenerInterface" UserEmailEventListenerInterface%)

(define (UserEmailEventListenerInterface.jinit_0 this)
  (void))
(define (UserEmailEventListenerInterface.jnew_0)
  (define this (new UserEmailEventListenerInterface% [jclass "UserEmailEventListenerInterface"]))
  (UserEmailEventListenerInterface.jinit_0 this)
  this)



