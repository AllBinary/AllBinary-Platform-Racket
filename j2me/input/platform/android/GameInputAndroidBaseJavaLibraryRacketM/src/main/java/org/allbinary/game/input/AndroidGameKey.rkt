#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./Input.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./Input.rkt"))

(define AndroidGameKey%
  (class Input%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.AndroidGameKey")
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat "AndroidGameKey: " (super jm_toString_0))))))))
(define (AndroidGameKey.jclassValue) AndroidGameKey%)
(JR.registerType "AndroidGameKey" AndroidGameKey%)

(JR.registerClass! AndroidGameKey% Input% #f)

(define (AndroidGameKey.jinit_2 this _keyCode _name)
  (Input.jinit_2 this _keyCode _name)
    (let ([_inputFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _inputFactory (InputFactory.jm_getInstance_0))
        (vector-set! (JR.get-field f_inputIntegerArray _inputFactory) (JR.send this jm_getId_0) this))))
(define (AndroidGameKey.jnew_2 _keyCode _name)
  (JR.clinitChain Input%)
  (define this (new AndroidGameKey% [jclass "AndroidGameKey"]))
  (AndroidGameKey.jinit_2 this _keyCode _name)
  this)

(define (AndroidGameKey.jm_getString_1 _keyCode)
  (JR.clinitChain Input%)
    (let ([_input JR.null])
      (let/ec jreturn
        (set! _input (JR.send (InputFactory.jm_getInstance_0) jm_getInstanceById_1 _keyCode))
        (if (not (JR.null? _input))
            (begin
            (jreturn (JR.send _input jm_getName_0)))
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))



