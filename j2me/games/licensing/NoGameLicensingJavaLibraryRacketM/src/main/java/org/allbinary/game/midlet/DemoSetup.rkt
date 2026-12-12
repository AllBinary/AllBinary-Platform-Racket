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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DemoSetup%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.DemoSetup")
    (define/public (jm_init_1 _gameMidlet)
    (let ()
      (let/ec jreturn (void))))))
(define (DemoSetup.jclassValue) DemoSetup%)
(JR.registerType "DemoSetup" DemoSetup%)

(define (DemoSetup.jinit_0 this)
  (void))
(define (DemoSetup.jnew_0)
  (define this (new DemoSetup% [jclass "DemoSetup"]))
  (DemoSetup.jinit_0 this)
  this)



