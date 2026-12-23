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
;; package org.allbinary.input.automation.module.generic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../java/io/File.rkt"
  "../../../../../../org/allbinary/input/media/image/capture/CaptureWorkerInterface.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"
  "../../../../../../java/lang/Long.rkt"
  "../../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../../org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton.rkt" (CapturedBufferedImagesCacheSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/media/image/capture/CapturedImageWorkerResultsEvent.rkt" (CapturedImageWorkerResultsEvent.jnew_3)])
(lazy-require ["../../../../../../org/allbinary/input/media/image/capture/ProcessingFrameIndexFactory.rkt" (ProcessingFrameIndexFactory.jm_next_0)])
(lazy-require ["../../../../../../org/allbinary/input/media/image/capture/ScreenScavangerRobot.rkt" (ScreenScavangerRobot.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/java/number/LongUtil.rkt" (LongUtil.jm_fillIn_1)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/media/MediaDataFactory.rkt" (MediaDataFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/cache/BufferedImageFrameCacheable.rkt" (BufferedImageFrameCacheable.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/input/media/image/capture/CaptureWorkerInterface.rkt"))

(define SavedCaptureImagesWorker%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker")
    (field [f_running #f])
    (field [f_screenScavangerRobot JR.null])
    (field [f_savedCaptureGenericProfileDataWorkerType JR.null])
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
    (define/public (jm_run_0)
    (let ([_timeHelper JR.null][_frame JR.null][_filePathStringBuffer JR.null][_filePath JR.null][_file JR.null][_bufferedImage JR.null][_capturedImageEvent JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send this jm_setRunning_1 #t)
            (set! _timeHelper (TimeDelayHelper.jnew_1 1000))
            (let/ec jbreak (let jloop () (when (JR.send this jm_isRunning_0)
                    (let/ec jcontinue
                (JR.send _timeHelper jm_setStartTimeTNT_0)
                (set! _frame (SavedCaptureImagesWorker.jstatic_index))
                (set! _filePathStringBuffer (StringMaker.jnew_0))
                (JR.send _filePathStringBuffer jm_append_1 (JR.send (JR.get-field f_savedCaptureGenericProfileDataWorkerType this) jm_getPath_0))
                (JR.send _filePathStringBuffer jm_append_1 (LongUtil.jm_fillIn_1 (JR.str _frame)))
                (JR.send _filePathStringBuffer jm_append_1 (JR.send (JR.get-field f_JPG (MediaDataFactory.jm_getInstance_0)) jm_getExtension_0))
                (set! _filePath (JR.send _filePathStringBuffer jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Loading Image File Path: " _filePath) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (set! _file (File.jnew_1 _filePath))
                (if (JR.send _file jm_isFile_0)
                    (begin
                    (set! _bufferedImage (ImageIO.jm_read_1 _file))
                    (set! SavedCaptureImagesWorker.jcell_index (JR.i64 (+ (SavedCaptureImagesWorker.jstatic_index) 1)))
                    (JR.send (CapturedBufferedImagesCacheSingleton.jm_getInstance_0) jm_add_1 (BufferedImageFrameCacheable.jnew_2 _bufferedImage _frame))
                    (set! _capturedImageEvent (CapturedImageWorkerResultsEvent.jnew_3 this _frame _bufferedImage))
                    (JR.send this jm_fireEvent_1 _capturedImageEvent))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Could Not Load File: " _filePath) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_ELAPSED (CommonLabels.jm_getInstance_0)) (JR.str (JR.send _timeHelper jm_getElapsedTNT_0))) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (JR.send this jm_setRunning_1 #f)) (jloop))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (SavedCaptureImagesWorker.jclassValue) SavedCaptureImagesWorker%)
(JR.registerType "SavedCaptureImagesWorker" SavedCaptureImagesWorker%)

(JR.registerClass! SavedCaptureImagesWorker% BasicEventHandler% #f)

(define SavedCaptureImagesWorker.jcell_index 'jnone)
(define (SavedCaptureImagesWorker.jstatic_index)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? SavedCaptureImagesWorker.jcell_index 'jnone) (set! SavedCaptureImagesWorker.jcell_index 0))
  SavedCaptureImagesWorker.jcell_index)
(define (SavedCaptureImagesWorker.jsetstatic_index value)
  (JR.clinitChain BasicEventHandler%) (set! SavedCaptureImagesWorker.jcell_index value))

(define (SavedCaptureImagesWorker.jinit_1 this _savedCaptureGenericProfileDataWorkerType)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_savedCaptureGenericProfileDataWorkerType this _savedCaptureGenericProfileDataWorkerType)
        (JR.set-field! f_screenScavangerRobot this (ScreenScavangerRobot.jnew_0))
        (set! SavedCaptureImagesWorker.jcell_index (ProcessingFrameIndexFactory.jm_next_0)))))
(define (SavedCaptureImagesWorker.jnew_1 _savedCaptureGenericProfileDataWorkerType)
  (JR.clinitChain BasicEventHandler%)
  (define this (new SavedCaptureImagesWorker% [jclass "SavedCaptureImagesWorker"]))
  (SavedCaptureImagesWorker.jinit_1 this _savedCaptureGenericProfileDataWorkerType)
  this)



