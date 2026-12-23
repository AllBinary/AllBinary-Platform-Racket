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
;; package org.allbinary.input.automation.module.game

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Color.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/color/ColorCacheFactory.rkt" (ColorCacheFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define GraphicsAnalysisUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil")))
(define (GraphicsAnalysisUtil.jclassValue) GraphicsAnalysisUtil%)
(JR.registerType "GraphicsAnalysisUtil" GraphicsAnalysisUtil%)

(define GraphicsAnalysisUtil.jcell_MAX 'jnone)
(define (GraphicsAnalysisUtil.jstatic_MAX)
  (when (eq? GraphicsAnalysisUtil.jcell_MAX 'jnone) (set! GraphicsAnalysisUtil.jcell_MAX 122))
  GraphicsAnalysisUtil.jcell_MAX)
(define (GraphicsAnalysisUtil.jsetstatic_MAX value) (set! GraphicsAnalysisUtil.jcell_MAX value))

(define (GraphicsAnalysisUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GraphicsAnalysisUtil.jnew_0)
  (define this (new GraphicsAnalysisUtil% [jclass "GraphicsAnalysisUtil"]))
  (GraphicsAnalysisUtil.jinit_0 this)
  this)

(define (GraphicsAnalysisUtil.jm_getNominator_4 _bufferedImage _min_x _max_x _y)
    (let ([_colorInteger JR.null][_automaticCacheInterface JR.null][_colorCacheable JR.null][_color JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (JR.toIntegral _max_x)))
            (let/ec jbreak (let jloop () (when (> _index (JR.i32 (JR.toIntegral _min_x)))
                (let/ec jcontinue
            (set! _colorInteger (Integer.jm_valueOf_1 (JR.send _bufferedImage jm_getRGB_2 _index (JR.i32 (JR.toIntegral _y)))))
            (set! _automaticCacheInterface (ColorCacheFactory.jm_getInstance_0))
            (set! _colorCacheable (JR.send _automaticCacheInterface jm_get_1 _colorInteger))
            (set! _color (JR.send _colorCacheable jm_getColor_0))
            (if (and (and (< (JR.send _color jm_getRed_0) (GraphicsAnalysisUtil.jstatic_MAX)) (< (JR.send _color jm_getGreen_0) (GraphicsAnalysisUtil.jstatic_MAX))) (< (JR.send _color jm_getBlue_0) (GraphicsAnalysisUtil.jstatic_MAX)))
                (begin
                (void))
                (begin
                (jreturn (JR.i32 (- _index (JR.i32 (JR.toIntegral _min_x))))))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn 0.0))))



