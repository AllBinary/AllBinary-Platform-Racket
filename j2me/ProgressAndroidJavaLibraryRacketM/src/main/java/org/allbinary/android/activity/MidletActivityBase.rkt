#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.android.activity

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../android/app/Activity.rkt"
  "../../../../org/allbinary/android/GenericMotionEventVerifyInterface.rkt"
  "../../../../org/allbinary/game/configuration/event/GameFeatureListenerInterface.rkt"
  "../../../../org/allbinary/game/configuration/event/GameInitializedListenerInterface.rkt"
  "./SimpleProgressActivityInterface.rkt"
  "./KeyInputViewCompositeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../android/app/Activity.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/configuration/event/GameFeatureListenerInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/configuration/event/GameInitializedListenerInterface.rkt"))
(provide (all-from-out "./SimpleProgressActivityInterface.rkt"))
(provide (all-from-out "./KeyInputViewCompositeInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/android/GenericMotionEventVerifyInterface.rkt"))

(define MidletActivityBase%
  (class Activity%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.activity.MidletActivityBase")
    (define/public (jm_onGameFeatureChange_1 _gameFeatureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onGameInitialized_1 _gameInitializedEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onSetProgress_2 _value _text)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onDismissProgress_1 _animationSequence)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onShowProgress_2 _indeterminate _animationSequence)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getRootView_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/override (jm_getView_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setKeyInputView_1 _keyInputView)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_onGenericMotionEvent_1 _event)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (MidletActivityBase.jclassValue) MidletActivityBase%)
(JR.registerType "MidletActivityBase" MidletActivityBase%)

(define (MidletActivityBase.jinit_0 this)
  (void))
(define (MidletActivityBase.jnew_0)
  (define this (new MidletActivityBase% [jclass "MidletActivityBase"]))
  (MidletActivityBase.jinit_0 this)
  this)



