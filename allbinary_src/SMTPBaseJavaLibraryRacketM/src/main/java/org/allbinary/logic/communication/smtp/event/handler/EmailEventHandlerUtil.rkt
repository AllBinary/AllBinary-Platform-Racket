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
;; package org.allbinary.logic.communication.smtp.event.handler

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/smtp/event/modules/log/LogUserEmailEventListenerModule.rkt" (LogUserEmailEventListenerModule.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./UserEmailEventHandler.rkt" (UserEmailEventHandler.jnew_0)])
(provide (all-defined-out))

(define EmailEventHandlerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_getEventHandler_3 _abeClientInformation _userEmailEventNameData _userVector)
    (let ([_stringBuffer JR.null][_userEmailEventHandler JR.null][_size JR.null][_userInterface JR.null][_vector JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Returning UserEmailEventHandler for ")
            (JR.send _stringBuffer jm_appendint_1 (JR.send _userVector jm_size_0))
            (JR.send _stringBuffer jm_append_1 " users.")
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "getEventHandler")))
        (set! _userEmailEventHandler (UserEmailEventHandler.jnew_0))
        (JR.send _userEmailEventHandler jm_addListener_1 (LogUserEmailEventListenerModule.jnew_0))
        (set! _size (JR.send _userVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _userInterface (JR.send _userVector jm_get_1 _index))
            (set! _vector (EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3 _abeClientInformation _userEmailEventNameData _userInterface))
            (JR.send _userEmailEventHandler jm_addListener_1 _vector))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _userEmailEventHandler))))))
(define (EmailEventHandlerUtil.jclassValue) EmailEventHandlerUtil%)
(JR.registerType "EmailEventHandlerUtil" EmailEventHandlerUtil%)

(define EmailEventHandlerUtil.jcell_instance 'jnone)
(define (EmailEventHandlerUtil.jstatic_instance)
  (when (eq? EmailEventHandlerUtil.jcell_instance 'jnone) (set! EmailEventHandlerUtil.jcell_instance (EmailEventHandlerUtil.jnew_0)))
  EmailEventHandlerUtil.jcell_instance)
(define (EmailEventHandlerUtil.jsetstatic_instance value) (set! EmailEventHandlerUtil.jcell_instance value))

(define (EmailEventHandlerUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (EmailEventHandlerUtil.jnew_0)
  (define this (new EmailEventHandlerUtil% [jclass "EmailEventHandlerUtil"]))
  (EmailEventHandlerUtil.jinit_0 this)
  this)

(define (EmailEventHandlerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (EmailEventHandlerUtil.jstatic_instance)))))

(define (EmailEventHandlerUtil.jm_getUserEmailEventListenerVector_3 _abeClientInformation _userEmailEventNameData _userInterface)
    (let ([_userConfigurationInterface JR.null][_userEmailConfigurationInterface JR.null][_userEmailEventsConfigurationInterface JR.null][_userEmailEventListenerInterface JR.null][_vector JR.null])
      (let/ec jreturn
        (set! _userConfigurationInterface (JR.send _userInterface jm_getUserConfigurationInterface_0))
        (set! _userEmailConfigurationInterface (JR.send _userConfigurationInterface jm_getUserEmailConfigurationInterface_0))
        (set! _userEmailEventsConfigurationInterface (JR.send _userEmailConfigurationInterface jm_getUserEmailEventsConfigurationInterface_0))
        (set! _userEmailEventListenerInterface (JR.send _userEmailEventsConfigurationInterface jm_getEventListener_3 _abeClientInformation _userEmailEventNameData _userInterface))
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 _userEmailEventListenerInterface)
        (jreturn _vector))))



