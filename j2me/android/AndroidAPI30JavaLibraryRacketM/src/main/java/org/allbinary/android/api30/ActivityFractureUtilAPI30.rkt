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
;; package org.allbinary.android.api30

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/android/api5/ActivityFractureUtilAPI5.rkt")
(lazy-require ["../../../../androidx/core/view/WindowCompat.rkt" (WindowCompat.jm_getInsetsController_2)])
(lazy-require ["../../../../androidx/core/view/WindowInsetsCompat.rkt" (WindowInsetsCompat.jstatic_Type)])
(lazy-require ["../../../../androidx/core/view/WindowInsetsControllerCompat.rkt" (WindowInsetsControllerCompat.jstatic_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/android/api5/ActivityFractureUtilAPI5.rkt"))

(define ActivityFractureUtilAPI30%
  (class ActivityFractureUtilAPI5%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.api30.ActivityFractureUtilAPI30")
    (define/override (jm_setFullScreen_1 _activity)
    (let ([_window JR.null][_windowInsetsController JR.null])
      (let/ec jreturn
        (set! _window (JR.send _activity jm_getWindow_0))
        (set! _windowInsetsController (WindowCompat.jm_getInsetsController_2 _window (JR.send _window jm_getDecorView_0)))
        (JR.send _windowInsetsController jm_hide_1 (JR.send (WindowInsetsCompat.jstatic_Type) jm_systemBars_0))
        (JR.send _windowInsetsController jm_setSystemBarsBehavior_1 (WindowInsetsControllerCompat.jstatic_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)))))))
(define (ActivityFractureUtilAPI30.jclassValue) ActivityFractureUtilAPI30%)
(JR.registerType "ActivityFractureUtilAPI30" ActivityFractureUtilAPI30%)

(JR.registerClass! ActivityFractureUtilAPI30% ActivityFractureUtilAPI5% #f)

(define ActivityFractureUtilAPI30.jcell_instance30 'jnone)
(define (ActivityFractureUtilAPI30.jstatic_instance30)
  (JR.clinitChain ActivityFractureUtilAPI5%)
  (when (eq? ActivityFractureUtilAPI30.jcell_instance30 'jnone) (set! ActivityFractureUtilAPI30.jcell_instance30 (ActivityFractureUtilAPI30.jnew_0)))
  ActivityFractureUtilAPI30.jcell_instance30)
(define (ActivityFractureUtilAPI30.jsetstatic_instance30 value)
  (JR.clinitChain ActivityFractureUtilAPI5%) (set! ActivityFractureUtilAPI30.jcell_instance30 value))

(define (ActivityFractureUtilAPI30.jinit_0 this)
  (ActivityFractureUtilAPI5.jinit_0 this)
  (void))
(define (ActivityFractureUtilAPI30.jnew_0)
  (JR.clinitChain ActivityFractureUtilAPI5%)
  (define this (new ActivityFractureUtilAPI30% [jclass "ActivityFractureUtilAPI30"]))
  (ActivityFractureUtilAPI30.jinit_0 this)
  this)

(define (ActivityFractureUtilAPI30.jm_getInstance_0)
  (JR.clinitChain ActivityFractureUtilAPI5%)
    (let ()
      (let/ec jreturn
        (jreturn (ActivityFractureUtilAPI30.jstatic_instance30)))))



