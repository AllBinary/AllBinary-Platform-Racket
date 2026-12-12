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
;; package org.allbinary.animation.image.sprite

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/animation/IndexedAnimation.rkt"
  "../../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/animation/IndexedAnimation.rkt"))
(provide (all-from-out "../../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"))

(define SpriteIndexedAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.sprite.SpriteIndexedAnimation")
    (field [f_sprite JR.null])
    (field [f_image JR.null])
    (field [f_basicColorArray JR.null])
    (define/override (jm_getAnimationSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getSize_0)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_basicColorArray this)))
                (let/ec jcontinue
            (when (eq? _basicColor (vector-ref (JR.get-field f_basicColorArray this) _index))
                (begin
                (JR.send this jm_setFrame_1 _index)
                (jbreak (void)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (if (< (JR.length (JR.get-field f_basicColorArray this)) (JR.send this jm_getFrame_0))
            (begin
            (jreturn (vector-ref (JR.get-field f_basicColorArray this) (JR.send this jm_getFrame_0))))
            (begin
            (jreturn (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0))))))))
    (define/public (jm_paintFrame_4 _graphics _frame _x _y)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setFrame_1 _frame)
        (JR.send (JR.get-field f_sprite this) jm_setPosition_2 _x _y)
        (JR.send (JR.get-field f_sprite this) jm_paint_1 _graphics))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_setPosition_2 _x _y)
        (JR.send (JR.get-field f_sprite this) jm_paint_1 _graphics))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_paint_1 _graphics))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_nextFrame_0))))
    (define/override (jm_previousFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_prevFrame_0))))
    (define/override (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_sprite this) jm_getRawFrameCount_0)))))
    (define/override (jm_setFrame_1 _frame)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_setFrame_1 _frame))))
    (define/override (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_sprite this) jm_getFrame_0)))))
    (define/override (jm_isLastFrame_0)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.send (JR.get-field f_sprite this) jm_getFrame_0) (JR.i32 (- (JR.send this jm_getSize_0) 1)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_getLastFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getSize_0)))))
    (define/override (jm_setSequence_1 _sequence)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getSequence_0)
    (let ()
      (let/ec jreturn
        (jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))
    (define/public (jm_close_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_finalize_0)
    (let ()
      (let/ec jreturn (void))))))
(define (SpriteIndexedAnimation.jclassValue) SpriteIndexedAnimation%)
(JR.registerType "SpriteIndexedAnimation" SpriteIndexedAnimation%)

(JR.registerClass! SpriteIndexedAnimation% IndexedAnimation% #f)

(define (SpriteIndexedAnimation.jinit_4 this _sprite _image _basicColorArray _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_sprite this _sprite)
        (JR.set-field! f_image this _image)
        (JR.set-field! f_basicColorArray this _basicColorArray)
        (when (and (not (= (JR.length (JR.get-field f_basicColorArray this)) 0)) (not (= (JR.send this jm_getSize_0) (JR.length (JR.get-field f_basicColorArray this)))))
            (begin
            (raise (JR.newException "Exception" (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_TOTAL_LABEL (CommonLabels.jm_getInstance_0))) jm_appendint_1 (JR.send this jm_getSize_0)) jm_append_1 "!=") jm_appendint_1 (JR.length (JR.get-field f_basicColorArray this))) jm_toString_0))))))))
(define (SpriteIndexedAnimation.jnew_4 _sprite _image _basicColorArray _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new SpriteIndexedAnimation% [jclass "SpriteIndexedAnimation"]))
  (SpriteIndexedAnimation.jinit_4 this _sprite _image _basicColorArray _animationBehavior)
  this)



