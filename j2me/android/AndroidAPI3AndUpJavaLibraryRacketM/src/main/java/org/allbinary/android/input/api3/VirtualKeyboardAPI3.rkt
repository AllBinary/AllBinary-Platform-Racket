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
;; package org.allbinary.android.input.api3

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/android/input/VirtualKeyboard.rkt"
  "../../../../../org/allbinary/input/event/VirtualKeyboardEventListenerInterface.rkt"
  "../../../../../java/lang/Integer.rkt"
  "../../../../../java/lang/Boolean.rkt"
  "../../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../../org/allbinary/input/event/VirtualKeyboardEventHandler.rkt" (VirtualKeyboardEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["./ShowVirtualKeyboardRunnable.rkt" (ShowVirtualKeyboardRunnable.jnew_1)])
(lazy-require ["./HideVirtualKeyboardRunnable.rkt" (HideVirtualKeyboardRunnable.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/android/input/VirtualKeyboard.rkt"))
(provide (all-from-out "../../../../../org/allbinary/input/event/VirtualKeyboardEventListenerInterface.rkt"))

(define VirtualKeyboardAPI3%
  (class VirtualKeyboard%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.api3.VirtualKeyboardAPI3")
    (field [f_virtualKeyboard #f])
    (field [f_activity JR.null])
    (field [f_showVirtualKeyboardRunnable JR.null])
    (field [f_hideVirtualKeyboardRunnable JR.null])
    (define/override (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/override (jm_onVirtualKeyboardEvent_1 _virtualKeyboardEvent)
    (let ([_isShow JR.null])
      (let/ec jreturn
        (set! _isShow (JR.send _virtualKeyboardEvent jm_getSource_0))
        (if _isShow
            (begin
            (JR.send this jm_showVirtualKeyboard_0))
            (begin
            (JR.send this jm_hideVirtualKeyboard_0))))))
    (define/override (jm_forceHide_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_hideVirtualKeyboard_0))))
    (define/override (jm_hide_0)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_virtualKeyboard this)
            (begin
            (JR.send this jm_forceHide_0))))))
    (define/public (jm_showVirtualKeyboard_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_activity this) jm_runOnUiThread_1 (JR.get-field f_showVirtualKeyboardRunnable this))
        (JR.set-field! f_virtualKeyboard this #t))))
    (define/public (jm_hideVirtualKeyboard_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_activity this) jm_runOnUiThread_1 (JR.get-field f_hideVirtualKeyboardRunnable this))
        (JR.set-field! f_virtualKeyboard this #f))))))
(define (VirtualKeyboardAPI3.jclassValue) VirtualKeyboardAPI3%)
(JR.registerType "VirtualKeyboardAPI3" VirtualKeyboardAPI3%)

(JR.registerClass! VirtualKeyboardAPI3% VirtualKeyboard% #f)

(define VirtualKeyboardAPI3.jcell_MAX_API 'jnone)
(define (VirtualKeyboardAPI3.jstatic_MAX_API)
  (JR.clinitChain VirtualKeyboard%)
  (when (eq? VirtualKeyboardAPI3.jcell_MAX_API 'jnone) (set! VirtualKeyboardAPI3.jcell_MAX_API (Integer.jstatic_MAX_VALUE)))
  VirtualKeyboardAPI3.jcell_MAX_API)
(define (VirtualKeyboardAPI3.jsetstatic_MAX_API value)
  (JR.clinitChain VirtualKeyboard%) (set! VirtualKeyboardAPI3.jcell_MAX_API value))

(define VirtualKeyboardAPI3.jcell_MIN_API 'jnone)
(define (VirtualKeyboardAPI3.jstatic_MIN_API)
  (JR.clinitChain VirtualKeyboard%)
  (when (eq? VirtualKeyboardAPI3.jcell_MIN_API 'jnone) (set! VirtualKeyboardAPI3.jcell_MIN_API 3))
  VirtualKeyboardAPI3.jcell_MIN_API)
(define (VirtualKeyboardAPI3.jsetstatic_MIN_API value)
  (JR.clinitChain VirtualKeyboard%) (set! VirtualKeyboardAPI3.jcell_MIN_API value))

(define (VirtualKeyboardAPI3.jinit_1 this _activity)
  (VirtualKeyboard.jinit_0 this)
    
    
    
    
    (let ([_virtualKeyboardEventHandler JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_activity this _activity)
        (JR.set-field! f_showVirtualKeyboardRunnable this (ShowVirtualKeyboardRunnable.jnew_1 (JR.get-field f_activity this)))
        (JR.set-field! f_hideVirtualKeyboardRunnable this (HideVirtualKeyboardRunnable.jnew_1 (JR.get-field f_activity this)))
        (set! _virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
        (JR.send _virtualKeyboardEventHandler jm_removeAllListeners_0)
        (JR.send _virtualKeyboardEventHandler jm_addListenerInterface_1 this))))
(define (VirtualKeyboardAPI3.jnew_1 _activity)
  (JR.clinitChain VirtualKeyboard%)
  (define this (new VirtualKeyboardAPI3% [jclass "VirtualKeyboardAPI3"]))
  (VirtualKeyboardAPI3.jinit_1 this _activity)
  this)



