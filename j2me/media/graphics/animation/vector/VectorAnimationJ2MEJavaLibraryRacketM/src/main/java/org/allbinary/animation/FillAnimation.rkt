#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./IndexedAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./IndexedAnimation.rkt"))

(define FillAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.FillAnimation")
    (field [f_pixelBuffer JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (or (JR.null? (JR.send this jm_getBasicColorP_0)) (not (= (JR.valueCall (JR.send this jm_getBasicColorP_0) 'jm_intValue_0) (JR.valueCall _basicColor 'jm_intValue_0))))
            (begin
            (set! _changed #t)))
        (super jm_setBasicColorP_1 _basicColor)
        (when _changed
            (begin
            (JR.send this jm_updateModifiers_0))))))
    (define/override (jm_changeBasicColor_1 _basicColor)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (or (JR.null? (JR.send this jm_getChangeBasicColor_0)) (not (= (JR.valueCall (JR.send this jm_getChangeBasicColor_0) 'jm_intValue_0) (JR.valueCall _basicColor 'jm_intValue_0))))
            (begin
            (set! _changed #t)))
        (super jm_changeBasicColor_1 _basicColor)
        (when _changed
            (begin
            (JR.send this jm_updateModifiers_0))))))
    (define/override (jm_setAlpha_1 _alpha)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (not (eq? (JR.get-field f_alphaP this) _alpha))
            (begin
            (set! _changed #t)))
        (super jm_setAlpha_1 _alpha)
        (when _changed
            (begin
            (JR.send this jm_updateModifiers_0))))))
    (define/override (jm_setScale_2 _scaleX _scaleY)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_setMaxScale_2 _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_updateModifiers_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_paint_1 _g)
    (let ()
      (let/ec jreturn
        (JR.send _g jm_drawRGB_8 (JR.get-field f_pixelBuffer this) 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this) #t))))))
(define (FillAnimation.jclassValue) FillAnimation%)
(JR.registerType "FillAnimation" FillAnimation%)

(JR.registerClass! FillAnimation% IndexedAnimation% #f)

(define (FillAnimation.jinit_4 this _pixelBuffer _width _height _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_width this 100)
        (JR.set-field! f_height this 100)
        (JR.set-field! f_pixelBuffer this _pixelBuffer))))
(define (FillAnimation.jnew_4 _pixelBuffer _width _height _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new FillAnimation% [jclass "FillAnimation"]))
  (FillAnimation.jinit_4 this _pixelBuffer _width _height _animationBehavior)
  this)



