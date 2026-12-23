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

(define RTSLayerLogHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayerLogHelper")
    (define/public (jm_setClosestGeographicMapCellHistory_2 _associatedAdvancedRTSGameLayer _pathsList)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_trackTo_5 _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_turnTo_8 _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_doneMoving_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_closeEnough_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_movingLeft_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_movingRight_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_movingUp_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_movingDown_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_currentMoveEnded_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_evade_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_rotateLeft_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_rotateRight_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_handle_2 _associatedAdvancedRTSGameLayer _movementAngle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_noRotation_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_notOnPath_4 _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList)
    (let ()
      (let/ec jreturn (void))))))
(define (RTSLayerLogHelper.jclassValue) RTSLayerLogHelper%)
(JR.registerType "RTSLayerLogHelper" RTSLayerLogHelper%)

(define RTSLayerLogHelper.jcell_instance 'jnone)
(define (RTSLayerLogHelper.jstatic_instance)
  (when (eq? RTSLayerLogHelper.jcell_instance 'jnone) (set! RTSLayerLogHelper.jcell_instance (RTSLayerLogHelper.jnew_0)))
  RTSLayerLogHelper.jcell_instance)
(define (RTSLayerLogHelper.jsetstatic_instance value) (set! RTSLayerLogHelper.jcell_instance value))

(define (RTSLayerLogHelper.jinit_0 this)
  (void))
(define (RTSLayerLogHelper.jnew_0)
  (define this (new RTSLayerLogHelper% [jclass "RTSLayerLogHelper"]))
  (RTSLayerLogHelper.jinit_0 this)
  this)

(define (RTSLayerLogHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RTSLayerLogHelper.jstatic_instance)))))



