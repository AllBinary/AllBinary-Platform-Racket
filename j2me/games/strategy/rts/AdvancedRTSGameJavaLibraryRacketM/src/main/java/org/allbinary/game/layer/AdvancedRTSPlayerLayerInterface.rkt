#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./RTSPlayerLayerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./RTSPlayerLayerInterface.rkt"))

(define AdvancedRTSPlayerLayerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface")
    (define/public (jm_getAdvancedPlayerOwnedRTSLayers_0)
      (raise (JR.newException "AbstractMethodError" "getAdvancedPlayerOwnedRTSLayers")))
    (define/public (jm_isLocalPlayer_0)
      (raise (JR.newException "AbstractMethodError" "isLocalPlayer")))
    (define/public (jm_getGameType_0)
      (raise (JR.newException "AbstractMethodError" "getGameType")))
    (define/public (jm_getDecalBasicColor_0)
      (raise (JR.newException "AbstractMethodError" "getDecalBasicColor")))))
(define (AdvancedRTSPlayerLayerInterface.jclassValue) AdvancedRTSPlayerLayerInterface%)
(JR.registerType "AdvancedRTSPlayerLayerInterface" AdvancedRTSPlayerLayerInterface%)

(define (AdvancedRTSPlayerLayerInterface.jinit_0 this)
  (void))
(define (AdvancedRTSPlayerLayerInterface.jnew_0)
  (define this (new AdvancedRTSPlayerLayerInterface% [jclass "AdvancedRTSPlayerLayerInterface"]))
  (AdvancedRTSPlayerLayerInterface.jinit_0 this)
  this)



