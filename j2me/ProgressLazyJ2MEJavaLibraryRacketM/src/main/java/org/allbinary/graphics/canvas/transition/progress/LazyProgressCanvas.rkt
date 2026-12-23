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
;; package org.allbinary.graphics.canvas.transition.progress

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./ProgressCanvas.rkt")
(lazy-require ["../../../../../../org/allbinary/canvas/Processor.rkt" (Processor.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ProgressCanvas.rkt"))

(define LazyProgressCanvas%
  (class ProgressCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.LazyProgressCanvas")
    (define/override (jm_start_0)
    (let ()
      (let/ec jreturn
        (super jm_start_0)
        (JR.set-field! f_hasPainted this #f))))
    (define/override (jm_end_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_END_METHOD_NAME (JR.get-field f_commonStrings this)))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_END_METHOD_NAME (JR.get-field f_commonStrings this)))
            (JR.send this jm_endActual_0)
            (JR.set-field! f_paintable this (JR.get-field f_GAUGE_PAINTABLE this))
            (JR.send (ImageCacheFactory.jm_getInstance_0) jm_runTask_0)
            (JR.send (ImageCacheFactory.jm_getInstance_0) jm_progressEnded_0)))))
    (define/override (jm_inGame_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inGameProcessor this (Processor.jm_getInstance_0)))))
    (define/override (jm_endFromInitialLazyLoadingComplete_0)
    (let ()
      (let/ec jreturn
        (super jm_endFromInitialLazyLoadingComplete_0)
        (JR.set-field! f_paintable this (NullPaintable.jm_getInstance_0)))))
    (define/override (jm_endIfPaintedSinceStart_0)
    (let ()
      (let/ec jreturn
        (when (and (eq? (JR.get-field f_paintable this) (JR.get-field f_GAUGE_PAINTABLE this)) (JR.get-field f_hasPainted this))
            (begin
            (JR.send this jm_endFromInitialLazyLoadingComplete_0))))))))
(define (LazyProgressCanvas.jclassValue) LazyProgressCanvas%)
(JR.registerType "LazyProgressCanvas" LazyProgressCanvas%)

(JR.registerClass! LazyProgressCanvas% ProgressCanvas% #f)

(define (LazyProgressCanvas.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
  (ProgressCanvas.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
    (let ()
      (let/ec jreturn
        (void))))
(define (LazyProgressCanvas.jnew_3 _title _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ProgressCanvas%)
  (define this (new LazyProgressCanvas% [jclass "LazyProgressCanvas"]))
  (LazyProgressCanvas.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
  this)



