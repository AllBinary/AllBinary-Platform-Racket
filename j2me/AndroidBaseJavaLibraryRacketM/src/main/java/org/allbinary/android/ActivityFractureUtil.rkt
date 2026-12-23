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
;; package org.allbinary.android

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ActivityFractureUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.ActivityFractureUtil")
    (define/public (jm_process_1 _activity)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setFullScreen_1 _activity)
    (let ()
      (let/ec jreturn (void))))))
(define (ActivityFractureUtil.jclassValue) ActivityFractureUtil%)
(JR.registerType "ActivityFractureUtil" ActivityFractureUtil%)

(define (ActivityFractureUtil.jinit_0 this)
  (void))
(define (ActivityFractureUtil.jnew_0)
  (define this (new ActivityFractureUtil% [jclass "ActivityFractureUtil"]))
  (ActivityFractureUtil.jinit_0 this)
  this)



