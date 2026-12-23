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
  "../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable.rkt" (NullInitUpdatePaintable.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt"))

(define RTSLayerInfoPaintable%
  (class InitUpdatePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayerInfoPaintable")
    (field [f_initUpdatePaintable JR.null])
    (define/override (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_initUpdatePaintable this) jm_update_0))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_initUpdatePaintable this) jm_paint_1 _graphics))))
    (define/public (jm_updateRTSLayerInfoInit_1 _hudPaintable)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_initUpdatePaintable this _hudPaintable))))
    (define/public (jm_updateRTSLayerInfoSelection_1 _hudPaintable)
    (let ()
      (let/ec jreturn
        (JR.send _hudPaintable jm_updateSelectionInfo_0)
        (JR.set-field! f_initUpdatePaintable this _hudPaintable))))))
(define (RTSLayerInfoPaintable.jclassValue) RTSLayerInfoPaintable%)
(JR.registerType "RTSLayerInfoPaintable" RTSLayerInfoPaintable%)

(JR.registerClass! RTSLayerInfoPaintable% InitUpdatePaintable% #f)

(define (RTSLayerInfoPaintable.jinit_0 this)
  (InitUpdatePaintable.jinit_0 this)
    (set-field! f_initUpdatePaintable this (NullInitUpdatePaintable.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (RTSLayerInfoPaintable.jnew_0)
  (JR.clinitChain InitUpdatePaintable%)
  (define this (new RTSLayerInfoPaintable% [jclass "RTSLayerInfoPaintable"]))
  (RTSLayerInfoPaintable.jinit_0 this)
  this)



