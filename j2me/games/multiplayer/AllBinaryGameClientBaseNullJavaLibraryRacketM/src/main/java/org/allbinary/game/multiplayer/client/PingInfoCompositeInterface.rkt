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
;; package org.allbinary.game.multiplayer.client

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PingInfoCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.multiplayer.client.PingInfoCompositeInterface")
    (define/public (jm_setPingInfo_1 _show)
      (raise (JR.newException "AbstractMethodError" "setPingInfo")))))
(define (PingInfoCompositeInterface.jclassValue) PingInfoCompositeInterface%)
(JR.registerType "PingInfoCompositeInterface" PingInfoCompositeInterface%)

(define (PingInfoCompositeInterface.jinit_0 this)
  (void))
(define (PingInfoCompositeInterface.jnew_0)
  (define this (new PingInfoCompositeInterface% [jclass "PingInfoCompositeInterface"]))
  (PingInfoCompositeInterface.jinit_0 this)
  this)



