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
;; package org.allbinary

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/lang/Integer.rkt")
(lazy-require ["../../android/app/Activity.rkt" (Activity.jnew_0)])
(lazy-require ["../../android/os/Build.rkt" (Build.jstatic_VERSION)])
(provide (all-defined-out))

(define AndroidUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.AndroidUtil")))
(define (AndroidUtil.jclassValue) AndroidUtil%)
(JR.registerType "AndroidUtil" AndroidUtil%)

(define AndroidUtil.jcell_NULL_ACTIVITY 'jnone)
(define (AndroidUtil.jstatic_NULL_ACTIVITY)
  (when (eq? AndroidUtil.jcell_NULL_ACTIVITY 'jnone) (set! AndroidUtil.jcell_NULL_ACTIVITY (Activity.jnew_0)))
  AndroidUtil.jcell_NULL_ACTIVITY)
(define (AndroidUtil.jsetstatic_NULL_ACTIVITY value) (set! AndroidUtil.jcell_NULL_ACTIVITY value))

(define AndroidUtil.jcell_version 'jnone)
(define (AndroidUtil.jstatic_version)
  (when (eq? AndroidUtil.jcell_version 'jnone) (set! AndroidUtil.jcell_version (Integer.jm_parseInt_1 (JR.get-field f_SDK (Build.jstatic_VERSION)))))
  AndroidUtil.jcell_version)
(define (AndroidUtil.jsetstatic_version value) (set! AndroidUtil.jcell_version value))

(define (AndroidUtil.jinit_0 this)
  (void))
(define (AndroidUtil.jnew_0)
  (define this (new AndroidUtil% [jclass "AndroidUtil"]))
  (AndroidUtil.jinit_0 this)
  this)

(define (AndroidUtil.jm_isMemoryRestrictive_0)
    (let ()
      (let/ec jreturn
        (when (< (AndroidUtil.jstatic_version) 30)
            (begin
            (jreturn #t)))
        (jreturn #f))))

(define (AndroidUtil.jm_isAndroid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))



