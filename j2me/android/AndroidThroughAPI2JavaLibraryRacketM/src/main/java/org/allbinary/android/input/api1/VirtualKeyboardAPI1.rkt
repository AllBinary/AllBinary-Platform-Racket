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
;; package org.allbinary.android.input.api1

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/android/input/VirtualKeyboard.rkt"
  "../../../../../org/allbinary/input/event/VirtualKeyboardEventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/android/input/VirtualKeyboard.rkt"))
(provide (all-from-out "../../../../../org/allbinary/input/event/VirtualKeyboardEventListenerInterface.rkt"))

(define VirtualKeyboardAPI1%
  (class VirtualKeyboard%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.api1.VirtualKeyboardAPI1")
    (define/override (jm_onVirtualKeyboardEvent_1 _virtualKeyboardEvent)
    (let ()
      (let/ec jreturn
        (super jm_onVirtualKeyboardEvent_1 _virtualKeyboardEvent))))
    (define/override (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (super jm_onEvent_1 _eventObject))))))
(define (VirtualKeyboardAPI1.jclassValue) VirtualKeyboardAPI1%)
(JR.registerType "VirtualKeyboardAPI1" VirtualKeyboardAPI1%)

(JR.registerClass! VirtualKeyboardAPI1% VirtualKeyboard% #f)

(define VirtualKeyboardAPI1.jcell_MIN_API 'jnone)
(define (VirtualKeyboardAPI1.jstatic_MIN_API)
  (JR.clinitChain VirtualKeyboard%)
  (when (eq? VirtualKeyboardAPI1.jcell_MIN_API 'jnone) (set! VirtualKeyboardAPI1.jcell_MIN_API 1))
  VirtualKeyboardAPI1.jcell_MIN_API)
(define (VirtualKeyboardAPI1.jsetstatic_MIN_API value)
  (JR.clinitChain VirtualKeyboard%) (set! VirtualKeyboardAPI1.jcell_MIN_API value))

(define VirtualKeyboardAPI1.jcell_MAX_API 'jnone)
(define (VirtualKeyboardAPI1.jstatic_MAX_API)
  (JR.clinitChain VirtualKeyboard%)
  (when (eq? VirtualKeyboardAPI1.jcell_MAX_API 'jnone) (set! VirtualKeyboardAPI1.jcell_MAX_API 2))
  VirtualKeyboardAPI1.jcell_MAX_API)
(define (VirtualKeyboardAPI1.jsetstatic_MAX_API value)
  (JR.clinitChain VirtualKeyboard%) (set! VirtualKeyboardAPI1.jcell_MAX_API value))

(define (VirtualKeyboardAPI1.jinit_1 this _activity)
  (VirtualKeyboard.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (VirtualKeyboardAPI1.jnew_1 _activity)
  (JR.clinitChain VirtualKeyboard%)
  (define this (new VirtualKeyboardAPI1% [jclass "VirtualKeyboardAPI1"]))
  (VirtualKeyboardAPI1.jinit_1 this _activity)
  this)



