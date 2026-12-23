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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHudCompositeInterface.rkt"
  "../../../../org/allbinary/game/input/BuildMenuCompositeInterface.rkt"
  "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.rkt"
  "../../../../org/allbinary/game/input/PlayerGameInputCompositeInterface.rkt"
  "../../../../org/allbinary/game/tick/TickableInterface.rkt"
  "./PathFindingLayerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHudCompositeInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/BuildMenuCompositeInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/PlayerGameInputCompositeInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/tick/TickableInterface.rkt"))
(provide (all-from-out "./PathFindingLayerInterface.rkt"))

(define RTSPlayerLayerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSPlayerLayerInterface")
    (define/public (jm_getCapital_0)
      (raise (JR.newException "AbstractMethodError" "getCapital")))
    (define/public (jm_getRTSFormInput_0)
      (raise (JR.newException "AbstractMethodError" "getRTSFormInput")))
    (define/public (jm_add_1 _sound)
      (raise (JR.newException "AbstractMethodError" "add")))
    (define/public (jm_getPlayerOwnedRTSLayers_0)
      (raise (JR.newException "AbstractMethodError" "getPlayerOwnedRTSLayers")))
    (define/public (jm_implmentsArtificialIntelligenceCompositeInterface_0)
      (raise (JR.newException "AbstractMethodError" "implmentsArtificialIntelligenceCompositeInterface")))))
(define (RTSPlayerLayerInterface.jclassValue) RTSPlayerLayerInterface%)
(JR.registerType "RTSPlayerLayerInterface" RTSPlayerLayerInterface%)

(define (RTSPlayerLayerInterface.jinit_0 this)
  (void))
(define (RTSPlayerLayerInterface.jnew_0)
  (define this (new RTSPlayerLayerInterface% [jclass "RTSPlayerLayerInterface"]))
  (RTSPlayerLayerInterface.jinit_0 this)
  this)



