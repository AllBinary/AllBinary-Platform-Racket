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
;; package org.allbinary.game.score

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ScoreableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.ScoreableInterface")
    (define/public (jm_getPoints_0)
      (raise (JR.newException "AbstractMethodError" "getPoints")))
    (define/public (jm_addPoints_1 _points)
      (raise (JR.newException "AbstractMethodError" "addPoints")))
    (define/public (jm_removePoints_1 _points)
      (raise (JR.newException "AbstractMethodError" "removePoints")))))
(define (ScoreableInterface.jclassValue) ScoreableInterface%)
(JR.registerType "ScoreableInterface" ScoreableInterface%)

(define (ScoreableInterface.jinit_0 this)
  (void))
(define (ScoreableInterface.jnew_0)
  (define this (new ScoreableInterface% [jclass "ScoreableInterface"]))
  (ScoreableInterface.jinit_0 this)
  this)



