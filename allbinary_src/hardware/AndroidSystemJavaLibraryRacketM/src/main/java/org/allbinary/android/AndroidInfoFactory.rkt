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
  "../../../allbinary_java.rkt"
  "../../../java/lang/Integer.rkt")
(lazy-require ["../../../android/os/Build.rkt" (Build.jstatic_VERSION)])
(provide (all-defined-out))

(define AndroidInfoFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.AndroidInfoFactory")
    (field [f_version 0])
    (define/public (jm_getVersion_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_version this)))))))
(define (AndroidInfoFactory.jclassValue) AndroidInfoFactory%)
(JR.registerType "AndroidInfoFactory" AndroidInfoFactory%)

(define AndroidInfoFactory.jcell_instance 'jnone)
(define (AndroidInfoFactory.jstatic_instance)
  (when (eq? AndroidInfoFactory.jcell_instance 'jnone) (set! AndroidInfoFactory.jcell_instance (AndroidInfoFactory.jnew_0)))
  AndroidInfoFactory.jcell_instance)
(define (AndroidInfoFactory.jsetstatic_instance value) (set! AndroidInfoFactory.jcell_instance value))

(define (AndroidInfoFactory.jinit_0 this)
    (set-field! f_version this (Integer.jm_parseInt_1 (JR.get-field f_SDK (Build.jstatic_VERSION))))
  (void))
(define (AndroidInfoFactory.jnew_0)
  (define this (new AndroidInfoFactory% [jclass "AndroidInfoFactory"]))
  (AndroidInfoFactory.jinit_0 this)
  this)

(define (AndroidInfoFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AndroidInfoFactory.jstatic_instance)))))



