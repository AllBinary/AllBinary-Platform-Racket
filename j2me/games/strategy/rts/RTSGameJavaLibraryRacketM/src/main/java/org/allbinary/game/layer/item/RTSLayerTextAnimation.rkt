#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/animation/Animation.rkt"
  "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/animation/Animation.rkt"))
(provide (all-from-out "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define RTSLayerTextAnimation%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.item.RTSLayerTextAnimation")
    (field [f_image JR.null])
    (field [f_text JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_fontHeight 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_fontHeight this (JR.send _font jm_getHeight_0))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_adjustedCostY JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (super jm_paintXY_3 _graphics _x _y)
        (set! _adjustedCostY (JR.i32 (- (JR.send (JR.get-field f_image this) jm_getHeight_0) (JR.get-field f_fontHeight this))))
        (JR.send _graphics jm_drawString_4 (JR.get-field f_text this) _x (JR.i32 (+ _y _adjustedCostY)) 0))))))
(define (RTSLayerTextAnimation.jclassValue) RTSLayerTextAnimation%)
(JR.registerType "RTSLayerTextAnimation" RTSLayerTextAnimation%)

(JR.registerClass! RTSLayerTextAnimation% Animation% #f)

(define (RTSLayerTextAnimation.jinit_2 this _text _image)
  (Animation.jinit_0 this)
    
    
    (set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (set-field! f_fontHeight this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_text this _text)
        (JR.set-field! f_image this _image))))
(define (RTSLayerTextAnimation.jnew_2 _text _image)
  (JR.clinitChain Animation%)
  (define this (new RTSLayerTextAnimation% [jclass "RTSLayerTextAnimation"]))
  (RTSLayerTextAnimation.jinit_2 this _text _image)
  this)



