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
;; package org.allbinary.logic.communication.smtp.configuration.user

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "./UserEmailConfigurationInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfiguration.rkt" (UserEmailEventsConfiguration.jnew_0 UserEmailEventsConfiguration.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./UserEmailConfigurationInterface.rkt"))

(define UserEmailConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_userEmailEventsConfigurationInterface JR.null])
    (define/public (jm_getUserEmailEventsConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userEmailEventsConfigurationInterface this)))))
    (define/public (jm_setUserEmailEventsConfigurationInterface_1 _userEmailEventsConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailEventsConfigurationInterface this _userEmailEventsConfigurationInterface))))))
(define (UserEmailConfiguration.jclassValue) UserEmailConfiguration%)
(JR.registerType "UserEmailConfiguration" UserEmailConfiguration%)

(define (UserEmailConfiguration.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.send this jm_setUserEmailEventsConfigurationInterface_1 (UserEmailEventsConfiguration.jnew_0)))))
(define (UserEmailConfiguration.jnew_0)
  (define this (new UserEmailConfiguration% [jclass "UserEmailConfiguration"]))
  (UserEmailConfiguration.jinit_0 this)
  this)

(define (UserEmailConfiguration.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.send this jm_setUserEmailEventsConfigurationInterface_1 (UserEmailEventsConfiguration.jnew_1 _hashMap)))))
(define (UserEmailConfiguration.jnew_1 _hashMap)
  (define this (new UserEmailConfiguration% [jclass "UserEmailConfiguration"]))
  (UserEmailConfiguration.jinit_1 this _hashMap)
  this)



