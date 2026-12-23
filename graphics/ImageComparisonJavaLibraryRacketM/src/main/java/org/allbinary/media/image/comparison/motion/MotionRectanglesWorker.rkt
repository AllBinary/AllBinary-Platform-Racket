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
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"
  "../../../../../../org/allbinary/media/image/comparison/ImageComparisonResultsListener.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./AllMotionRectangles.rkt" (AllMotionRectangles.jnew_1)])
(lazy-require ["./AllMotionRectanglesResultsCacheSingleton.rkt" (AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0)])
(lazy-require ["./MotionRectanglesResultsFrameCacheable.rkt" (MotionRectanglesResultsFrameCacheable.jnew_2)])
(lazy-require ["./ConsolidateMotionRectangles.rkt" (ConsolidateMotionRectangles.jnew_1)])
(lazy-require ["./ConsolidatedMotionRectanglesResultsCacheSingleton.rkt" (ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0)])
(lazy-require ["./ConstrainedMotionRectangles.rkt" (ConstrainedMotionRectangles.jnew_2)])
(lazy-require ["./ConstrainedMotionRectanglesResultsCacheSingleton.rkt" (ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0)])
(lazy-require ["./MotionRectanglesResultsEvent.rkt" (MotionRectanglesResultsEvent.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/media/image/comparison/ImageComparisonResultsListener.rkt"))

(define MotionRectanglesWorker%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker")
    (field [f_imageComparisonInfoVector JR.null])
    (field [f_motionRectangleConstraintsInterface JR.null])
    (field [f_index 0])
    (field [f_running #f])
    (define/public (jm_onImageComparisonResultsEvent_1 _imageComparisonResultsEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_imageComparisonInfoVector this) jm_add_1 _imageComparisonResultsEvent)
        (JR.send this jm_run_0))))
    (define/public (jm_onEvent_1 _allBinaryEventObject)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onImageComparisonResultsEvent_1 _allBinaryEventObject))))
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null][_imageComparisonResultsEvent JR.null][_imageComparisonInfo JR.null][_allMotionRectangles JR.null][_consolidatedMotionRectangles JR.null][_constrainedMotionRectangles JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (JR.send _timeHelper jm_setStartTimeTNT_0)
            (set! _imageComparisonResultsEvent (JR.send (JR.get-field f_imageComparisonInfoVector this) jm_get_1 0))
            (set! _imageComparisonInfo (JR.send _imageComparisonResultsEvent jm_getImageComparisonResult_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _imageComparisonInfo jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (set! _allMotionRectangles (AllMotionRectangles.jnew_1 _imageComparisonInfo))
            (JR.send (AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0) jm_add_1 (MotionRectanglesResultsFrameCacheable.jnew_2 _allMotionRectangles (JR.send _imageComparisonInfo jm_getFrameTwo_0)))
            (set! _consolidatedMotionRectangles (ConsolidateMotionRectangles.jnew_1 _allMotionRectangles))
            (JR.send (ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0) jm_add_1 (MotionRectanglesResultsFrameCacheable.jnew_2 _consolidatedMotionRectangles (JR.send _imageComparisonInfo jm_getFrameTwo_0)))
            (set! _constrainedMotionRectangles (ConstrainedMotionRectangles.jnew_2 (JR.get-field f_motionRectangleConstraintsInterface this) _consolidatedMotionRectangles))
            (JR.send _constrainedMotionRectangles jm_applyMotionRectangleConstraints_1 _consolidatedMotionRectangles)
            (JR.send (ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0) jm_add_1 (MotionRectanglesResultsFrameCacheable.jnew_2 _constrainedMotionRectangles (JR.send _imageComparisonInfo jm_getFrameTwo_0)))
            (JR.send this jm_fireEvent_1 (MotionRectanglesResultsEvent.jnew_3 this (JR.send _imageComparisonInfo jm_getFrameTwo_0) _constrainedMotionRectangles))
            (JR.send (JR.get-field f_imageComparisonInfoVector this) jm_remove_1 _imageComparisonResultsEvent)
            (JR.update! (JR.get-field f_index this) jold (JR.i64 (+ jold 1)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #f)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (MotionRectanglesWorker.jclassValue) MotionRectanglesWorker%)
(JR.registerType "MotionRectanglesWorker" MotionRectanglesWorker%)

(JR.registerClass! MotionRectanglesWorker% BasicEventHandler% #f)

(define (MotionRectanglesWorker.jinit_1 this _motionRectangleConstraintsInterface)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_imageComparisonInfoVector this (BasicArrayListD.jnew_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionRectangleConstraintsInterface this _motionRectangleConstraintsInterface))))
(define (MotionRectanglesWorker.jnew_1 _motionRectangleConstraintsInterface)
  (JR.clinitChain BasicEventHandler%)
  (define this (new MotionRectanglesWorker% [jclass "MotionRectanglesWorker"]))
  (MotionRectanglesWorker.jinit_1 this _motionRectangleConstraintsInterface)
  this)



