#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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

(define BasicLayerPlacement%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.BasicLayerPlacement")
    (field [f_layerType JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (define/public (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_getLayerType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_layerType this)))))
    (define/public (jm_setLayerType_1 _layerType)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layerType this _layerType))))))
(define (BasicLayerPlacement.jclassValue) BasicLayerPlacement%)
(JR.registerType "BasicLayerPlacement" BasicLayerPlacement%)

(define (BasicLayerPlacement.jinit_3 this _layerType _width _height)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layerType this _layerType)
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height))))
(define (BasicLayerPlacement.jnew_3 _layerType _width _height)
  (define this (new BasicLayerPlacement% [jclass "BasicLayerPlacement"]))
  (BasicLayerPlacement.jinit_3 this _layerType _width _height)
  this)



