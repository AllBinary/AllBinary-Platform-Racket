#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.thread

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./BaseImageLoadingProcessor.rkt"
  "./ABRunnable.rkt")
(lazy-require ["../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageThreadPool.rkt" (ImageThreadPool.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseImageLoadingProcessor.rkt"))

(define ConcurrentImageLoadingProcessor%
  (class BaseImageLoadingProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.ConcurrentImageLoadingProcessor")
    (field [f_logUtil JR.null])
    (field [f_runnable JR.null])
    (define/override (jm_runTask_0)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_runnable this) jm_isRunning_0))
            (begin
            (JR.send (ImageThreadPool.jm_getInstance_0) jm_runTask_1 (JR.get-field f_runnable this)))))))))
(define (ConcurrentImageLoadingProcessor.jclassValue) ConcurrentImageLoadingProcessor%)
(JR.registerType "ConcurrentImageLoadingProcessor" ConcurrentImageLoadingProcessor%)

(JR.registerClass! ConcurrentImageLoadingProcessor% BaseImageLoadingProcessor% #f)

(define (ConcurrentImageLoadingProcessor.jinit_1 this _imageCache)
  (BaseImageLoadingProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_runnable this (ConcurrentImageLoadingProcessor_ImageCacheRunnable.jnew_2 this _imageCache)))))
(define (ConcurrentImageLoadingProcessor.jnew_1 _imageCache)
  (JR.clinitChain BaseImageLoadingProcessor%)
  (define this (new ConcurrentImageLoadingProcessor% [jclass "ConcurrentImageLoadingProcessor"]))
  (ConcurrentImageLoadingProcessor.jinit_1 this _imageCache)
  this)

(define ConcurrentImageLoadingProcessor_ImageCacheRunnable%
  (class ABRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.ConcurrentImageLoadingProcessor_ImageCacheRunnable")
    (field [f_jouter JR.null])
    (field [f_imageCache JR.null])
    (define/override (jm_run_0)
    (let ([_logUtil JR.null][_progressCanvas JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send this jm_setRunning_1 #f)
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
                (JR.send this jm_setRunning_1 #t)
                (JR.send (JR.get-field f_imageCache this) jm_waitForLoadNow_0)
                (JR.send (JR.get-field f_imageCache this) jm_loadImages_0)
                (JR.send (JR.get-field f_imageCache this) jm_loadRemainingAnimations_0)
                (JR.send this jm_setRunning_1 #f)
                (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (when (not (JR.get-field f_inProgress _progressCanvas))
                    (begin
                    (JR.send _progressCanvas jm_endFromInitialLazyLoadingComplete_0)))))))))
(define (ConcurrentImageLoadingProcessor_ImageCacheRunnable.jclassValue) ConcurrentImageLoadingProcessor_ImageCacheRunnable%)
(JR.registerType "ConcurrentImageLoadingProcessor_ImageCacheRunnable" ConcurrentImageLoadingProcessor_ImageCacheRunnable%)

(JR.registerClass! ConcurrentImageLoadingProcessor_ImageCacheRunnable% ABRunnable% #f)

(define (ConcurrentImageLoadingProcessor_ImageCacheRunnable.jinit_2 this _jouter _imageCache)
  (ABRunnable.jinit_0 this)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_imageCache this _imageCache))))
(define (ConcurrentImageLoadingProcessor_ImageCacheRunnable.jnew_2 _jouter _imageCache)
  (JR.clinitChain ABRunnable%)
  (define this (new ConcurrentImageLoadingProcessor_ImageCacheRunnable% [jclass "ConcurrentImageLoadingProcessor_ImageCacheRunnable"]))
  (ConcurrentImageLoadingProcessor_ImageCacheRunnable.jinit_2 this _jouter _imageCache)
  this)




