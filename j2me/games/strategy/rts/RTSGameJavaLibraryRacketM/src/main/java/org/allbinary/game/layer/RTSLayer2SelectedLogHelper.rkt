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
  "../../../../allbinary_java.rkt"
  "./RTSLayer2LogHelper.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSLayer2LogHelper.rkt"))

(define RTSLayer2SelectedLogHelper%
  (class RTSLayer2LogHelper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayer2SelectedLogHelper")
    (field [f_logUtil JR.null])
    (field [f_TRACK_TO_FIRE_OR_MOVE JR.null])
    (field [f_BUILDING_CHASE JR.null])
    (define/override (jm_steeringUp_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " steering - Up") jm_toString_0) this (JR.get-field f_TRACK_TO_FIRE_OR_MOVE this)))))
    (define/override (jm_steeringFireOrStop_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " steering - Fire/All Stop") jm_toString_0) this (JR.get-field f_TRACK_TO_FIRE_OR_MOVE this)))))
    (define/override (jm_buildingAbove_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " Building Above") jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))
    (define/override (jm_buildingChaseLeft_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " steering - Going Left: ") jm_appendint_1 _angle) jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))
    (define/override (jm_buildingChaseRight_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " steering - Going Right: ") jm_appendint_1 _angle) jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))
    (define/override (jm_buildingDown_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " Building Below") jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))
    (define/override (jm_buildingChaseDown_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " steering - Going Down: ") jm_appendint_1 _angle) jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))
    (define/override (jm_buildingChaseUp_2 _pathFindingLayerInterface _angle)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " steering - Going Up: ") jm_appendint_1 _angle) jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))
    (define/public (jm_buildingLeft_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " Building Left") jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))
    (define/public (jm_buildingRight_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 " Building Right") jm_toString_0) this (JR.get-field f_BUILDING_CHASE this)))))))
(define (RTSLayer2SelectedLogHelper.jclassValue) RTSLayer2SelectedLogHelper%)
(JR.registerType "RTSLayer2SelectedLogHelper" RTSLayer2SelectedLogHelper%)

(JR.registerClass! RTSLayer2SelectedLogHelper% RTSLayer2LogHelper% #f)

(define RTSLayer2SelectedLogHelper.jcell_instanceC 'jnone)
(define (RTSLayer2SelectedLogHelper.jstatic_instanceC)
  (JR.clinitChain RTSLayer2LogHelper%)
  (when (eq? RTSLayer2SelectedLogHelper.jcell_instanceC 'jnone) (set! RTSLayer2SelectedLogHelper.jcell_instanceC (RTSLayer2SelectedLogHelper.jnew_0)))
  RTSLayer2SelectedLogHelper.jcell_instanceC)
(define (RTSLayer2SelectedLogHelper.jsetstatic_instanceC value)
  (JR.clinitChain RTSLayer2LogHelper%) (set! RTSLayer2SelectedLogHelper.jcell_instanceC value))

(define (RTSLayer2SelectedLogHelper.jinit_0 this)
  (RTSLayer2LogHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_TRACK_TO_FIRE_OR_MOVE this "trackTo:fireOrMove")
    (set-field! f_BUILDING_CHASE this "buildingChase")
  (void))
(define (RTSLayer2SelectedLogHelper.jnew_0)
  (JR.clinitChain RTSLayer2LogHelper%)
  (define this (new RTSLayer2SelectedLogHelper% [jclass "RTSLayer2SelectedLogHelper"]))
  (RTSLayer2SelectedLogHelper.jinit_0 this)
  this)

(define (RTSLayer2SelectedLogHelper.jm_getInstance_0)
  (JR.clinitChain RTSLayer2LogHelper%)
    (let ()
      (let/ec jreturn
        (jreturn (RTSLayer2SelectedLogHelper.jstatic_instanceC)))))



