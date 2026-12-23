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
(lazy-require ["../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define VirtualKeyboard%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.VirtualKeyboard")
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onVirtualKeyboardEvent_1 _virtualKeyboardEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_forceHide_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_hide_0)
    (let ()
      (let/ec jreturn (void))))))
(define (VirtualKeyboard.jclassValue) VirtualKeyboard%)
(JR.registerType "VirtualKeyboard" VirtualKeyboard%)

(define VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD 'jnone)
(define (VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD)
  (when (eq? VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD 'jnone) (set! VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD (VirtualKeyboard.jnew_0)))
  VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD)
(define (VirtualKeyboard.jsetstatic_NULL_VIRTUAL_KEYBOARD value) (set! VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD value))

(define (VirtualKeyboard.jinit_0 this)
  (void))
(define (VirtualKeyboard.jnew_0)
  (define this (new VirtualKeyboard% [jclass "VirtualKeyboard"]))
  (VirtualKeyboard.jinit_0 this)
  this)



