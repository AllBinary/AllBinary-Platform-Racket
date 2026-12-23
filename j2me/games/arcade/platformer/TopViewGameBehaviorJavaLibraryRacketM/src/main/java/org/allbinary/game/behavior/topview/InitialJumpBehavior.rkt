#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InitialJumpBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.InitialJumpBehavior")
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn (void))))))
(define (InitialJumpBehavior.jclassValue) InitialJumpBehavior%)
(JR.registerType "InitialJumpBehavior" InitialJumpBehavior%)

(define (InitialJumpBehavior.jinit_0 this)
  (void))
(define (InitialJumpBehavior.jnew_0)
  (define this (new InitialJumpBehavior% [jclass "InitialJumpBehavior"]))
  (InitialJumpBehavior.jinit_0 this)
  this)



