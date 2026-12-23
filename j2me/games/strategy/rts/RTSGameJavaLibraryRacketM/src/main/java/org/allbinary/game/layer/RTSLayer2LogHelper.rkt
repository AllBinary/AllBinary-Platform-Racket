#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RTSLayer2LogHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayer2LogHelper")
    (define/public (jm_steeringUp_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_steeringFireOrStop_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingAbove_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingChaseLeft_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingChaseRight_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingDown_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingChaseDown_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingChaseUp_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingLeft_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildingRight_0)
    (let ()
      (let/ec jreturn (void))))))
(define (RTSLayer2LogHelper.jclassValue) RTSLayer2LogHelper%)
(JR.registerType "RTSLayer2LogHelper" RTSLayer2LogHelper%)

(define RTSLayer2LogHelper.jcell_instance 'jnone)
(define (RTSLayer2LogHelper.jstatic_instance)
  (when (eq? RTSLayer2LogHelper.jcell_instance 'jnone) (set! RTSLayer2LogHelper.jcell_instance (RTSLayer2LogHelper.jnew_0)))
  RTSLayer2LogHelper.jcell_instance)
(define (RTSLayer2LogHelper.jsetstatic_instance value) (set! RTSLayer2LogHelper.jcell_instance value))

(define (RTSLayer2LogHelper.jinit_0 this)
  (void))
(define (RTSLayer2LogHelper.jnew_0)
  (define this (new RTSLayer2LogHelper% [jclass "RTSLayer2LogHelper"]))
  (RTSLayer2LogHelper.jinit_0 this)
  this)

(define (RTSLayer2LogHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RTSLayer2LogHelper.jstatic_instance)))))



