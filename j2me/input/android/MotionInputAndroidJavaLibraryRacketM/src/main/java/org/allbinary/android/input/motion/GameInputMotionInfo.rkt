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
;; package org.allbinary.android.input.motion

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameInputMotionInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.GameInputMotionInfo")
    (field [f_MAX_API 0])
    (field [f_MAX_POINTERS 0])))
(define (GameInputMotionInfo.jclassValue) GameInputMotionInfo%)
(JR.registerType "GameInputMotionInfo" GameInputMotionInfo%)

(define (GameInputMotionInfo.jinit_2 this _maxApi _maxPointers)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_MAX_API this _maxApi)
        (JR.set-field! f_MAX_POINTERS this _maxPointers))))
(define (GameInputMotionInfo.jnew_2 _maxApi _maxPointers)
  (define this (new GameInputMotionInfo% [jclass "GameInputMotionInfo"]))
  (GameInputMotionInfo.jinit_2 this _maxApi _maxPointers)
  this)



