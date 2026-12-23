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
;; package org.allbinary.media.image.comparison.motion

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Rectangle.rkt"
  "../../../../../../java/awt/event/InputEvent.rkt"
  "../../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../../java/lang/Thread.rkt"
  "./MotionRectanglesResultsListener.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/automation/robot/TempInputRobotNames.rkt" (TempInputRobotNames.jstatic_DX_NAME)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./MotionRectanglesResultsListener.rkt"))

(define TestInputForMotionRectanglesResultsWorker%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_index 0])
    (field [f_running #f])
    (field [f_motionRectanglesVector JR.null])
    (define/public (jm_getMotionRectanglesVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionRectanglesVector this)))))
    (define/public (jm_onMotionRectanglesImageComparisonResultsEvent_1 _motionRectanglesImageComparisonResultsEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getMotionRectanglesVector_0) jm_add_1 (JR.send _motionRectanglesImageComparisonResultsEvent jm_getMotionRectangles_0))
        (JR.send this jm_run_0))))
    (define/public (jm_onEvent_1 _allBinaryEventObject)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionRectanglesImageComparisonResultsEvent_1 _allBinaryEventObject))))
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null][_motionRectangles JR.null][_motionRectangleVector JR.null][_rectangle JR.null][_robotHashtable JR.null][_inputTypeNameArray JR.null][_size JR.null][_inputTypeNameString JR.null][_inputRobotInterface JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (JR.send _timeHelper jm_setStartTimeTNT_0)
            (set! _motionRectangles (JR.send (JR.send this jm_getMotionRectanglesVector_0) jm_get_1 0))
            (set! _motionRectangleVector (JR.send _motionRectangles jm_getVector_0))
            (when (> (JR.send _motionRectangleVector jm_size_0) 0)
                (begin
                (set! _rectangle (JR.send _motionRectangleVector jm_get_1 0))
                (set! _robotHashtable (JR.send (InputRobotFactory.jm_getInstance_0) jm_get_0))
                (set! _inputTypeNameArray (JR.send (JR.send _robotHashtable jm_keySet_0) jm_toArray_0))
                (set! _size (JR.length _inputTypeNameArray))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _inputTypeNameString (vector-ref _inputTypeNameArray _index))
                    (set! _inputRobotInterface (JR.send _robotHashtable jm_get_1 _inputTypeNameString))
                    (JR.send _inputRobotInterface jm_mouseMoveToTarget_1 _rectangle)
                    (when (eq? (JR.send (JR.send _inputRobotInterface jm_getName_0) jm_compareTo_1 (TempInputRobotNames.jstatic_DX_NAME)) 0)
                        (begin
                        (JR.send _inputRobotInterface jm_mousePress_1 (InputEvent.jstatic_BUTTON1_MASK))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_mouseRelease_1 (InputEvent.jstatic_BUTTON1_MASK))
                        (JR.send _inputRobotInterface jm_mousePress_1 (InputEvent.jstatic_BUTTON2_MASK))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_mouseRelease_1 (InputEvent.jstatic_BUTTON2_MASK))
                        (JR.send _inputRobotInterface jm_mousePress_1 (InputEvent.jstatic_BUTTON3_MASK))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_mouseRelease_1 (InputEvent.jstatic_BUTTON3_MASK))
                        (JR.send _inputRobotInterface jm_keyPress_1 (KeyEvent.jstatic_VK_1))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_keyRelease_1 (KeyEvent.jstatic_VK_1))
                        (JR.send _inputRobotInterface jm_keyPress_1 (KeyEvent.jstatic_VK_2))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_keyRelease_1 (KeyEvent.jstatic_VK_2))
                        (JR.send _inputRobotInterface jm_keyPress_1 (KeyEvent.jstatic_VK_3))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_keyRelease_1 (KeyEvent.jstatic_VK_3))
                        (JR.send _inputRobotInterface jm_keyPress_1 (KeyEvent.jstatic_VK_4))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_keyRelease_1 (KeyEvent.jstatic_VK_4))
                        (JR.send _inputRobotInterface jm_keyPress_1 (KeyEvent.jstatic_VK_F1))
                        (Thread.jm_sleep_1 300)
                        (JR.send _inputRobotInterface jm_keyRelease_1 (KeyEvent.jstatic_VK_F1)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.update! (JR.get-field f_index this) jold (JR.i64 (+ jold 1)))
            (JR.send (JR.send this jm_getMotionRectanglesVector_0) jm_remove_1 _motionRectangles)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (TestInputForMotionRectanglesResultsWorker.jclassValue) TestInputForMotionRectanglesResultsWorker%)
(JR.registerType "TestInputForMotionRectanglesResultsWorker" TestInputForMotionRectanglesResultsWorker%)

(define (TestInputForMotionRectanglesResultsWorker.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionRectanglesVector this (BasicArrayListD.jnew_0)))))
(define (TestInputForMotionRectanglesResultsWorker.jnew_0)
  (define this (new TestInputForMotionRectanglesResultsWorker% [jclass "TestInputForMotionRectanglesResultsWorker"]))
  (TestInputForMotionRectanglesResultsWorker.jinit_0 this)
  this)



