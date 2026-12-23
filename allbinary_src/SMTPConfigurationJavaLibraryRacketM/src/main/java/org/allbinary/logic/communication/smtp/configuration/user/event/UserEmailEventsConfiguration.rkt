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
  "./UserEmailEventsConfigurationInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./UserEmailEventListenerFactory.rkt" (UserEmailEventListenerFactory.jm_getInstance_3)])
(provide (all-defined-out))
(provide (all-from-out "./UserEmailEventsConfigurationInterface.rkt"))

(define UserEmailEventsConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_emailEventHashMap JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_emailEventHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this " Constructor"))))))
    (define/public (jm_getEventConfigurationHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_emailEventHashMap this)))))
    (define/public (jm_addUserEmailEventConfiguration_1 _userEmailEventConfigurationInterface)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Adding: " (JR.send _userEmailEventConfigurationInterface jm_log_0)) this "addUserEmailEventConfiguration")))
        (JR.send (JR.get-field f_emailEventHashMap this) jm_put_2 (JR.send _userEmailEventConfigurationInterface jm_getName_0) _userEmailEventConfigurationInterface))))
    (define/public (jm_getEventListener_3 _abeClientInformation _userEmailEventNameData _userInterface)
    (let ([_userEmailEventConfigurationInterface JR.null])
      (let/ec jreturn
        (set! _userEmailEventConfigurationInterface (JR.send (JR.get-field f_emailEventHashMap this) jm_get_1 (JR.send _userEmailEventNameData jm_toString_0)))
        (jreturn (UserEmailEventListenerFactory.jm_getInstance_3 _abeClientInformation _userEmailEventConfigurationInterface _userInterface)))))))
(define (UserEmailEventsConfiguration.jclassValue) UserEmailEventsConfiguration%)
(JR.registerType "UserEmailEventsConfiguration" UserEmailEventsConfiguration%)

(define (UserEmailEventsConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_0))))
(define (UserEmailEventsConfiguration.jnew_0)
  (define this (new UserEmailEventsConfiguration% [jclass "UserEmailEventsConfiguration"]))
  (UserEmailEventsConfiguration.jinit_0 this)
  this)

(define (UserEmailEventsConfiguration.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_0))))
(define (UserEmailEventsConfiguration.jnew_1 _hashMap)
  (define this (new UserEmailEventsConfiguration% [jclass "UserEmailEventsConfiguration"]))
  (UserEmailEventsConfiguration.jinit_1 this _hashMap)
  this)



