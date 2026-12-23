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
  "../../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))

(define KeyboardInputAutomationProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor")))
(define (KeyboardInputAutomationProcessor.jclassValue) KeyboardInputAutomationProcessor%)
(JR.registerType "KeyboardInputAutomationProcessor" KeyboardInputAutomationProcessor%)

(define (KeyboardInputAutomationProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (KeyboardInputAutomationProcessor.jnew_0)
  (define this (new KeyboardInputAutomationProcessor% [jclass "KeyboardInputAutomationProcessor"]))
  (KeyboardInputAutomationProcessor.jinit_0 this)
  this)

(define (KeyboardInputAutomationProcessor.jm_process_1 _keyActionScriptInputInterface)
    (let ([_logUtil JR.null][_commonStrings JR.null][_inputRobotInterface JR.null][_integer JR.null][_timeHelper JR.null][_toLong JR.null][_index JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) (JR.send _keyActionScriptInputInterface jm_toString_0)) "KeyInputAutomationProcessor" (JR.get-field f_PROCESS _commonStrings))
        (set! _inputRobotInterface (JR.send _keyActionScriptInputInterface jm_getInputRobotInterface_0))
        (set! _integer (JR.send _keyActionScriptInputInterface jm_getKeyArray_0))
        (if (= (JR.send _keyActionScriptInputInterface jm_getDelayBetweenKeys_0) 0)
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send _keyActionScriptInputInterface jm_getKeyArray_0)))
                    (let/ec jcontinue
                (when (JR.send _keyActionScriptInputInterface jm_isPress_0)
                    (begin
                    (JR.send _inputRobotInterface jm_keyPress_1 (vector-ref _integer _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (Thread.jm_sleep_1 (JR.send _keyActionScriptInputInterface jm_getTime_0))
            (begin
                (set! _index (JR.i32 (- (JR.length (JR.send _keyActionScriptInputInterface jm_getKeyArray_0)) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (when (JR.send _keyActionScriptInputInterface jm_isRelease_0)
                    (begin
                    (JR.send _inputRobotInterface jm_keyRelease_1 (vector-ref _integer _index)))))
                    (set! _index (JR.i32 (- _index 1))) (jloop))))))
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send _keyActionScriptInputInterface jm_getKeyArray_0)))
                    (let/ec jcontinue
                (when (JR.send _keyActionScriptInputInterface jm_isPress_0)
                    (begin
                    (JR.send _inputRobotInterface jm_keyPress_1 (vector-ref _integer _index))))
                (Thread.jm_sleep_1 (JR.send _keyActionScriptInputInterface jm_getTime_0))
                (when (JR.send _keyActionScriptInputInterface jm_isRelease_0)
                    (begin
                    (JR.send _inputRobotInterface jm_keyRelease_1 (vector-ref _integer _index))))
                (set! _timeHelper (TimeDelayHelper.jnew_1 (JR.send _keyActionScriptInputInterface jm_getDelayBetweenKeys_0)))
                (set! _toLong 0)
                (let/ec jbreak (let jloop () (when (or (not (JR.send _timeHelper jm_isTimeTNT_0)) (> _toLong 6000))
                        (let/ec jcontinue
                    (set! _toLong (JR.i32 (+ _toLong 1)))
                    (Thread.jm_sleep_1 50)) (jloop)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))



