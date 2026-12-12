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
;; package org.allbinary.game.ag.life

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LifeVisitorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.life.LifeVisitorInterface")
    (define/public (jm_visit_1 _lifeInterface)
      (raise (JR.newException "AbstractMethodError" "visit")))))
(define (LifeVisitorInterface.jclassValue) LifeVisitorInterface%)
(JR.registerType "LifeVisitorInterface" LifeVisitorInterface%)

(define (LifeVisitorInterface.jinit_0 this)
  (void))
(define (LifeVisitorInterface.jnew_0)
  (define this (new LifeVisitorInterface% [jclass "LifeVisitorInterface"]))
  (LifeVisitorInterface.jinit_0 this)
  this)



