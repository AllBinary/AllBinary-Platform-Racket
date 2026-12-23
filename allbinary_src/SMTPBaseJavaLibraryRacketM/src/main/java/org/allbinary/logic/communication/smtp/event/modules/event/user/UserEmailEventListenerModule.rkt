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
;; package org.allbinary.logic.communication.smtp.event.modules.event.user

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/smtp/BasicEmail.rkt" (BasicEmail.jnew_2)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/smtp/queue/EmailQueueFactory.rkt" (EmailQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface.rkt"))

(define UserEmailEventListenerModule%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule")
    (field [f_logUtil JR.null])
    (field [f_userInterface JR.null])
    (define/public (jm_onEmailSendFailure_1 _emailEvent)
    (let ([_to JR.null][_email JR.null])
      (let/ec jreturn
        (set! _to (JR.send (JR.get-field f_userInterface this) jm_getSecondaryEmail_0))
        (set! _email (BasicEmail.jnew_2 (JR.send _emailEvent jm_getEmailInfo_0) _to))
        (JR.send (EmailQueueFactory.jm_getInstance_0) jm_offer_1 (JR.send _email jm_getEmail_0)))))
    (define/public (jm_onEmailSendRequest_1 _emailEvent)
    (let ([_to JR.null][_email JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Add Email To Que For Sending: " (JR.send _emailEvent jm_toString_0)) this "onEmailSendRequest")))
        (set! _to (JR.send (JR.get-field f_userInterface this) jm_getMainEmail_0))
        (set! _email (BasicEmail.jnew_2 (JR.send _emailEvent jm_getEmailInfo_0) _to))
        (JR.send (EmailQueueFactory.jm_getInstance_0) jm_offer_1 (JR.send _email jm_getEmail_0)))))))
(define (UserEmailEventListenerModule.jclassValue) UserEmailEventListenerModule%)
(JR.registerType "UserEmailEventListenerModule" UserEmailEventListenerModule%)

(define (UserEmailEventListenerModule.jinit_1 this _userInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userInterface this _userInterface))))
(define (UserEmailEventListenerModule.jnew_1 _userInterface)
  (define this (new UserEmailEventListenerModule% [jclass "UserEmailEventListenerModule"]))
  (UserEmailEventListenerModule.jinit_1 this _userInterface)
  this)



