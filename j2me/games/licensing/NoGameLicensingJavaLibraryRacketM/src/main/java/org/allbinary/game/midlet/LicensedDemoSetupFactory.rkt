#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
(lazy-require ["./DemoSetup.rkt" (DemoSetup.jnew_0)])
(provide (all-defined-out))

(define LicensedDemoSetupFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.LicensedDemoSetupFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DemoSetup.jnew_0)))))))
(define (LicensedDemoSetupFactory.jclassValue) LicensedDemoSetupFactory%)
(JR.registerType "LicensedDemoSetupFactory" LicensedDemoSetupFactory%)

(define (LicensedDemoSetupFactory.jinit_0 this)
  (void))
(define (LicensedDemoSetupFactory.jnew_0)
  (define this (new LicensedDemoSetupFactory% [jclass "LicensedDemoSetupFactory"]))
  (LicensedDemoSetupFactory.jinit_0 this)
  this)



