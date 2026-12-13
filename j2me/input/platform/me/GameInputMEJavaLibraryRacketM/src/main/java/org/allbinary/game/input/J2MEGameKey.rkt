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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./Input.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./Input.rkt"))

(define J2MEGameKey%
  (class Input%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.J2MEGameKey")
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "J2MEGameKey: ") jm_append_1 (super jm_toString_0)) jm_toString_0)))))))
(define (J2MEGameKey.jclassValue) J2MEGameKey%)
(JR.registerType "J2MEGameKey" J2MEGameKey%)

(JR.registerClass! J2MEGameKey% Input% #f)

(define (J2MEGameKey.jinit_2 this _key _keyName)
  (Input.jinit_2 this _key _keyName)
    (let ([_id JR.null][_inputFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _id (JR.send this jm_getId_0))
        (when (>= _id 0)
            (begin
            (set! _inputFactory (InputFactory.jm_getInstance_0))
            (JR.send _inputFactory jm_add_2 _id this))))))
(define (J2MEGameKey.jnew_2 _key _keyName)
  (JR.clinitChain Input%)
  (define this (new J2MEGameKey% [jclass "J2MEGameKey"]))
  (J2MEGameKey.jinit_2 this _key _keyName)
  this)

(define (J2MEGameKey.jm_getString_1 _keyCode)
  (JR.clinitChain Input%)
    (let ([_input JR.null])
      (let/ec jreturn
        (set! _input (JR.send (InputFactory.jm_getInstance_0) jm_getInstanceById_1 _keyCode))
        (if (not (JR.null? _input))
            (begin
            (jreturn (JR.send _input jm_getName_0)))
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))



