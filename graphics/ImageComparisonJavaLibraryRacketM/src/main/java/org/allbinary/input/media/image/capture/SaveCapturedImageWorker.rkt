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
  "./CapturedImageWorkerResultsListener.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./CapturedImageInputOutput.rkt" (CapturedImageInputOutput.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))
(provide (all-from-out "./CapturedImageWorkerResultsListener.rkt"))

(define SaveCapturedImageWorker%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.SaveCapturedImageWorker")
    (field [f_running #f])
    (field [f_capturedImageWorkerResultsEventVector JR.null])
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_onCaptureEvent_1 _capturedImageEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_capturedImageWorkerResultsEventVector this) jm_add_1 _capturedImageEvent)
        (JR.send this jm_run_0))))
    (define/public (jm_onEvent_1 _allBinaryEventObject)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onCaptureEvent_1 _allBinaryEventObject))))
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null][_capturedImageWorkerResultsEvent JR.null][_screenBufferedImage JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (JR.send _timeHelper jm_setStartTimeTNT_0)
            (set! _capturedImageWorkerResultsEvent (JR.send (JR.get-field f_capturedImageWorkerResultsEventVector this) jm_get_1 0))
            (set! _screenBufferedImage (JR.send _capturedImageWorkerResultsEvent jm_getBufferedImage_0))
            (JR.send (CapturedImageInputOutput.jnew_0) jm_save_2 _screenBufferedImage (JR.send _capturedImageWorkerResultsEvent jm_getFrame_0))
            (JR.send (JR.get-field f_capturedImageWorkerResultsEventVector this) jm_remove_1 _capturedImageWorkerResultsEvent)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #f)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (SaveCapturedImageWorker.jclassValue) SaveCapturedImageWorker%)
(JR.registerType "SaveCapturedImageWorker" SaveCapturedImageWorker%)

(JR.registerClass! SaveCapturedImageWorker% BasicEventHandler% #f)

(define (SaveCapturedImageWorker.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_capturedImageWorkerResultsEventVector this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (SaveCapturedImageWorker.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new SaveCapturedImageWorker% [jclass "SaveCapturedImageWorker"]))
  (SaveCapturedImageWorker.jinit_0 this)
  this)



