#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./AndroidKeyFactory.rkt")
(lazy-require ["../../../../android/view/KeyEvent.rkt" (KeyEvent.jstatic_KEYCODE_BUTTON_L1 KeyEvent.jstatic_KEYCODE_BUTTON_R1 KeyEvent.jstatic_KEYCODE_BUTTON_THUMBR KeyEvent.jstatic_KEYCODE_BUTTON_THUMBL KeyEvent.jstatic_KEYCODE_BUTTON_START KeyEvent.jstatic_KEYCODE_BUTTON_MODE KeyEvent.jstatic_KEYCODE_BUTTON_B KeyEvent.jstatic_KEYCODE_BUTTON_A KeyEvent.jstatic_KEYCODE_BUTTON_X KeyEvent.jstatic_KEYCODE_BUTTON_Y KeyEvent.jstatic_KEYCODE_BUTTON_L2 KeyEvent.jstatic_KEYCODE_BUTTON_R2 KeyEvent.jstatic_KEYCODE_BUTTON_SELECT KeyEvent.jstatic_KEYCODE_BUTTON_C KeyEvent.jstatic_KEYCODE_BUTTON_Z)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./AndroidGameKey.rkt" (AndroidGameKey.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./AndroidKeyFactory.rkt"))

(define AndroidAPI9KeyFactory%
  (class AndroidKeyFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.AndroidAPI9KeyFactory")))
(define (AndroidAPI9KeyFactory.jclassValue) AndroidAPI9KeyFactory%)
(JR.registerType "AndroidAPI9KeyFactory" AndroidAPI9KeyFactory%)

(JR.registerClass! AndroidAPI9KeyFactory% AndroidKeyFactory% #f)

(define AndroidAPI9KeyFactory.jcell_instance 'jnone)
(define (AndroidAPI9KeyFactory.jstatic_instance)
  (JR.clinitChain AndroidKeyFactory%)
  (when (eq? AndroidAPI9KeyFactory.jcell_instance 'jnone) (set! AndroidAPI9KeyFactory.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  AndroidAPI9KeyFactory.jcell_instance)
(define (AndroidAPI9KeyFactory.jsetstatic_instance value)
  (JR.clinitChain AndroidKeyFactory%) (set! AndroidAPI9KeyFactory.jcell_instance value))

(define (AndroidAPI9KeyFactory.jinit_0 this)
  (AndroidKeyFactory.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_KEYCODE_BUTTON_L1 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_L1) "BUTTON L1"))
        (JR.set-field! f_KEYCODE_BUTTON_R1 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_R1) "BUTTON R1"))
        (JR.set-field! f_KEYCODE_BUTTON_THUMBR this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_THUMBR) "BUTTON THUMBR"))
        (JR.set-field! f_KEYCODE_BUTTON_THUMBL this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_THUMBL) "BUTTON THUMBL"))
        (JR.set-field! f_KEYCODE_BUTTON_START this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_START) "BUTTON START"))
        (JR.set-field! f_KEYCODE_BUTTON_MODE this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_MODE) "BUTTON MODE"))
        (JR.set-field! f_KEYCODE_BUTTON_B this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_B) "BUTTON B"))
        (JR.set-field! f_KEYCODE_BUTTON_A this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_A) "BUTTON A"))
        (JR.set-field! f_KEYCODE_BUTTON_X this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_X) "BUTTON X"))
        (JR.set-field! f_KEYCODE_BUTTON_Y this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_Y) "BUTTON Y"))
        (JR.set-field! f_KEYCODE_BUTTON_L2 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_L2) "BUTTON L2"))
        (JR.set-field! f_KEYCODE_BUTTON_R2 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_R2) "BUTTON R2"))
        (JR.set-field! f_KEYCODE_BUTTON_SELECT this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_SELECT) "BUTTON SELECT"))
        (JR.set-field! f_KEYCODE_BUTTON_C this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_C) "BUTTON C"))
        (JR.set-field! f_KEYCODE_BUTTON_Z this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_Z) "BUTTON Z")))))
(define (AndroidAPI9KeyFactory.jnew_0)
  (JR.clinitChain AndroidKeyFactory%)
  (define this (new AndroidAPI9KeyFactory% [jclass "AndroidAPI9KeyFactory"]))
  (AndroidAPI9KeyFactory.jinit_0 this)
  this)

(define (AndroidAPI9KeyFactory.jm_getInstance_0)
  (JR.clinitChain AndroidKeyFactory%)
    (let ()
      (let/ec jreturn
        (when (eq? (AndroidAPI9KeyFactory.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! AndroidAPI9KeyFactory.jcell_instance (AndroidAPI9KeyFactory.jnew_0))))
        (jreturn (AndroidAPI9KeyFactory.jstatic_instance)))))



