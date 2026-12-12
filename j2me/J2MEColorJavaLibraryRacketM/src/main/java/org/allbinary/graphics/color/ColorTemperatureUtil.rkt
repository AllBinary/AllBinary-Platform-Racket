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
;; package org.allbinary.graphics.color

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["./BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define ColorTemperatureUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.ColorTemperatureUtil")
    (field [f_basicColorFactory JR.null])
    (define/public (jm_getBasicColor_1 _thirdTemp)
    (let ([_basicColor JR.null])
      (let/ec jreturn
        (set! _basicColor (JR.get-field f_RED (JR.get-field f_basicColorFactory this)))
        (if (> _thirdTemp 3700)
            (begin
            (set! _basicColor (JR.get-field f_PURPLE (JR.get-field f_basicColorFactory this))))
            (if (> _thirdTemp 3200)
            (begin
            (set! _basicColor (JR.get-field f_BLUE (JR.get-field f_basicColorFactory this))))
            (if (> _thirdTemp 2700)
            (begin
            (set! _basicColor (JR.get-field f_PUCE (JR.get-field f_basicColorFactory this))))
            (if (> _thirdTemp 2200)
            (begin
            (set! _basicColor (JR.get-field f_WHITE (JR.get-field f_basicColorFactory this))))
            (if (> _thirdTemp 1700)
            (begin
            (set! _basicColor (JR.get-field f_GREEN (JR.get-field f_basicColorFactory this))))
            (if (> _thirdTemp 1200)
            (begin
            (set! _basicColor (JR.get-field f_YELLOW (JR.get-field f_basicColorFactory this))))
            (when (> _thirdTemp 700)
            (begin
            (set! _basicColor (JR.get-field f_ORANGE (JR.get-field f_basicColorFactory this)))))))))))
        (jreturn _basicColor))))))
(define (ColorTemperatureUtil.jclassValue) ColorTemperatureUtil%)
(JR.registerType "ColorTemperatureUtil" ColorTemperatureUtil%)

(define ColorTemperatureUtil.jcell_instance 'jnone)
(define (ColorTemperatureUtil.jstatic_instance)
  (when (eq? ColorTemperatureUtil.jcell_instance 'jnone) (set! ColorTemperatureUtil.jcell_instance (ColorTemperatureUtil.jnew_0)))
  ColorTemperatureUtil.jcell_instance)
(define (ColorTemperatureUtil.jsetstatic_instance value) (set! ColorTemperatureUtil.jcell_instance value))

(define (ColorTemperatureUtil.jinit_0 this)
    (set-field! f_basicColorFactory this (BasicColorFactory.jm_getInstance_0))
  (void))
(define (ColorTemperatureUtil.jnew_0)
  (define this (new ColorTemperatureUtil% [jclass "ColorTemperatureUtil"]))
  (ColorTemperatureUtil.jinit_0 this)
  this)

(define (ColorTemperatureUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorTemperatureUtil.jstatic_instance)))))



