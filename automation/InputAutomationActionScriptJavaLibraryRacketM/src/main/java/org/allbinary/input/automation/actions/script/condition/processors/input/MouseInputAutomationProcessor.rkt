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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define MouseInputAutomationProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor")))
(define (MouseInputAutomationProcessor.jclassValue) MouseInputAutomationProcessor%)
(JR.registerType "MouseInputAutomationProcessor" MouseInputAutomationProcessor%)

(define (MouseInputAutomationProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MouseInputAutomationProcessor.jnew_0)
  (define this (new MouseInputAutomationProcessor% [jclass "MouseInputAutomationProcessor"]))
  (MouseInputAutomationProcessor.jinit_0 this)
  this)

(define (MouseInputAutomationProcessor.jm_process_1 _mouseActionScriptInputInterface)
    (let ([_logUtil JR.null][_commonStrings JR.null][_inputRobotInterface JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Start - Processing Mouse Input at: ") jm_append_1 (JR.toString (JR.send _mouseActionScriptInputInterface jm_getPoint_0))) jm_append_1 " clicks: ") jm_appendint_1 (JR.send _mouseActionScriptInputInterface jm_getButtonClicks_0)) jm_toString_0) "MouseInputAutomationProcessor" (JR.get-field f_PROCESS _commonStrings))
        (set! _inputRobotInterface (JR.send _mouseActionScriptInputInterface jm_getInputRobotInterface_0))
        (when (and (not (eq? (JR.get-field f_x (JR.send _mouseActionScriptInputInterface jm_getPoint_0)) (JR.i32 (- 1)))) (not (eq? (JR.get-field f_y (JR.send _mouseActionScriptInputInterface jm_getPoint_0)) (JR.i32 (- 1)))))
            (begin
            (JR.send _inputRobotInterface jm_mouseMove_1 (JR.send _mouseActionScriptInputInterface jm_getPoint_0))))
        (Thread.jm_sleep_1 (JR.send _mouseActionScriptInputInterface jm_getTime_0))
        (when (not (= (JR.send _mouseActionScriptInputInterface jm_getButtonClicks_0) 0))
            (begin
            (JR.send _inputRobotInterface jm_mousePress_1 (JR.send _mouseActionScriptInputInterface jm_getButtonClicks_0))
            (Thread.jm_sleep_1 (JR.send _mouseActionScriptInputInterface jm_getTime_0))
            (JR.send _inputRobotInterface jm_mouseRelease_1 (JR.send _mouseActionScriptInputInterface jm_getButtonClicks_0))))
        (Thread.jm_sleep_1 (JR.send _mouseActionScriptInputInterface jm_getTime_0)))))



