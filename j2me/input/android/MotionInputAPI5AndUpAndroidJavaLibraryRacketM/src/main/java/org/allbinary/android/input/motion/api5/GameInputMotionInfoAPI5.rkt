#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2009 AllBinary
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
;; package org.allbinary.android.input.motion.api5

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/android/input/motion/GameInputMotionInfo.rkt"
  "../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/android/input/motion/GameInputMotionInfo.rkt"))

(define GameInputMotionInfoAPI5%
  (class GameInputMotionInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5")))
(define (GameInputMotionInfoAPI5.jclassValue) GameInputMotionInfoAPI5%)
(JR.registerType "GameInputMotionInfoAPI5" GameInputMotionInfoAPI5%)

(JR.registerClass! GameInputMotionInfoAPI5% GameInputMotionInfo% #f)

(define GameInputMotionInfoAPI5.jcell_instance 'jnone)
(define (GameInputMotionInfoAPI5.jstatic_instance)
  (JR.clinitChain GameInputMotionInfo%)
  (when (eq? GameInputMotionInfoAPI5.jcell_instance 'jnone) (set! GameInputMotionInfoAPI5.jcell_instance (GameInputMotionInfoAPI5.jnew_0)))
  GameInputMotionInfoAPI5.jcell_instance)
(define (GameInputMotionInfoAPI5.jsetstatic_instance value)
  (JR.clinitChain GameInputMotionInfo%) (set! GameInputMotionInfoAPI5.jcell_instance value))

(define (GameInputMotionInfoAPI5.jinit_0 this)
  (GameInputMotionInfo.jinit_2 this (Integer.jstatic_MAX_VALUE) 10)
    (let ()
      (let/ec jreturn
        (void))))
(define (GameInputMotionInfoAPI5.jnew_0)
  (JR.clinitChain GameInputMotionInfo%)
  (define this (new GameInputMotionInfoAPI5% [jclass "GameInputMotionInfoAPI5"]))
  (GameInputMotionInfoAPI5.jinit_0 this)
  this)

(define (GameInputMotionInfoAPI5.jm_getInstance_0)
  (JR.clinitChain GameInputMotionInfo%)
    (let ()
      (let/ec jreturn
        (jreturn (GameInputMotionInfoAPI5.jstatic_instance)))))



