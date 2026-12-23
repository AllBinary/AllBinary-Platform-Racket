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
;; package org.allbinary.android.api19

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/android/api5/ActivityFractureUtilAPI5.rkt")
(lazy-require ["../../../../android/view/View.rkt" (View.jstatic_SYSTEM_UI_FLAG_IMMERSIVE_STICKY View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/android/api5/ActivityFractureUtilAPI5.rkt"))

(define ActivityFractureUtilAPI19%
  (class ActivityFractureUtilAPI5%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.api19.ActivityFractureUtilAPI19")
    (define/override (jm_setFullScreen_1 _activity)
    (let ([_decorView JR.null][_visibility JR.null])
      (let/ec jreturn
        (set! _decorView (JR.send (JR.send _activity jm_getWindow_0) jm_getDecorView_0))
        (set! _visibility (JR.bitor (JR.bitor (View.jstatic_SYSTEM_UI_FLAG_IMMERSIVE_STICKY) (View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION)) (View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN)))
        (JR.send _decorView jm_setSystemUiVisibility_1 _visibility))))))
(define (ActivityFractureUtilAPI19.jclassValue) ActivityFractureUtilAPI19%)
(JR.registerType "ActivityFractureUtilAPI19" ActivityFractureUtilAPI19%)

(JR.registerClass! ActivityFractureUtilAPI19% ActivityFractureUtilAPI5% #f)

(define ActivityFractureUtilAPI19.jcell_instance19 'jnone)
(define (ActivityFractureUtilAPI19.jstatic_instance19)
  (JR.clinitChain ActivityFractureUtilAPI5%)
  (when (eq? ActivityFractureUtilAPI19.jcell_instance19 'jnone) (set! ActivityFractureUtilAPI19.jcell_instance19 (ActivityFractureUtilAPI19.jnew_0)))
  ActivityFractureUtilAPI19.jcell_instance19)
(define (ActivityFractureUtilAPI19.jsetstatic_instance19 value)
  (JR.clinitChain ActivityFractureUtilAPI5%) (set! ActivityFractureUtilAPI19.jcell_instance19 value))

(define (ActivityFractureUtilAPI19.jinit_0 this)
  (ActivityFractureUtilAPI5.jinit_0 this)
  (void))
(define (ActivityFractureUtilAPI19.jnew_0)
  (JR.clinitChain ActivityFractureUtilAPI5%)
  (define this (new ActivityFractureUtilAPI19% [jclass "ActivityFractureUtilAPI19"]))
  (ActivityFractureUtilAPI19.jinit_0 this)
  this)

(define (ActivityFractureUtilAPI19.jm_getInstance_0)
  (JR.clinitChain ActivityFractureUtilAPI5%)
    (let ()
      (let/ec jreturn
        (jreturn (ActivityFractureUtilAPI19.jstatic_instance19)))))



