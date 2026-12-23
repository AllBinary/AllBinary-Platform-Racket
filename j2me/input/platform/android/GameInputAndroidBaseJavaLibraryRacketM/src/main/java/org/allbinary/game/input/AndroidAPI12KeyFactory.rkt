#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./AndroidAPI9KeyFactory.rkt")
(lazy-require ["../../../../android/view/KeyEvent.rkt" (KeyEvent.jstatic_KEYCODE_BUTTON_1 KeyEvent.jstatic_KEYCODE_BUTTON_10 KeyEvent.jstatic_KEYCODE_BUTTON_11 KeyEvent.jstatic_KEYCODE_BUTTON_12 KeyEvent.jstatic_KEYCODE_BUTTON_13 KeyEvent.jstatic_KEYCODE_BUTTON_14 KeyEvent.jstatic_KEYCODE_BUTTON_15 KeyEvent.jstatic_KEYCODE_BUTTON_16 KeyEvent.jstatic_KEYCODE_BUTTON_2 KeyEvent.jstatic_KEYCODE_BUTTON_3 KeyEvent.jstatic_KEYCODE_BUTTON_4 KeyEvent.jstatic_KEYCODE_BUTTON_5 KeyEvent.jstatic_KEYCODE_BUTTON_6 KeyEvent.jstatic_KEYCODE_BUTTON_7 KeyEvent.jstatic_KEYCODE_BUTTON_8 KeyEvent.jstatic_KEYCODE_BUTTON_9)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./AndroidGameKey.rkt" (AndroidGameKey.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./AndroidAPI9KeyFactory.rkt"))

(define AndroidAPI12KeyFactory%
  (class AndroidAPI9KeyFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.AndroidAPI12KeyFactory")))
(define (AndroidAPI12KeyFactory.jclassValue) AndroidAPI12KeyFactory%)
(JR.registerType "AndroidAPI12KeyFactory" AndroidAPI12KeyFactory%)

(JR.registerClass! AndroidAPI12KeyFactory% AndroidAPI9KeyFactory% #f)

(define AndroidAPI12KeyFactory.jcell_instance12 'jnone)
(define (AndroidAPI12KeyFactory.jstatic_instance12)
  (JR.clinitChain AndroidAPI9KeyFactory%)
  (when (eq? AndroidAPI12KeyFactory.jcell_instance12 'jnone) (set! AndroidAPI12KeyFactory.jcell_instance12 (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  AndroidAPI12KeyFactory.jcell_instance12)
(define (AndroidAPI12KeyFactory.jsetstatic_instance12 value)
  (JR.clinitChain AndroidAPI9KeyFactory%) (set! AndroidAPI12KeyFactory.jcell_instance12 value))

(define (AndroidAPI12KeyFactory.jinit_0 this)
  (AndroidAPI9KeyFactory.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_KEYCODE_BUTTON_1 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_1) "BUTTON 1"))
        (JR.set-field! f_KEYCODE_BUTTON_10 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_10) "BUTTON 10"))
        (JR.set-field! f_KEYCODE_BUTTON_11 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_11) "BUTTON 11"))
        (JR.set-field! f_KEYCODE_BUTTON_12 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_12) "BUTTON 12"))
        (JR.set-field! f_KEYCODE_BUTTON_13 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_13) "BUTTON 13"))
        (JR.set-field! f_KEYCODE_BUTTON_14 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_14) "BUTTON 14"))
        (JR.set-field! f_KEYCODE_BUTTON_15 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_15) "BUTTON 15"))
        (JR.set-field! f_KEYCODE_BUTTON_16 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_16) "BUTTON 16"))
        (JR.set-field! f_KEYCODE_BUTTON_2 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_2) "BUTTON 2"))
        (JR.set-field! f_KEYCODE_BUTTON_3 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_3) "BUTTON 3"))
        (JR.set-field! f_KEYCODE_BUTTON_4 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_4) "BUTTON 4"))
        (JR.set-field! f_KEYCODE_BUTTON_5 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_5) "BUTTON 5"))
        (JR.set-field! f_KEYCODE_BUTTON_6 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_6) "BUTTON 6"))
        (JR.set-field! f_KEYCODE_BUTTON_7 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_7) "BUTTON 7"))
        (JR.set-field! f_KEYCODE_BUTTON_8 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_8) "BUTTON 8"))
        (JR.set-field! f_KEYCODE_BUTTON_9 this (AndroidGameKey.jnew_2 (KeyEvent.jstatic_KEYCODE_BUTTON_9) "BUTTON 9")))))
(define (AndroidAPI12KeyFactory.jnew_0)
  (JR.clinitChain AndroidAPI9KeyFactory%)
  (define this (new AndroidAPI12KeyFactory% [jclass "AndroidAPI12KeyFactory"]))
  (AndroidAPI12KeyFactory.jinit_0 this)
  this)

(define (AndroidAPI12KeyFactory.jm_getAPI12Instance_0)
  (JR.clinitChain AndroidAPI9KeyFactory%)
    (let ()
      (let/ec jreturn
        (when (eq? (AndroidAPI12KeyFactory.jstatic_instance12) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! AndroidAPI12KeyFactory.jcell_instance12 (AndroidAPI12KeyFactory.jnew_0))))
        (jreturn (AndroidAPI12KeyFactory.jstatic_instance12)))))



