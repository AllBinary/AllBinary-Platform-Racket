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
;; package org.allbinary.android

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../android/os/Parcelable.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../android/os/Parcelable.rkt"))

(define NullParcelable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.NullParcelable")
    (define/public (jm_describeContents_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_writeToParcel_2 _dest _flags)
    (let ()
      (let/ec jreturn (void))))))
(define (NullParcelable.jclassValue) NullParcelable%)
(JR.registerType "NullParcelable" NullParcelable%)

(define NullParcelable.jcell_NULL_PARCELABLE 'jnone)
(define (NullParcelable.jstatic_NULL_PARCELABLE)
  (when (eq? NullParcelable.jcell_NULL_PARCELABLE 'jnone) (set! NullParcelable.jcell_NULL_PARCELABLE (NullParcelable.jnew_0)))
  NullParcelable.jcell_NULL_PARCELABLE)
(define (NullParcelable.jsetstatic_NULL_PARCELABLE value) (set! NullParcelable.jcell_NULL_PARCELABLE value))

(define (NullParcelable.jinit_0 this)
  (void))
(define (NullParcelable.jnew_0)
  (define this (new NullParcelable% [jclass "NullParcelable"]))
  (NullParcelable.jinit_0 this)
  this)



