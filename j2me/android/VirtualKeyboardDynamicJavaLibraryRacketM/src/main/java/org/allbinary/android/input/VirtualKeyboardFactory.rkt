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
;; package org.allbinary.android.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/android/AndroidInfoFactory.rkt" (AndroidInfoFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/android/input/api1/VirtualKeyboardAPI1.rkt" (VirtualKeyboardAPI1.jnew_1)])
(lazy-require ["../../../../org/allbinary/android/input/api3/VirtualKeyboardAPI3.rkt" (VirtualKeyboardAPI3.jnew_1)])
(lazy-require ["./VirtualKeyboard.rkt" (VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD)])
(provide (all-defined-out))

(define VirtualKeyboardFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.VirtualKeyboardFactory")))
(define (VirtualKeyboardFactory.jclassValue) VirtualKeyboardFactory%)
(JR.registerType "VirtualKeyboardFactory" VirtualKeyboardFactory%)

(define VirtualKeyboardFactory.jcell_virtualKeyboard 'jnone)
(define (VirtualKeyboardFactory.jstatic_virtualKeyboard)
  (when (eq? VirtualKeyboardFactory.jcell_virtualKeyboard 'jnone) (set! VirtualKeyboardFactory.jcell_virtualKeyboard (VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD)))
  VirtualKeyboardFactory.jcell_virtualKeyboard)
(define (VirtualKeyboardFactory.jsetstatic_virtualKeyboard value) (set! VirtualKeyboardFactory.jcell_virtualKeyboard value))

(define (VirtualKeyboardFactory.jinit_0 this)
  (void))
(define (VirtualKeyboardFactory.jnew_0)
  (define this (new VirtualKeyboardFactory% [jclass "VirtualKeyboardFactory"]))
  (VirtualKeyboardFactory.jinit_0 this)
  this)

(define (VirtualKeyboardFactory.jm_init_1 _activity)
    (let ([_SDK_VERSION JR.null])
      (let/ec jreturn
        (set! _SDK_VERSION (JR.send (AndroidInfoFactory.jm_getInstance_0) jm_getVersion_0))
        (if (<= _SDK_VERSION 2)
            (begin
            (set! VirtualKeyboardFactory.jcell_virtualKeyboard (VirtualKeyboardAPI1.jnew_1 _activity)))
            (begin
            (set! VirtualKeyboardFactory.jcell_virtualKeyboard (VirtualKeyboardAPI3.jnew_1 _activity)))))))

(define (VirtualKeyboardFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (VirtualKeyboardFactory.jstatic_virtualKeyboard)))))



