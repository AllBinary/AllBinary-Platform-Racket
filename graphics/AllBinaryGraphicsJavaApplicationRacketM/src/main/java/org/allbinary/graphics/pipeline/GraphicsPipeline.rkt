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
;; package org.allbinary.graphics.pipeline

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BasicGraphicsPipeline.rkt")
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicGraphicsPipeline.rkt"))

(define GraphicsPipeline%
  (class BasicGraphicsPipeline%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.pipeline.GraphicsPipeline")
    (define/public (jm_rotateTheta_1 _aTheta)
    (let ([_newVector JR.null][_size JR.null][_secondPoint JR.null][_secondX JR.null][_secondY JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newVector (BasicArrayListD.jnew_0))
        (set! _size (JR.send (JR.get-field f_pointBasicArrayList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _secondPoint (JR.send (JR.get-field f_pointBasicArrayList this) jm_get_1 _index))
            (set! _secondX (- (* (JR.toDouble (JR.send _secondPoint jm_getX_0)) (cos _aTheta)) (* (JR.toDouble (JR.send _secondPoint jm_getY_0)) (sin _aTheta))))
            (set! _secondY (+ (* (JR.toDouble (JR.send _secondPoint jm_getX_0)) (sin _aTheta)) (* (JR.toDouble (JR.send _secondPoint jm_getY_0)) (cos _aTheta))))
            (set! _point (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.castIntegral 'INT _secondX) (JR.castIntegral 'INT _secondY)))
            (JR.send _newVector jm_add_1 _point))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_pointBasicArrayList this _newVector))))))
(define (GraphicsPipeline.jclassValue) GraphicsPipeline%)
(JR.registerType "GraphicsPipeline" GraphicsPipeline%)

(JR.registerClass! GraphicsPipeline% BasicGraphicsPipeline% #f)

(define (GraphicsPipeline.jinit_1 this _points)
  (BasicGraphicsPipeline.jinit_1 this _points)
    (let ()
      (let/ec jreturn
        (void))))
(define (GraphicsPipeline.jnew_1 _points)
  (JR.clinitChain BasicGraphicsPipeline%)
  (define this (new GraphicsPipeline% [jclass "GraphicsPipeline"]))
  (GraphicsPipeline.jinit_1 this _points)
  this)



