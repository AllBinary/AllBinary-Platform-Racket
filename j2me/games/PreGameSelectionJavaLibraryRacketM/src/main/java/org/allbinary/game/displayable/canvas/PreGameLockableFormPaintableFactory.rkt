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
  "../../../../../org/allbinary/graphics/form/ItemPaintableFactory.rkt")
(lazy-require ["./PreGameLockablePaintable.rkt" (PreGameLockablePaintable.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/form/ItemPaintableFactory.rkt"))

(define PreGameLockableFormPaintableFactory%
  (class ItemPaintableFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.PreGameLockableFormPaintableFactory")
    (field [f_lockedIndex 0])
    (define/override (jm_getInstanceItemPaintable_1 _paintableForm)
    (let ()
      (let/ec jreturn
        (jreturn (PreGameLockablePaintable.jnew_2 _paintableForm (JR.get-field f_lockedIndex this))))))))
(define (PreGameLockableFormPaintableFactory.jclassValue) PreGameLockableFormPaintableFactory%)
(JR.registerType "PreGameLockableFormPaintableFactory" PreGameLockableFormPaintableFactory%)

(JR.registerClass! PreGameLockableFormPaintableFactory% ItemPaintableFactory% #f)

(define (PreGameLockableFormPaintableFactory.jinit_1 this _lockedIndex)
  (ItemPaintableFactory.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lockedIndex this _lockedIndex))))
(define (PreGameLockableFormPaintableFactory.jnew_1 _lockedIndex)
  (JR.clinitChain ItemPaintableFactory%)
  (define this (new PreGameLockableFormPaintableFactory% [jclass "PreGameLockableFormPaintableFactory"]))
  (PreGameLockableFormPaintableFactory.jinit_1 this _lockedIndex)
  this)



