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
;; package org.allbinary.game.combat.destroy

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/layer/NamedInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/NamedInterface.rkt"))

(define DestroyableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.combat.destroy.DestroyableInterface")
    (define/public (jm_isDestroyed_0)
      (raise (JR.newException "AbstractMethodError" "isDestroyed")))))
(define (DestroyableInterface.jclassValue) DestroyableInterface%)
(JR.registerType "DestroyableInterface" DestroyableInterface%)

(define (DestroyableInterface.jinit_0 this)
  (void))
(define (DestroyableInterface.jnew_0)
  (define this (new DestroyableInterface% [jclass "DestroyableInterface"]))
  (DestroyableInterface.jinit_0 this)
  this)



