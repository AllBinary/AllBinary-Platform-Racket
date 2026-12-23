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
;; package org.allbinary.input.media.image.capture

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"
  "../../../../../../java/lang/Long.rkt"
  "../../../../../../java/lang/Thread.rkt"
  "./CaptureWorkerInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/cache/BufferedImageFrameCacheable.rkt" (BufferedImageFrameCacheable.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./ScreenScavangerRobot.rkt" (ScreenScavangerRobot.jnew_0)])
(lazy-require ["./ProcessingFrameIndexFactory.rkt" (ProcessingFrameIndexFactory.jm_next_0)])
(lazy-require ["./CapturedBufferedImagesCacheSingleton.rkt" (CapturedBufferedImagesCacheSingleton.jm_getInstance_0)])
(lazy-require ["./CapturedImageWorkerResultsEvent.rkt" (CapturedImageWorkerResultsEvent.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))
(provide (all-from-out "./CaptureWorkerInterface.rkt"))

(define ScreenCaptureImagesWorker%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker")
    (field [f_running #f])
    (field [f_screenScavangerRobot JR.null])
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_setThread_1 _thread)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null][_bufferedImage JR.null][_frame JR.null][_capturedImageEvent JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (let/ec jbreak (let jloop () (when (JR.send this jm_isRunning_0)
                    (let/ec jcontinue
                (JR.send _timeHelper jm_setStartTimeTNT_0)
                (set! _bufferedImage (vector-ref (JR.send (JR.get-field f_screenScavangerRobot this) jm_getScreenAsBufferedImages_0) 0))
                (set! _frame (ScreenCaptureImagesWorker.jstatic_index))
                (set! ScreenCaptureImagesWorker.jcell_index (JR.i64 (+ (ScreenCaptureImagesWorker.jstatic_index) 1)))
                (JR.send (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) jm_add_1 (BufferedImageFrameCacheable.jnew_2 _bufferedImage _frame))
                (set! _capturedImageEvent (CapturedImageWorkerResultsEvent.jnew_3 this _frame _bufferedImage))
                (JR.send this jm_fireEvent_1 _capturedImageEvent)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (JR.send this jm_setRunning_1 #f)) (jloop))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (ScreenCaptureImagesWorker.jclassValue) ScreenCaptureImagesWorker%)
(JR.registerType "ScreenCaptureImagesWorker" ScreenCaptureImagesWorker%)

(JR.registerClass! ScreenCaptureImagesWorker% BasicEventHandler% #f)

(define ScreenCaptureImagesWorker.jcell_index 'jnone)
(define (ScreenCaptureImagesWorker.jstatic_index)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? ScreenCaptureImagesWorker.jcell_index 'jnone) (set! ScreenCaptureImagesWorker.jcell_index 0))
  ScreenCaptureImagesWorker.jcell_index)
(define (ScreenCaptureImagesWorker.jsetstatic_index value)
  (JR.clinitChain BasicEventHandler%) (set! ScreenCaptureImagesWorker.jcell_index value))

(define (ScreenCaptureImagesWorker.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_screenScavangerRobot this (ScreenScavangerRobot.jnew_0))
        (set! ScreenCaptureImagesWorker.jcell_index (ProcessingFrameIndexFactory.jm_next_0)))))
(define (ScreenCaptureImagesWorker.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new ScreenCaptureImagesWorker% [jclass "ScreenCaptureImagesWorker"]))
  (ScreenCaptureImagesWorker.jinit_0 this)
  this)



