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
  "../../../../../org/allbinary/thread/RunnableInterface.rkt"
  "../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/thread/RunnableInterface.rkt"))

(define AbstractInputAutomationWorker%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.AbstractInputAutomationWorker")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_index 0])
    (field [f_running #f])
    (field [f_inputAutomationActionInterface JR.null])
    (field [f_captureWorkerInterface JR.null])
    (field [f_imageComparisonWorker JR.null])
    (field [f_motionRectanglesWorker JR.null])
    (field [f_captureThread JR.null])
    (define/public (jm_setThread_1 _thread)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_isAnyDataWorkerRunning_0)
    (let ()
      (let/ec jreturn
        (when (and (not (JR.null? (JR.get-field f_captureThread this))) (or (or (or (JR.send (JR.get-field f_captureThread this) jm_isAlive_0) (JR.send (JR.send this jm_getCaptureWorker_0) jm_isRunning_0)) (JR.send (JR.send this jm_getMotionRectanglesWorker_0) jm_isRunning_0)) (JR.send (JR.send this jm_getImageComparisonWorker_0) jm_isRunning_0)))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_startDataWorkers_0)
    (let ()
      (let/ec jreturn
        (when (not (JR.send this jm_isAnyDataWorkerRunning_0))
            (begin
            (JR.set-field! f_captureThread this (Thread.jnew_1 (JR.send this jm_getCaptureWorker_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Starting CaptureWorkers - Need more images - Thread State: " (JR.toString (JR.send (JR.get-field f_captureThread this) jm_getState_0))) this "startCaptureWorkers")
            (JR.send (JR.get-field f_captureThread this) jm_start_0))))))
    (define/public (jm_waitForDataWorkers_0)
    (let ()
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (JR.send this jm_isAnyDataWorkerRunning_0)
                (let/ec jcontinue
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Waiting" this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (Thread.jm_sleep_1 250)) (jloop)))))))
    (define/public (jm_stopDataWorkers_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getCaptureWorker_0) jm_setRunning_1 #f))))
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (let/ec jbreak (let jloop () (when (JR.send this jm_isRunning_0)
                    (let/ec jcontinue
                (JR.send _timeHelper jm_setStartTimeTNT_0)
                (JR.send this jm_process_0)
                (JR.update! (JR.get-field f_index this) jold (JR.i64 (+ jold 1)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) " Index: ") (JR.str (JR.get-field f_index this))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))) (jloop))))
            (JR.send this jm_stopDataWorkers_0)
            (JR.send this jm_waitForDataWorkers_0)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))
    (define/public (jm_getInputAutomationActionInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationActionInterface this)))))
    (define/public (jm_setInputAutomationActionInterface_1 _inputAutomationActionInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationActionInterface this _inputAutomationActionInterface))))
    (define/public (jm_getCaptureWorker_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_captureWorkerInterface this)))))
    (define/public (jm_setCaptureWorker_1 _captureWorkerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_captureWorkerInterface this _captureWorkerInterface))))
    (define/public (jm_getImageComparisonWorker_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageComparisonWorker this)))))
    (define/public (jm_setImageComparisonWorker_1 _imageComparisonWorker)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageComparisonWorker this _imageComparisonWorker))))
    (define/public (jm_getMotionRectanglesWorker_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionRectanglesWorker this)))))
    (define/public (jm_setMotionRectanglesWorker_1 _motionRectanglesWorker)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionRectanglesWorker this _motionRectanglesWorker))))))
(define (AbstractInputAutomationWorker.jclassValue) AbstractInputAutomationWorker%)
(JR.registerType "AbstractInputAutomationWorker" AbstractInputAutomationWorker%)

(define (AbstractInputAutomationWorker.jinit_1 this _inputAutomationActionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (AbstractInputAutomationWorker.jnew_1 _inputAutomationActionInterface)
  (define this (new AbstractInputAutomationWorker% [jclass "AbstractInputAutomationWorker"]))
  (AbstractInputAutomationWorker.jinit_1 this _inputAutomationActionInterface)
  this)



