#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.view

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/game/configuration/event/GameInitializedListenerInterface.rkt"
  "../../../org/allbinary/game/midlet/DemoGameMidletEventListener.rkt"
  "../../../org/allbinary/midlet/MidletCompositeInterface.rkt"
  "./EmulatorViewInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/midlet/MidletCompositeInterface.rkt"))
(provide (all-from-out "./EmulatorViewInterface.rkt"))
(provide (all-from-out "../../../org/allbinary/game/midlet/DemoGameMidletEventListener.rkt"))
(provide (all-from-out "../../../org/allbinary/game/configuration/event/GameInitializedListenerInterface.rkt"))

(define AllBinaryMidletViewInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.view.AllBinaryMidletViewInterface")
    (define/public (jm_onResume_0)
      (raise (JR.newException "AbstractMethodError" "onResume")))
    (define/public (jm_onPause_0)
      (raise (JR.newException "AbstractMethodError" "onPause")))
    (define/public (jm_onDestroy_0)
      (raise (JR.newException "AbstractMethodError" "onDestroy")))))
(define (AllBinaryMidletViewInterface.jclassValue) AllBinaryMidletViewInterface%)
(JR.registerType "AllBinaryMidletViewInterface" AllBinaryMidletViewInterface%)

(define (AllBinaryMidletViewInterface.jinit_0 this)
  (void))
(define (AllBinaryMidletViewInterface.jnew_0)
  (define this (new AllBinaryMidletViewInterface% [jclass "AllBinaryMidletViewInterface"]))
  (AllBinaryMidletViewInterface.jinit_0 this)
  this)



