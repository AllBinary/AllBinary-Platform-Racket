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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RTSLayerFormFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.RTSLayerFormFactoryInterface")
    (define/public (jm_getInstance_1 _rtsLayer)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (RTSLayerFormFactoryInterface.jclassValue) RTSLayerFormFactoryInterface%)
(JR.registerType "RTSLayerFormFactoryInterface" RTSLayerFormFactoryInterface%)

(define (RTSLayerFormFactoryInterface.jinit_0 this)
  (void))
(define (RTSLayerFormFactoryInterface.jnew_0)
  (define this (new RTSLayerFormFactoryInterface% [jclass "RTSLayerFormFactoryInterface"]))
  (RTSLayerFormFactoryInterface.jinit_0 this)
  this)



