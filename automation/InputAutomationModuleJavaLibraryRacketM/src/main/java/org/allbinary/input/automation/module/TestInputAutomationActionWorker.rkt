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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/Set.rkt"
  "../../../../../java/lang/Thread.rkt"
  "./AbstractInputAutomationWorker.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AbstractInputAutomationWorker.rkt"))

(define TestInputAutomationActionWorker%
  (class AbstractInputAutomationWorker%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.TestInputAutomationActionWorker")
    (field [f_sleep 0])
    (define/public (jm_processBetweenWorkers_0)
    (let ()
      (let/ec jreturn
        (Thread.jm_sleep_1 2000))))
    (define/override (jm_process_0)
    (let ([_hashtable JR.null][_set JR.null][_inputTypeNameArray JR.null][_size JR.null][_inputTypeNameString JR.null][_robot JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (set! _hashtable (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_0))
        (set! _set (JR.send _hashtable jm_keySet_0))
        (set! _inputTypeNameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _inputTypeNameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _inputTypeNameString (vector-ref _inputTypeNameArray _index))
            (set! _robot (JR.send _hashtable jm_get_1 _inputTypeNameString))
            (when (> (JR.get-field f_sleep this) 0)
                (begin
                (Thread.jm_sleep_1 (JR.get-field f_sleep this)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (TestInputAutomationActionWorker.jclassValue) TestInputAutomationActionWorker%)
(JR.registerType "TestInputAutomationActionWorker" TestInputAutomationActionWorker%)

(JR.registerClass! TestInputAutomationActionWorker% AbstractInputAutomationWorker% #f)

(define (TestInputAutomationActionWorker.jinit_4 this _sleep _inputAutomationActionInterface _imageComparatorConstraintsInterface _motionRectangleConstraintsInterface)
  (AbstractInputAutomationWorker.jinit_1 this _inputAutomationActionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BasicTestAttackWorder" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_sleep this _sleep))))
(define (TestInputAutomationActionWorker.jnew_4 _sleep _inputAutomationActionInterface _imageComparatorConstraintsInterface _motionRectangleConstraintsInterface)
  (JR.clinitChain AbstractInputAutomationWorker%)
  (define this (new TestInputAutomationActionWorker% [jclass "TestInputAutomationActionWorker"]))
  (TestInputAutomationActionWorker.jinit_4 this _sleep _inputAutomationActionInterface _imageComparatorConstraintsInterface _motionRectangleConstraintsInterface)
  this)



