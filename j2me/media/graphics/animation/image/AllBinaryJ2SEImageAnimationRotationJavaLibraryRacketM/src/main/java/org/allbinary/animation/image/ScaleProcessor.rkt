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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ScaleBaseProcessor.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ScaleBaseProcessor.rkt"))

(define ScaleProcessor%
  (class ScaleBaseProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ScaleProcessor")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_imageScaleUtil JR.null])
    (define/override (jm_update_8 _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_imageScaleUtil this) jm_scale2_8 _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY)))))))
(define (ScaleProcessor.jclassValue) ScaleProcessor%)
(JR.registerType "ScaleProcessor" ScaleProcessor%)

(JR.registerClass! ScaleProcessor% ScaleBaseProcessor% #f)

(define ScaleProcessor.jcell_instanceC 'jnone)
(define (ScaleProcessor.jstatic_instanceC)
  (JR.clinitChain ScaleBaseProcessor%)
  (when (eq? ScaleProcessor.jcell_instanceC 'jnone) (set! ScaleProcessor.jcell_instanceC (ScaleProcessor.jnew_0)))
  ScaleProcessor.jcell_instanceC)
(define (ScaleProcessor.jsetstatic_instanceC value)
  (JR.clinitChain ScaleBaseProcessor%) (set! ScaleProcessor.jcell_instanceC value))

(define (ScaleProcessor.jinit_0 this)
  (ScaleBaseProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_imageScaleUtil this (ImageScaleUtil.jm_getInstance_0))
  (void))
(define (ScaleProcessor.jnew_0)
  (JR.clinitChain ScaleBaseProcessor%)
  (define this (new ScaleProcessor% [jclass "ScaleProcessor"]))
  (ScaleProcessor.jinit_0 this)
  this)

(define (ScaleProcessor.jm_getInstance_0)
  (JR.clinitChain ScaleBaseProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (ScaleProcessor.jstatic_instanceC)))))



