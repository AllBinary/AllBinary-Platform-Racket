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
;; package org.allbinary.canvas

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/configuration/feature/MainFeatureFactory.rkt" (MainFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define FullScreenUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.canvas.FullScreenUtil")
    (define/public (jm_initOnRun_2 _fullScreenInterface _commandListener)
    (let ()
      (let/ec jreturn
        (JR.send _fullScreenInterface jm_waitOnNotify_1 0)
        (when (not (JR.null? _commandListener))
            (begin
            (JR.send this jm_init_1 _fullScreenInterface))))))
    (define/public (jm_init_1 _fullScreenInterface)
    (let ([_mainFeatureFactory JR.null][_features JR.null])
      (let/ec jreturn
        (set! _mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
        (set! _features (Features.jm_getInstance_0))
        (if (JR.send _features jm_isFeature_1 (JR.get-field f_FULL_SCREEN _mainFeatureFactory))
            (begin
            (JR.send _fullScreenInterface jm_setFullScreenMode_1 #t))
            (begin
            (JR.send _fullScreenInterface jm_setFullScreenMode_1 #f))))))
    (define/public (jm_isScreenChange_1 _isFullScreen)
    (let ([_mainFeatureFactory JR.null][_features JR.null])
      (let/ec jreturn
        (set! _mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
        (set! _features (Features.jm_getInstance_0))
        (when (not (eq? (JR.send _features jm_isFeature_1 (JR.get-field f_FULL_SCREEN _mainFeatureFactory)) _isFullScreen))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_isScreenChangeCanvas_1 _fullScreenInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isScreenChange_1 (JR.send _fullScreenInterface jm_isFullScreenMode_0))))))))
(define (FullScreenUtil.jclassValue) FullScreenUtil%)
(JR.registerType "FullScreenUtil" FullScreenUtil%)

(define FullScreenUtil.jcell_instance 'jnone)
(define (FullScreenUtil.jstatic_instance)
  (when (eq? FullScreenUtil.jcell_instance 'jnone) (set! FullScreenUtil.jcell_instance (FullScreenUtil.jnew_0)))
  FullScreenUtil.jcell_instance)
(define (FullScreenUtil.jsetstatic_instance value) (set! FullScreenUtil.jcell_instance value))

(define (FullScreenUtil.jinit_0 this)
  (void))
(define (FullScreenUtil.jnew_0)
  (define this (new FullScreenUtil% [jclass "FullScreenUtil"]))
  (FullScreenUtil.jinit_0 this)
  this)

(define (FullScreenUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FullScreenUtil.jstatic_instance)))))



