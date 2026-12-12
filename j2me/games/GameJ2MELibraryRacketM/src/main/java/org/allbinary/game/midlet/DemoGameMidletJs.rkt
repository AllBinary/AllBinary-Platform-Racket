#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DemoGameMidletJs%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.DemoGameMidletJs")
    (define/public (jm_createDemoGameCanvasRunnableInterface_0)
      (raise (JR.newException "AbstractMethodError" "createDemoGameCanvasRunnableInterface")))))
(define (DemoGameMidletJs.jclassValue) DemoGameMidletJs%)
(JR.registerType "DemoGameMidletJs" DemoGameMidletJs%)

(define (DemoGameMidletJs.jinit_0 this)
  (void))
(define (DemoGameMidletJs.jnew_0)
  (define this (new DemoGameMidletJs% [jclass "DemoGameMidletJs"]))
  (DemoGameMidletJs.jinit_0 this)
  this)



