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
  "../../../../../org/allbinary/input/media/image/capture/CapturedImageWorkerResultsListener.rkt"
  "../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"
  "../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./ImageComparator.rkt" (ImageComparator.jnew_1)])
(lazy-require ["./ImageComparisonResultFrameCacheable.rkt" (ImageComparisonResultFrameCacheable.jnew_2)])
(lazy-require ["./ImageComparisonResultCacheSingleton.rkt" (ImageComparisonResultCacheSingleton.jm_getInstance_0)])
(lazy-require ["./ImageComparisonResultsEvent.rkt" (ImageComparisonResultsEvent.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))
(provide (all-from-out "../../../../../org/allbinary/input/media/image/capture/CapturedImageWorkerResultsListener.rkt"))

(define ImageComparisonWorker%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ImageComparisonWorker")
    (field [f_bufferedImageVector JR.null])
    (field [f_imageComparatorConstraintsInterface JR.null])
    (field [f_imageComparator JR.null])
    (field [f_running #f])
    (field [f_index2 0])
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_onCaptureEvent_1 _capturedImageWorkerResultsEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_bufferedImageVector this) jm_add_1 _capturedImageWorkerResultsEvent)
        (when (> (JR.send (JR.get-field f_bufferedImageVector this) jm_size_0) 1)
            (begin
            (JR.send this jm_run_0))))))
    (define/public (jm_onEvent_1 _allBinaryEventObject)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onCaptureEvent_1 _allBinaryEventObject))))
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null][_capturedImageWorkerResultsEvent JR.null][_imageComparisonResult JR.null][_frame JR.null][_imageComparisonResultFrameCacheable JR.null][_message JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (JR.send _timeHelper jm_setStartTimeTNT_0)
            (when (JR.send (JR.get-field f_imageComparatorConstraintsInterface this) jm_isFrameAllowed_1 (JR.get-field f_index2 this))
                (begin
                (set! _capturedImageWorkerResultsEvent (JR.newArray JR.null 2))
                (vector-set! _capturedImageWorkerResultsEvent 0 (JR.send (JR.get-field f_bufferedImageVector this) jm_get_1 0))
                (vector-set! _capturedImageWorkerResultsEvent 1 (JR.send (JR.get-field f_bufferedImageVector this) jm_get_1 1))
                (if (and (JR.send (JR.get-field f_imageComparatorConstraintsInterface this) jm_isImageValid_1 (JR.send (vector-ref _capturedImageWorkerResultsEvent 0) jm_getBufferedImage_0)) (JR.send (JR.get-field f_imageComparatorConstraintsInterface this) jm_isImageValid_1 (JR.send (vector-ref _capturedImageWorkerResultsEvent 1) jm_getBufferedImage_0)))
                    (begin
                    (set! _imageComparisonResult (JR.send (JR.get-field f_imageComparator this) jm_compare_5 (JR.send (vector-ref _capturedImageWorkerResultsEvent 0) jm_getBufferedImage_0) (JR.send (vector-ref _capturedImageWorkerResultsEvent 1) jm_getBufferedImage_0) (JR.send (vector-ref _capturedImageWorkerResultsEvent 0) jm_getFrame_0) (JR.send (vector-ref _capturedImageWorkerResultsEvent 1) jm_getFrame_0) 0))
                    (set! _frame (JR.send (vector-ref _capturedImageWorkerResultsEvent 1) jm_getFrame_0))
                    (set! _imageComparisonResultFrameCacheable (ImageComparisonResultFrameCacheable.jnew_2 _imageComparisonResult _frame))
                    (JR.send (ImageComparisonResultCacheSingleton.jm_getInstance_0) jm_add_1 _imageComparisonResultFrameCacheable)
                    (JR.send this jm_fireEvent_1 (ImageComparisonResultsEvent.jnew_2 this _imageComparisonResult))
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Image Comparison Result: ") jm_append_1 (JR.send _imageComparisonResult jm_toString_0)) jm_append_1 " for frame: ") jm_appendlong_1 _frame) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "An Image Was Not Valid: Image Worker Event Processing terminated" this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))
            (JR.send (JR.get-field f_bufferedImageVector this) jm_remove_1 0)
            (JR.update! (JR.get-field f_index2 this) jold (JR.i32 (+ jold 1)))
            (set! _message (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Frame: ") jm_appendint_1 (JR.get-field f_index2 this)) jm_append_1 (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0))) jm_appendlong_1 (JR.send _timeHelper jm_getElapsedTNT_0)) jm_toString_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _message this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #f)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (ImageComparisonWorker.jclassValue) ImageComparisonWorker%)
(JR.registerType "ImageComparisonWorker" ImageComparisonWorker%)

(JR.registerClass! ImageComparisonWorker% BasicEventHandler% #f)

(define (ImageComparisonWorker.jinit_1 this _imageComparatorConstraintsInterface)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_bufferedImageVector this (BasicArrayListD.jnew_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageComparatorConstraintsInterface this _imageComparatorConstraintsInterface)
        (JR.set-field! f_imageComparator this (ImageComparator.jnew_1 _imageComparatorConstraintsInterface)))))
(define (ImageComparisonWorker.jnew_1 _imageComparatorConstraintsInterface)
  (JR.clinitChain BasicEventHandler%)
  (define this (new ImageComparisonWorker% [jclass "ImageComparisonWorker"]))
  (ImageComparisonWorker.jinit_1 this _imageComparatorConstraintsInterface)
  this)



