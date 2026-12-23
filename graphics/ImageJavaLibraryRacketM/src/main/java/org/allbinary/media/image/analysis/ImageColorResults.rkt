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
;; package org.allbinary.media.image.analysis

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./ColorRange.rkt" (ColorRange.jnew_0)])
(lazy-require ["./ColorAverage.rkt" (ColorAverage.jnew_0)])
(provide (all-defined-out))

(define ImageColorResults%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.analysis.ImageColorResults")
    (field [f_colorRange JR.null])
    (field [f_colorAverage JR.null])
    (define/public (jm_getColorRange_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorRange this)))))
    (define/public (jm_setColorRange_1 _colorRange)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorRange this _colorRange))))
    (define/public (jm_getColorAverage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorAverage this)))))
    (define/public (jm_setColorAverage_1 _colorAverage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorAverage this _colorAverage))))))
(define (ImageColorResults.jclassValue) ImageColorResults%)
(JR.registerType "ImageColorResults" ImageColorResults%)

(define (ImageColorResults.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setColorRange_1 (ColorRange.jnew_0))
        (JR.send (JR.send this jm_getColorRange_0) jm_setMaxRed_1 (JR.i32 (- 1)))
        (JR.send (JR.send this jm_getColorRange_0) jm_setMaxGreen_1 (JR.i32 (- 1)))
        (JR.send (JR.send this jm_getColorRange_0) jm_setMaxBlue_1 (JR.i32 (- 1)))
        (JR.send (JR.send this jm_getColorRange_0) jm_setMinRed_1 256)
        (JR.send (JR.send this jm_getColorRange_0) jm_setMinGreen_1 256)
        (JR.send (JR.send this jm_getColorRange_0) jm_setMinBlue_1 256)
        (JR.send this jm_setColorAverage_1 (ColorAverage.jnew_0)))))
(define (ImageColorResults.jnew_0)
  (define this (new ImageColorResults% [jclass "ImageColorResults"]))
  (ImageColorResults.jinit_0 this)
  this)



