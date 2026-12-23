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
;; package org.allbinary.android.api1

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/android/ActivityFractureUtil.rkt")
(lazy-require ["../../../../android/view/WindowManager.rkt" (WindowManager.jstatic_LayoutParams)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/android/ActivityFractureUtil.rkt"))

(define ActivityFractureUtilAPI1%
  (class ActivityFractureUtil%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.api1.ActivityFractureUtilAPI1")
    (define/override (jm_process_1 _activity)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_setFullScreen_1 _activity)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send _activity jm_getWindow_0) jm_setFlags_2 (JR.get-field f_FLAG_FULLSCREEN (WindowManager.jstatic_LayoutParams)) (JR.get-field f_FLAG_FULLSCREEN (WindowManager.jstatic_LayoutParams))))))))
(define (ActivityFractureUtilAPI1.jclassValue) ActivityFractureUtilAPI1%)
(JR.registerType "ActivityFractureUtilAPI1" ActivityFractureUtilAPI1%)

(JR.registerClass! ActivityFractureUtilAPI1% ActivityFractureUtil% #f)

(define ActivityFractureUtilAPI1.jcell_instance 'jnone)
(define (ActivityFractureUtilAPI1.jstatic_instance)
  (JR.clinitChain ActivityFractureUtil%)
  (when (eq? ActivityFractureUtilAPI1.jcell_instance 'jnone) (set! ActivityFractureUtilAPI1.jcell_instance (ActivityFractureUtilAPI1.jnew_0)))
  ActivityFractureUtilAPI1.jcell_instance)
(define (ActivityFractureUtilAPI1.jsetstatic_instance value)
  (JR.clinitChain ActivityFractureUtil%) (set! ActivityFractureUtilAPI1.jcell_instance value))

(define (ActivityFractureUtilAPI1.jinit_0 this)
  (ActivityFractureUtil.jinit_0 this)
  (void))
(define (ActivityFractureUtilAPI1.jnew_0)
  (JR.clinitChain ActivityFractureUtil%)
  (define this (new ActivityFractureUtilAPI1% [jclass "ActivityFractureUtilAPI1"]))
  (ActivityFractureUtilAPI1.jinit_0 this)
  this)

(define (ActivityFractureUtilAPI1.jm_getInstance_0)
  (JR.clinitChain ActivityFractureUtil%)
    (let ()
      (let/ec jreturn
        (jreturn (ActivityFractureUtilAPI1.jstatic_instance)))))



