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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ImageSegmentAnimation.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/game/Sprite.rkt" (Sprite.jstatic_TRANS_NONE)])
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ImageSegmentAnimation.rkt"))

(define RightToLeftImageAnimation%
  (class ImageSegmentAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.RightToLeftImageAnimation")
    (field [f_startWidth 0])
    (field [f_currentWidth 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (super jm_previousFrame_0)
        (JR.send this jm_update_0))))
    (define/override (jm_previousFrame_0)
    (let ()
      (let/ec jreturn
        (super jm_nextFrame_0)
        (JR.send this jm_update_0))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (super jm_setFrame_1 _index)
        (JR.send this jm_update_0))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_startWidth this (JR.idiv (JR.i32 (* (JR.send this jm_getDrawWidth_0) (JR.send this jm_getFrame_0))) (JR.send this jm_getSize_0)))
        (JR.set-field! f_currentWidth this (JR.i32 (- (JR.send this jm_getDrawWidth_0) (JR.get-field f_startWidth this)))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawRegion_9 (JR.send this jm_getImage_0) (JR.get-field f_startWidth this) (JR.send this jm_getStartY_0) (JR.get-field f_currentWidth this) (JR.send this jm_getDrawHeight_0) (Sprite.jstatic_TRANS_NONE) (JR.i32 (+ _x (JR.get-field f_startWidth this))) _y (JR.get-field f_anchor this)))))))
(define (RightToLeftImageAnimation.jclassValue) RightToLeftImageAnimation%)
(JR.registerType "RightToLeftImageAnimation" RightToLeftImageAnimation%)

(JR.registerClass! RightToLeftImageAnimation% ImageSegmentAnimation% #f)

(define (RightToLeftImageAnimation.jinit_2 this _image _animationBehavior)
  (ImageSegmentAnimation.jinit_3 this _image (PrimitiveIntUtil.jm_getArrayInstance_0) _animationBehavior)
    
    
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setFrame_1 (JR.i32 (- (JR.send this jm_getSize_0) 1))))))
(define (RightToLeftImageAnimation.jnew_2 _image _animationBehavior)
  (JR.clinitChain ImageSegmentAnimation%)
  (define this (new RightToLeftImageAnimation% [jclass "RightToLeftImageAnimation"]))
  (RightToLeftImageAnimation.jinit_2 this _image _animationBehavior)
  this)



