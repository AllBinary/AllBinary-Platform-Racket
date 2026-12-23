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
;; package org.allbinary.android.input.motion.api1

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/android/input/motion/GameInputMotionInfo.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/android/input/motion/GameInputMotionInfo.rkt"))

(define GameInputMotionInfoAPI1%
  (class GameInputMotionInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.api1.GameInputMotionInfoAPI1")))
(define (GameInputMotionInfoAPI1.jclassValue) GameInputMotionInfoAPI1%)
(JR.registerType "GameInputMotionInfoAPI1" GameInputMotionInfoAPI1%)

(JR.registerClass! GameInputMotionInfoAPI1% GameInputMotionInfo% #f)

(define GameInputMotionInfoAPI1.jcell_instance 'jnone)
(define (GameInputMotionInfoAPI1.jstatic_instance)
  (JR.clinitChain GameInputMotionInfo%)
  (when (eq? GameInputMotionInfoAPI1.jcell_instance 'jnone) (set! GameInputMotionInfoAPI1.jcell_instance (GameInputMotionInfoAPI1.jnew_0)))
  GameInputMotionInfoAPI1.jcell_instance)
(define (GameInputMotionInfoAPI1.jsetstatic_instance value)
  (JR.clinitChain GameInputMotionInfo%) (set! GameInputMotionInfoAPI1.jcell_instance value))

(define (GameInputMotionInfoAPI1.jinit_0 this)
  (GameInputMotionInfo.jinit_2 this 4 1)
    (let ()
      (let/ec jreturn
        (void))))
(define (GameInputMotionInfoAPI1.jnew_0)
  (JR.clinitChain GameInputMotionInfo%)
  (define this (new GameInputMotionInfoAPI1% [jclass "GameInputMotionInfoAPI1"]))
  (GameInputMotionInfoAPI1.jinit_0 this)
  this)

(define (GameInputMotionInfoAPI1.jm_getInstance_0)
  (JR.clinitChain GameInputMotionInfo%)
    (let ()
      (let/ec jreturn
        (jreturn (GameInputMotionInfoAPI1.jstatic_instance)))))



