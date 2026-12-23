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
;; package org.allbinary.android.api16

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/android/api5/ActivityFractureUtilAPI5.rkt")
(lazy-require ["../../../../android/view/View.rkt" (View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/android/api5/ActivityFractureUtilAPI5.rkt"))

(define ActivityFractureUtilAPI16%
  (class ActivityFractureUtilAPI5%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.api16.ActivityFractureUtilAPI16")
    (define/override (jm_setFullScreen_1 _activity)
    (let ([_decorView JR.null][_visibility JR.null])
      (let/ec jreturn
        (set! _decorView (JR.send (JR.send _activity jm_getWindow_0) jm_getDecorView_0))
        (set! _visibility (JR.bitor (View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION) (View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN)))
        (JR.send _decorView jm_setSystemUiVisibility_1 _visibility))))))
(define (ActivityFractureUtilAPI16.jclassValue) ActivityFractureUtilAPI16%)
(JR.registerType "ActivityFractureUtilAPI16" ActivityFractureUtilAPI16%)

(JR.registerClass! ActivityFractureUtilAPI16% ActivityFractureUtilAPI5% #f)

(define ActivityFractureUtilAPI16.jcell_instance16 'jnone)
(define (ActivityFractureUtilAPI16.jstatic_instance16)
  (JR.clinitChain ActivityFractureUtilAPI5%)
  (when (eq? ActivityFractureUtilAPI16.jcell_instance16 'jnone) (set! ActivityFractureUtilAPI16.jcell_instance16 (ActivityFractureUtilAPI16.jnew_0)))
  ActivityFractureUtilAPI16.jcell_instance16)
(define (ActivityFractureUtilAPI16.jsetstatic_instance16 value)
  (JR.clinitChain ActivityFractureUtilAPI5%) (set! ActivityFractureUtilAPI16.jcell_instance16 value))

(define (ActivityFractureUtilAPI16.jinit_0 this)
  (ActivityFractureUtilAPI5.jinit_0 this)
  (void))
(define (ActivityFractureUtilAPI16.jnew_0)
  (JR.clinitChain ActivityFractureUtilAPI5%)
  (define this (new ActivityFractureUtilAPI16% [jclass "ActivityFractureUtilAPI16"]))
  (ActivityFractureUtilAPI16.jinit_0 this)
  this)

(define (ActivityFractureUtilAPI16.jm_getInstance_0)
  (JR.clinitChain ActivityFractureUtilAPI5%)
    (let ()
      (let/ec jreturn
        (jreturn (ActivityFractureUtilAPI16.jstatic_instance16)))))



