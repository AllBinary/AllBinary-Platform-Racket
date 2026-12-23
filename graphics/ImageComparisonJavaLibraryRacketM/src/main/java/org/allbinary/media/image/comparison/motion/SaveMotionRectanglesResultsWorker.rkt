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
  "./MotionRectanglesResultsListener.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./MotionRectanglesImageInputOutput.rkt" (MotionRectanglesImageInputOutput.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./MotionRectanglesResultsListener.rkt"))

(define SaveMotionRectanglesResultsWorker%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_running #f])
    (field [f_motionRectanglesVector JR.null])
    (define/public (jm_getMotionRectanglesVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionRectanglesVector this)))))
    (define/public (jm_onMotionRectanglesImageComparisonResultsEvent_1 _motionRectanglesResultsEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getMotionRectanglesVector_0) jm_add_1 _motionRectanglesResultsEvent)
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
    (let ([_timeHelper JR.null][_motionRectanglesResultsEvent JR.null][_motionRectangles JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (JR.send _timeHelper jm_setStartTimeTNT_0)
            (set! _motionRectanglesResultsEvent (JR.send (JR.send this jm_getMotionRectanglesVector_0) jm_get_1 0))
            (set! _motionRectangles (JR.send _motionRectanglesResultsEvent jm_getMotionRectangles_0))
            (JR.send (MotionRectanglesImageInputOutput.jnew_0) jm_save_2 _motionRectangles (JR.send _motionRectanglesResultsEvent jm_getFrame_0))
            (JR.send (JR.send this jm_getMotionRectanglesVector_0) jm_remove_1 _motionRectangles)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (SaveMotionRectanglesResultsWorker.jclassValue) SaveMotionRectanglesResultsWorker%)
(JR.registerType "SaveMotionRectanglesResultsWorker" SaveMotionRectanglesResultsWorker%)

(define (SaveMotionRectanglesResultsWorker.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionRectanglesVector this (BasicArrayListD.jnew_0)))))
(define (SaveMotionRectanglesResultsWorker.jnew_0)
  (define this (new SaveMotionRectanglesResultsWorker% [jclass "SaveMotionRectanglesResultsWorker"]))
  (SaveMotionRectanglesResultsWorker.jinit_0 this)
  this)



