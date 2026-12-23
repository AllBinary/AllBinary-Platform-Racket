#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WorkWaypoint.rkt" (WorkWaypoint.jstatic_ID)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["./RTSLayerUtil.rkt" (RTSLayerUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define AdvancedRTSLayerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.AdvancedRTSLayerUtil")
    (define/public (jm_createFakeRTSLayerHashtable_1 _baseRaceTrackGeographicMap)
    (let ([_hashtable JR.null])
      (let/ec jreturn
        (set! _hashtable (JR.send (RTSLayerUtil.jm_getInstance_0) jm_createFakeRTSLayerHashtable_1 _baseRaceTrackGeographicMap))
        (JR.send _hashtable jm_put_2 (WorkWaypoint.jstatic_ID) (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 50))
        (jreturn _hashtable))))))
(define (AdvancedRTSLayerUtil.jclassValue) AdvancedRTSLayerUtil%)
(JR.registerType "AdvancedRTSLayerUtil" AdvancedRTSLayerUtil%)

(define AdvancedRTSLayerUtil.jcell_instance 'jnone)
(define (AdvancedRTSLayerUtil.jstatic_instance)
  (when (eq? AdvancedRTSLayerUtil.jcell_instance 'jnone) (set! AdvancedRTSLayerUtil.jcell_instance (AdvancedRTSLayerUtil.jnew_0)))
  AdvancedRTSLayerUtil.jcell_instance)
(define (AdvancedRTSLayerUtil.jsetstatic_instance value) (set! AdvancedRTSLayerUtil.jcell_instance value))

(define (AdvancedRTSLayerUtil.jinit_0 this)
  (void))
(define (AdvancedRTSLayerUtil.jnew_0)
  (define this (new AdvancedRTSLayerUtil% [jclass "AdvancedRTSLayerUtil"]))
  (AdvancedRTSLayerUtil.jinit_0 this)
  this)

(define (AdvancedRTSLayerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvancedRTSLayerUtil.jstatic_instance)))))



