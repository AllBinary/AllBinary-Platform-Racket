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
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./Input.rkt"))

(define PCGameKey%
  (class Input%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.PCGameKey")
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat "PCGameKey: " (super jm_toString_0))))))))
(define (PCGameKey.jclassValue) PCGameKey%)
(JR.registerType "PCGameKey" PCGameKey%)

(JR.registerClass! PCGameKey% Input% #f)

(define (PCGameKey.jinit_2 this _keyCode _name)
  (Input.jinit_2 this _keyCode _name)
    (let ([_id JR.null])
      (let/ec jreturn
        (void)
        (set! _id (JR.send this jm_getId_0))
        (when (>= _id 0)
            (begin
            (JR.send (InputFactory.jm_getInstance_0) jm_add_2 _id this))))))
(define (PCGameKey.jnew_2 _keyCode _name)
  (JR.clinitChain Input%)
  (define this (new PCGameKey% [jclass "PCGameKey"]))
  (PCGameKey.jinit_2 this _keyCode _name)
  this)

(define (PCGameKey.jm_getString_1 _keyCode)
  (JR.clinitChain Input%)
    (let ([_input JR.null])
      (let/ec jreturn
        (set! _input (JR.send (InputFactory.jm_getInstance_0) jm_getInstanceById_1 _keyCode))
        (if (not (JR.null? _input))
            (begin
            (jreturn (JR.send _input jm_getName_0)))
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))



