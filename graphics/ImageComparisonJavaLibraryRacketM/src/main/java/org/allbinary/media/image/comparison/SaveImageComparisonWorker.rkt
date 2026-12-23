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
;; package org.allbinary.media.image.comparison

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ImageComparisonResultsListener.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./ComparisonImageInputOutput.rkt" (ComparisonImageInputOutput.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageComparisonResultsListener.rkt"))

(define SaveImageComparisonWorker%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.SaveImageComparisonWorker")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_running #f])
    (field [f_imageComparisonInfoVector JR.null])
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
    (let ([_timeHelper JR.null][_imageComparisonResultsEvent JR.null][_imageComparisonInfo JR.null])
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
            (JR.send (ComparisonImageInputOutput.jnew_0) jm_save_2 _imageComparisonInfo (JR.send _imageComparisonInfo jm_getFrameTwo_0))
            (JR.send (JR.get-field f_imageComparisonInfoVector this) jm_remove_1 _imageComparisonInfo)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (SaveImageComparisonWorker.jclassValue) SaveImageComparisonWorker%)
(JR.registerType "SaveImageComparisonWorker" SaveImageComparisonWorker%)

(define (SaveImageComparisonWorker.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (set-field! f_imageComparisonInfoVector this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (SaveImageComparisonWorker.jnew_0)
  (define this (new SaveImageComparisonWorker% [jclass "SaveImageComparisonWorker"]))
  (SaveImageComparisonWorker.jinit_0 this)
  this)



