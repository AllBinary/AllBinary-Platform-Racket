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
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./WaypointRunnableLogHelper.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./WaypointRunnableLogHelper.rkt"))

(define WaypointRunnableSelectedLogHelper%
  (class WaypointRunnableLogHelper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/override (jm_start_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 (JR.get-field f_START_RUNNABLE (JR.get-field f_commonStrings this))) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))))
    (define/override (jm_end_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _pathFindingLayerInterface jm_getName_0)) jm_append_1 (JR.get-field f_END_RUNNABLE (JR.get-field f_commonStrings this))) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))))))
(define (WaypointRunnableSelectedLogHelper.jclassValue) WaypointRunnableSelectedLogHelper%)
(JR.registerType "WaypointRunnableSelectedLogHelper" WaypointRunnableSelectedLogHelper%)

(JR.registerClass! WaypointRunnableSelectedLogHelper% WaypointRunnableLogHelper% #f)

(define WaypointRunnableSelectedLogHelper.jcell_instanceC 'jnone)
(define (WaypointRunnableSelectedLogHelper.jstatic_instanceC)
  (JR.clinitChain WaypointRunnableLogHelper%)
  (when (eq? WaypointRunnableSelectedLogHelper.jcell_instanceC 'jnone) (set! WaypointRunnableSelectedLogHelper.jcell_instanceC (WaypointRunnableSelectedLogHelper.jnew_0)))
  WaypointRunnableSelectedLogHelper.jcell_instanceC)
(define (WaypointRunnableSelectedLogHelper.jsetstatic_instanceC value)
  (JR.clinitChain WaypointRunnableLogHelper%) (set! WaypointRunnableSelectedLogHelper.jcell_instanceC value))

(define (WaypointRunnableSelectedLogHelper.jinit_0 this)
  (WaypointRunnableLogHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (WaypointRunnableSelectedLogHelper.jnew_0)
  (JR.clinitChain WaypointRunnableLogHelper%)
  (define this (new WaypointRunnableSelectedLogHelper% [jclass "WaypointRunnableSelectedLogHelper"]))
  (WaypointRunnableSelectedLogHelper.jinit_0 this)
  this)

(define (WaypointRunnableSelectedLogHelper.jm_getInstance_0)
  (JR.clinitChain WaypointRunnableLogHelper%)
    (let ()
      (let/ec jreturn
        (jreturn (WaypointRunnableSelectedLogHelper.jstatic_instanceC)))))



