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
;; package org.allbinary.graphics.form

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ItemPaintable.rkt")
(lazy-require ["../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/LockedResources.rkt" (LockedResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/LockedUtil.rkt" (LockedUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ItemPaintable.rkt"))

(define LockablePaintable%
  (class ItemPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.LockablePaintable")
    (field [f_animation JR.null])
    (field [f_lockedIndex 0])
    (define/override (jm_paint_4 _graphics _currentIndex _x _y)
    (let ()
      (let/ec jreturn
        (when (and (JR.send (LockedUtil.jm_getInstance_0) jm_isLocked_0) (>= _currentIndex (JR.send this jm_getLockedIndex_0)))
            (begin
            (JR.send (JR.send this jm_getAnimation_0) jm_paintXY_3 _graphics _x _y))))))
    (define/public (jm_getLockedIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lockedIndex this)))))
    (define/public (jm_getAnimation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animation this)))))))
(define (LockablePaintable.jclassValue) LockablePaintable%)
(JR.registerType "LockablePaintable" LockablePaintable%)

(JR.registerClass! LockablePaintable% ItemPaintable% #f)

(define (LockablePaintable.jinit_1 this _lockedIndex)
  (ItemPaintable.jinit_0 this)
    (JR.set-field! f_animation this (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_LOCKED_DEMO_GAME_FEATURE_RESOURCE (LockedResources.jm_getInstance_0))) jm_getInstance_1 0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lockedIndex this _lockedIndex))))
(define (LockablePaintable.jnew_1 _lockedIndex)
  (JR.clinitChain ItemPaintable%)
  (define this (new LockablePaintable% [jclass "LockablePaintable"]))
  (LockablePaintable.jinit_1 this _lockedIndex)
  this)



