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
(provide (all-defined-out))
(provide (all-from-out "./Input.rkt"))

(define GameKey%
  (class Input%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.GameKey")
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "GameKey ") jm_append_1 (super jm_toString_0)) jm_toString_0)))))))
(define (GameKey.jclassValue) GameKey%)
(JR.registerType "GameKey" GameKey%)

(JR.registerClass! GameKey% Input% #f)

(define GameKey.jcell_NULL_GAME_KEY 'jnone)
(define (GameKey.jstatic_NULL_GAME_KEY)
  (JR.clinitChain Input%)
  (when (eq? GameKey.jcell_NULL_GAME_KEY 'jnone) (set! GameKey.jcell_NULL_GAME_KEY (GameKey.jnew_2 (JR.i32 (- 1)) (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))
  GameKey.jcell_NULL_GAME_KEY)
(define (GameKey.jsetstatic_NULL_GAME_KEY value)
  (JR.clinitChain Input%) (set! GameKey.jcell_NULL_GAME_KEY value))

(define (GameKey.jinit_2 this _key _name)
  (Input.jinit_2 this _key _name)
    (let ()
      (let/ec jreturn
        (void))))
(define (GameKey.jnew_2 _key _name)
  (JR.clinitChain Input%)
  (define this (new GameKey% [jclass "GameKey"]))
  (GameKey.jinit_2 this _key _name)
  this)



