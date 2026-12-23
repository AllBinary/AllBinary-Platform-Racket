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
;; package org.allbinary.logic.communication.smtp.configuration.user.event

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "./UserEmailEventConfigurationInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./UserEmailEventConfigurationData.rkt" (UserEmailEventConfigurationData.jstatic_NAME UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH)])
(provide (all-defined-out))
(provide (all-from-out "./UserEmailEventConfigurationInterface.rkt"))

(define UserEmailEventConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_eventListenerClassPath JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_getEventListenerClassPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_eventListenerClassPath this)))))
    (define/public (jm_setEventListenerClassPath_1 _eventListenerClassPath)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_eventListenerClassPath this _eventListenerClassPath))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.concat (JR.concat (JR.concat "\nUser Email Event Log Info:" "\nName: ") (JR.send this jm_getName_0)) "\nEventListenerClassPath: ") (JR.str (JR.send this jm_getEventListenerClassPath_0)))))))))
(define (UserEmailEventConfiguration.jclassValue) UserEmailEventConfiguration%)
(JR.registerType "UserEmailEventConfiguration" UserEmailEventConfiguration%)

(define (UserEmailEventConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (JR.send this jm_setEventListenerClassPath_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "New" this " Constructor"))))))
(define (UserEmailEventConfiguration.jnew_0)
  (define this (new UserEmailEventConfiguration% [jclass "UserEmailEventConfiguration"]))
  (UserEmailEventConfiguration.jinit_0 this)
  this)

(define (UserEmailEventConfiguration.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 (JR.send _hashMap jm_get_1 (UserEmailEventConfigurationData.jstatic_NAME)))
        (JR.send this jm_setEventListenerClassPath_1 (JR.send _hashMap jm_get_1 (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Log: " (JR.str (JR.send this jm_log_0))) this " Constructor"))))))
(define (UserEmailEventConfiguration.jnew_1 _hashMap)
  (define this (new UserEmailEventConfiguration% [jclass "UserEmailEventConfiguration"]))
  (UserEmailEventConfiguration.jinit_1 this _hashMap)
  this)



