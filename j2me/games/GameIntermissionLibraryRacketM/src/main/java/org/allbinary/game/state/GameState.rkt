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
;; package org.allbinary.game.state

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameState%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.state.GameState")
    (field [f_name JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (GameState.jclassValue) GameState%)
(JR.registerType "GameState" GameState%)

(define (GameState.jinit_2 this _name _state)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (GameState.jnew_2 _name _state)
  (define this (new GameState% [jclass "GameState"]))
  (GameState.jinit_2 this _name _state)
  this)



