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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/form/LockablePaintable.rkt")
(lazy-require ["../../../../../org/allbinary/image/GameFeatureImageCacheFactory.rkt" (GameFeatureImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/licensing/LockedResources.rkt" (LockedResources.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/licensing/LockedUtil.rkt" (LockedUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/form/LockablePaintable.rkt"))

(define PreGameLockablePaintable%
  (class LockablePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.PreGameLockablePaintable")
    (field [f_halfWidth 0])
    (field [f_paintableForm JR.null])
    (define/override (jm_paint_4 _graphics _currentIndex _x _y)
    (let ()
      (let/ec jreturn
        (when (and (JR.send (LockedUtil.jm_getInstance_0) jm_isLocked_0) (>= (JR.send (JR.send this jm_getPaintableForm_0) jm_getSelectedIndex_0) (JR.send this jm_getLockedIndex_0)))
            (begin
            (JR.send (JR.send this jm_getAnimation_0) jm_paintXY_3 _graphics (JR.i32 (- (JR.send (JR.send this jm_getPaintableForm_0) jm_getDx_0) (JR.get-field f_halfWidth this))) (JR.i32 (+ (JR.send (JR.send this jm_getPaintableForm_0) jm_getDy_0) 34))))))))
    (define/public (jm_getPaintableForm_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_paintableForm this)))))))
(define (PreGameLockablePaintable.jclassValue) PreGameLockablePaintable%)
(JR.registerType "PreGameLockablePaintable" PreGameLockablePaintable%)

(JR.registerClass! PreGameLockablePaintable% LockablePaintable% #f)

(define (PreGameLockablePaintable.jinit_2 this _paintableForm _lockedIndex)
  (LockablePaintable.jinit_1 this _lockedIndex)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_paintableForm this _paintableForm)
        (JR.set-field! f_halfWidth this (JR.idiv (JR.send (JR.send (GameFeatureImageCacheFactory.jm_getInstance_0) jm_getWithKey_1 (JR.get-field f_LOCKED_DEMO_GAME_FEATURE_RESOURCE (LockedResources.jm_getInstance_0))) jm_getWidth_0) 2)))))
(define (PreGameLockablePaintable.jnew_2 _paintableForm _lockedIndex)
  (JR.clinitChain LockablePaintable%)
  (define this (new PreGameLockablePaintable% [jclass "PreGameLockablePaintable"]))
  (PreGameLockablePaintable.jinit_2 this _paintableForm _lockedIndex)
  this)



