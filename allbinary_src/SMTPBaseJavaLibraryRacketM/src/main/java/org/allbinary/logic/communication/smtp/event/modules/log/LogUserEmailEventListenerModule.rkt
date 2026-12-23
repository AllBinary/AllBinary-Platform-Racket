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
;; package org.allbinary.logic.communication.smtp.event.modules.log

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface.rkt"))

(define LogUserEmailEventListenerModule%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule")
    (field [f_logUtil JR.null])
    (define/public (jm_onEmailSendRequest_1 _userEmailInfoEvent)
    (let ([_message JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _message (JR.concat "Logging EmailEvent - Temporary Listener for debugging.\n\n" (JR.send _userEmailInfoEvent jm_toString_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _message this "onEmailSendRequest"))))))))
(define (LogUserEmailEventListenerModule.jclassValue) LogUserEmailEventListenerModule%)
(JR.registerType "LogUserEmailEventListenerModule" LogUserEmailEventListenerModule%)

(define (LogUserEmailEventListenerModule.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (LogUserEmailEventListenerModule.jnew_0)
  (define this (new LogUserEmailEventListenerModule% [jclass "LogUserEmailEventListenerModule"]))
  (LogUserEmailEventListenerModule.jinit_0 this)
  this)



