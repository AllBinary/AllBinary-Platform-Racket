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
  "./RTSLayerLogHelper.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/PositionStrings.rkt" (PositionStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSLayerLogHelper.rkt"))

(define RTSLayerSelectedLogHelper%
  (class RTSLayerLogHelper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayerSelectedLogHelper")
    (field [f_logUtil JR.null])
    (field [f_commonSeps JR.null])
    (field [f_positionStrings JR.null])
    (field [f_TRACKTO_TURNTO JR.null])
    (define/override (jm_setClosestGeographicMapCellHistory_2 _associatedAdvancedRTSGameLayer _pathsList)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (CommonLabels.jm_getInstance_0)))
        (JR.send _stringBuffer jm_appendint_1 (JR.send _pathsList jm_size_0))
        (JR.send _stringBuffer jm_append_1 " -> ")
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _pathsList))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "selected: setClosestGeographicMapCellHistory"))))
    (define/override (jm_trackTo_5 _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _nextUnvisitedPathGeographicMapCellPosition))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DX_LABEL (JR.get-field f_positionStrings this)))
        (JR.send _stringBuffer jm_appendint_1 _dx)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DY_LABEL (JR.get-field f_positionStrings this)))
        (JR.send _stringBuffer jm_appendint_1 _dy)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 _reason)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "selected: trackTo"))))
    (define/override (jm_turnTo_8 _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle)
    (let ([_stringBuffer JR.null][_angleIncrement JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 " steering - ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DX_LABEL (JR.get-field f_positionStrings this)))
        (JR.send _stringBuffer jm_appendint_1 _dx)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DY_LABEL (JR.get-field f_positionStrings this)))
        (JR.send _stringBuffer jm_appendint_1 _dy)
        (JR.send _stringBuffer jm_append_1 " angle: ")
        (JR.send _stringBuffer jm_appendint_1 _angle)
        (JR.send _stringBuffer jm_append_1 " movementAngle: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_name _movementAngle))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_FORWARD_SLASH (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_appendshort_1 (JR.send _movementAngle jm_getValue_0))
        (when (not (JR.null? _angleInfo))
            (begin
            (set! _angleIncrement (JR.send (JR.send _angleInfo jm_getAngleIncrementInfo_0) jm_getAngleIncrement_0))
            (JR.send _stringBuffer jm_append_1 " angleIncrement: ")
            (JR.send _stringBuffer jm_appendshort_1 _angleIncrement)))
        (JR.send _stringBuffer jm_append_1 " Evading: ")
        (JR.send _stringBuffer jm_appendboolean_1 _evading)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_doneMoving_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - done moving 0,0") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_closeEnough_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - close enough") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_movingLeft_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - allow movingLeft") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_movingRight_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - allow movingRight") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_movingUp_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - allow movingUp") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_movingDown_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - allow movingDown") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_currentMoveEnded_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - correct angle, but movement not needed for current deltas so reseting movement angle") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_evade_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - evade") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_rotateLeft_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - rotating left") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_rotateRight_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - rotating right") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_handle_2 _associatedAdvancedRTSGameLayer _movementAngle)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - movementAngle: ") jm_append_1 (JR.get-field f_name _movementAngle)) jm_append_1 (JR.get-field f_FORWARD_SLASH (JR.get-field f_commonSeps this))) jm_appendshort_1 (JR.send _movementAngle jm_getValue_0)) jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_noRotation_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " steering - Do not rotate") jm_toString_0) this (JR.get-field f_TRACKTO_TURNTO this)))))
    (define/override (jm_notOnPath_4 _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList)
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_appendint_1 (JR.send _geographicMapCellHistory jm_getTotalVisited_0)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send _stringUtil jm_toString_1 _currentGeographicMapCellPosition)) jm_append_1 " - trying to move but not on path: ") jm_append_1 (JR.send _stringUtil jm_toString_1 _pathList)) jm_toString_0) this "turnTo"))))))
(define (RTSLayerSelectedLogHelper.jclassValue) RTSLayerSelectedLogHelper%)
(JR.registerType "RTSLayerSelectedLogHelper" RTSLayerSelectedLogHelper%)

(JR.registerClass! RTSLayerSelectedLogHelper% RTSLayerLogHelper% #f)

(define RTSLayerSelectedLogHelper.jcell_instanceC 'jnone)
(define (RTSLayerSelectedLogHelper.jstatic_instanceC)
  (JR.clinitChain RTSLayerLogHelper%)
  (when (eq? RTSLayerSelectedLogHelper.jcell_instanceC 'jnone) (set! RTSLayerSelectedLogHelper.jcell_instanceC (RTSLayerSelectedLogHelper.jnew_0)))
  RTSLayerSelectedLogHelper.jcell_instanceC)
(define (RTSLayerSelectedLogHelper.jsetstatic_instanceC value)
  (JR.clinitChain RTSLayerLogHelper%) (set! RTSLayerSelectedLogHelper.jcell_instanceC value))

(define (RTSLayerSelectedLogHelper.jinit_0 this)
  (RTSLayerLogHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_positionStrings this (PositionStrings.jm_getInstance_0))
    (set-field! f_TRACKTO_TURNTO this "trackTo:turnTo")
  (void))
(define (RTSLayerSelectedLogHelper.jnew_0)
  (JR.clinitChain RTSLayerLogHelper%)
  (define this (new RTSLayerSelectedLogHelper% [jclass "RTSLayerSelectedLogHelper"]))
  (RTSLayerSelectedLogHelper.jinit_0 this)
  this)

(define (RTSLayerSelectedLogHelper.jm_getInstance_0)
  (JR.clinitChain RTSLayerLogHelper%)
    (let ()
      (let/ec jreturn
        (jreturn (RTSLayerSelectedLogHelper.jstatic_instanceC)))))



