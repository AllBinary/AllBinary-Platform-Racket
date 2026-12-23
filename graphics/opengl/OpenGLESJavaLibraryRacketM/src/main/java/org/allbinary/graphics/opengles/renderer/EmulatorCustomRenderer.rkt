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
;; package org.allbinary.graphics.opengles.renderer

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../org/allbinary/emulator/InitEmulatorFactory.rkt" (InitEmulatorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["./RendererStrings.rkt" (RendererStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define EmulatorCustomRenderer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_renderStrings JR.null])
    (define/public (jm_onSurfaceCreated_2 _gl _eglConfig)
    (let ([_initEmulatorFactory JR.null][_WAIT_FOR_EMULATOR JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_SURFACE_CREATED (JR.get-field f_renderStrings this)))
        (set! _initEmulatorFactory (InitEmulatorFactory.jm_getInstance_0))
        (when (not (JR.send _initEmulatorFactory jm_isInitEmulator_0))
            (begin
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_SURFACE_CREATED (JR.get-field f_renderStrings this)) _e)))])
                (set! _WAIT_FOR_EMULATOR "Waiting on Emulator Initialization")
                (let/ec jbreak (let jloop () (when (not (JR.send _initEmulatorFactory jm_isInitEmulator_0))
                        (let/ec jcontinue
                    (PreLogUtil.jm_put_3 _WAIT_FOR_EMULATOR this (JR.get-field f_ON_SURFACE_CREATED (JR.get-field f_renderStrings this)))
                    (Thread.jm_sleep_1 180)) (jloop))))))))))))
(define (EmulatorCustomRenderer.jclassValue) EmulatorCustomRenderer%)
(JR.registerType "EmulatorCustomRenderer" EmulatorCustomRenderer%)

(define (EmulatorCustomRenderer.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_renderStrings this (RendererStrings.jm_getInstance_0))
  (void))
(define (EmulatorCustomRenderer.jnew_0)
  (define this (new EmulatorCustomRenderer% [jclass "EmulatorCustomRenderer"]))
  (EmulatorCustomRenderer.jinit_0 this)
  this)



