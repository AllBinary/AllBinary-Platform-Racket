#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM0 Canvas.jstatic_KEY_NUM1 Canvas.jstatic_KEY_NUM2 Canvas.jstatic_KEY_NUM3 Canvas.jstatic_KEY_NUM4 Canvas.jstatic_KEY_NUM5 Canvas.jstatic_KEY_NUM6 Canvas.jstatic_KEY_NUM7 Canvas.jstatic_KEY_NUM8 Canvas.jstatic_KEY_NUM9)])
(lazy-require ["../../../../android/view/KeyEvent.rkt" (KeyEvent.jstatic_KEYCODE_0 KeyEvent.jstatic_KEYCODE_1 KeyEvent.jstatic_KEYCODE_2 KeyEvent.jstatic_KEYCODE_3 KeyEvent.jstatic_KEYCODE_4 KeyEvent.jstatic_KEYCODE_5 KeyEvent.jstatic_KEYCODE_6 KeyEvent.jstatic_KEYCODE_7 KeyEvent.jstatic_KEYCODE_8 KeyEvent.jstatic_KEYCODE_9)])
(provide (all-defined-out))

(define AndroidNumberKeyToJ2MECanvasNumberKey%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey")))
(define (AndroidNumberKeyToJ2MECanvasNumberKey.jclassValue) AndroidNumberKeyToJ2MECanvasNumberKey%)
(JR.registerType "AndroidNumberKeyToJ2MECanvasNumberKey" AndroidNumberKeyToJ2MECanvasNumberKey%)

(define AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap 'jnone)
(define (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap)
  (when (eq? AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap 'jnone) (set! AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap (JR.newTypedArray #\I 0 17)))
  AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap)
(define (AndroidNumberKeyToJ2MECanvasNumberKey.jsetstatic_androidtoJavaMicroEditionKeyMap value) (set! AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap value))

(define (AndroidNumberKeyToJ2MECanvasNumberKey.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AndroidNumberKeyToJ2MECanvasNumberKey.jnew_0)
  (define this (new AndroidNumberKeyToJ2MECanvasNumberKey% [jclass "AndroidNumberKeyToJ2MECanvasNumberKey"]))
  (AndroidNumberKeyToJ2MECanvasNumberKey.jinit_0 this)
  this)

(define (AndroidNumberKeyToJ2MECanvasNumberKey.jm_init_0)
    (let ()
      (let/ec jreturn
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_0) (Canvas.jstatic_KEY_NUM0))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_1) (Canvas.jstatic_KEY_NUM1))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_2) (Canvas.jstatic_KEY_NUM2))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_3) (Canvas.jstatic_KEY_NUM3))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_4) (Canvas.jstatic_KEY_NUM4))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_5) (Canvas.jstatic_KEY_NUM5))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_6) (Canvas.jstatic_KEY_NUM6))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_7) (Canvas.jstatic_KEY_NUM7))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_8) (Canvas.jstatic_KEY_NUM8))
        (vector-set! (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) (KeyEvent.jstatic_KEYCODE_9) (Canvas.jstatic_KEY_NUM9)))))

(define (AndroidNumberKeyToJ2MECanvasNumberKey.jm_getKey_1 _key)
    (let ([_value JR.null])
      (let/ec jreturn
        (when (< _key (JR.length (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap)))
            (begin
            (set! _value (vector-ref (AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap) _key))
            (when (not (= _value 0))
                (begin
                (jreturn _value)))))
        (jreturn _key))))



