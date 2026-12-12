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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define AnimationListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.AnimationListener")
    (define/public (jm_onEnd_0)
      (raise (JR.newException "AbstractMethodError" "onEnd")))))
(define (AnimationListener.jclassValue) AnimationListener%)
(JR.registerType "AnimationListener" AnimationListener%)

(define (AnimationListener.jinit_0 this)
  (void))
(define (AnimationListener.jnew_0)
  (define this (new AnimationListener% [jclass "AnimationListener"]))
  (AnimationListener.jinit_0 this)
  this)



