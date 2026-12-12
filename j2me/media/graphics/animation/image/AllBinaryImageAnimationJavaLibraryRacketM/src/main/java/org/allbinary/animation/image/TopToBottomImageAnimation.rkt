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
(provide (all-defined-out))
(provide (all-from-out "./ImageSegmentAnimation.rkt"))

(define TopToBottomImageAnimation%
  (class ImageSegmentAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.TopToBottomImageAnimation")
    (field [f_currentHeight 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (if (eq? (vector-ref (JR.send this jm_getSequence_0) 0) (JR.i32 (- 1)))
            (begin
            (super jm_previousFrame_0))
            (begin
            (super jm_nextFrame_0)))
        (JR.send this jm_update_0))))
    (define/override (jm_previousFrame_0)
    (let ()
      (let/ec jreturn
        (if (eq? (vector-ref (JR.send this jm_getSequence_0) 0) (JR.i32 (- 1)))
            (begin
            (super jm_nextFrame_0))
            (begin
            (super jm_previousFrame_0)))
        (JR.send this jm_update_0))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (super jm_setFrame_1 _index)
        (JR.send this jm_update_0))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentHeight this (JR.idiv (JR.i32 (* (JR.send this jm_getDrawHeight_0) (JR.send this jm_getFrame_0))) (JR.send this jm_getSize_0))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawRegion_9 (JR.send this jm_getImage_0) (JR.send this jm_getStartX_0) (JR.send this jm_getStartY_0) (JR.send this jm_getDrawWidth_0) (JR.get-field f_currentHeight this) (Sprite.jstatic_TRANS_NONE) _x _y (JR.get-field f_anchor this)))))))
(define (TopToBottomImageAnimation.jclassValue) TopToBottomImageAnimation%)
(JR.registerType "TopToBottomImageAnimation" TopToBottomImageAnimation%)

(JR.registerClass! TopToBottomImageAnimation% ImageSegmentAnimation% #f)

(define (TopToBottomImageAnimation.jinit_3 this _image _sequenceArray _animationBehavior)
  (ImageSegmentAnimation.jinit_3 this _image _sequenceArray _animationBehavior)
    
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_currentHeight this 0)
        (when (eq? (vector-ref (JR.send this jm_getSequence_0) 0) (JR.i32 (- 1)))
            (begin
            (JR.send this jm_setFrame_1 (JR.i32 (- (JR.send this jm_getSize_0) 1))))))))
(define (TopToBottomImageAnimation.jnew_3 _image _sequenceArray _animationBehavior)
  (JR.clinitChain ImageSegmentAnimation%)
  (define this (new TopToBottomImageAnimation% [jclass "TopToBottomImageAnimation"]))
  (TopToBottomImageAnimation.jinit_3 this _image _sequenceArray _animationBehavior)
  this)



