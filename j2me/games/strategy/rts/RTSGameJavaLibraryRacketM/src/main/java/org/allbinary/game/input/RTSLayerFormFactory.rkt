#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "./RTSLayerFormFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./RTSLayerFormFactoryInterface.rkt"))

(define RTSLayerFormFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.RTSLayerFormFactory")
    (define/public (jm_getInstance_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (RTSLayerFormFactory.jclassValue) RTSLayerFormFactory%)
(JR.registerType "RTSLayerFormFactory" RTSLayerFormFactory%)

(define (RTSLayerFormFactory.jinit_0 this)
  (void))
(define (RTSLayerFormFactory.jnew_0)
  (define this (new RTSLayerFormFactory% [jclass "RTSLayerFormFactory"]))
  (RTSLayerFormFactory.jinit_0 this)
  this)



