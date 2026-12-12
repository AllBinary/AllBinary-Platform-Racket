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
  "../../../../org/allbinary/animation/IndexedAnimation.rkt")
(lazy-require ["../../../../org/allbinary/DisposalUtil.rkt" (DisposalUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/IndexedAnimation.rkt"))

(define ImageAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ImageAnimation")
    (field [f_image JR.null])
    (field [f_anchor 0])
    (define/override (jm_getAnimationSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getSize_0)))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_previousFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/override (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn 1))))
    (define/override (jm_setSequence_1 _sequence)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getSequence_0)
    (let ()
      (let/ec jreturn
        (jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawImage_4 (JR.get-field f_image this) _x _y (JR.get-field f_anchor this)))))
    (define/public (jm_getImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_image this)))))
    (define/public (jm_close_0)
    (let ()
      (let/ec jreturn
        (JR.send (DisposalUtil.jm_getInstance_0) jm_disposeImage_1 (JR.get-field f_image this)))))
    (define/public (jm_finalize_0)
    (let ()
      (let/ec jreturn
        (JR.send (DisposalUtil.jm_getInstance_0) jm_disposeImage_1 (JR.get-field f_image this)))))))
(define (ImageAnimation.jclassValue) ImageAnimation%)
(JR.registerType "ImageAnimation" ImageAnimation%)

(JR.registerClass! ImageAnimation% IndexedAnimation% #f)

(define (ImageAnimation.jinit_2 this _image _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_image this _image))))
(define (ImageAnimation.jnew_2 _image _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new ImageAnimation% [jclass "ImageAnimation"]))
  (ImageAnimation.jinit_2 this _image _animationBehavior)
  this)



