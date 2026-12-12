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
;; package org.allbinary.game

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.GameType")
    (field [f_name JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (GameType.jclassValue) GameType%)
(JR.registerType "GameType" GameType%)

(define (GameType.jinit_1 this _name)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (GameType.jnew_1 _name)
  (define this (new GameType% [jclass "GameType"]))
  (GameType.jinit_1 this _name)
  this)



