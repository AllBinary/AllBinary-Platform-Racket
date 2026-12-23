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
;; package org.allbinary.graphics.j2me.workarea.tools

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Double.rkt")
(lazy-require ["../../../../../../org/allbinary/animation/VectorRotationGenerator.rkt" (VectorRotationGenerator.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define PointsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.PointsUtil")
    (define/public (jm_doTransforms_3 _pointVector _angle _fulcrumPoint)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (VectorRotationGenerator.jm_getInstance_0) jm_getListAtAngle_4 (JR.send _fulcrumPoint jm_getX_0) (JR.send _fulcrumPoint jm_getY_0) _pointVector (JR.send (AngleFactory.jm_getInstance_0) jm_getAt_1 (JR.i32 (JR.toIntegral _angle))))))))))
(define (PointsUtil.jclassValue) PointsUtil%)
(JR.registerType "PointsUtil" PointsUtil%)

(define PointsUtil.jcell_instance 'jnone)
(define (PointsUtil.jstatic_instance)
  (when (eq? PointsUtil.jcell_instance 'jnone) (set! PointsUtil.jcell_instance (PointsUtil.jnew_0)))
  PointsUtil.jcell_instance)
(define (PointsUtil.jsetstatic_instance value) (set! PointsUtil.jcell_instance value))

(define (PointsUtil.jinit_0 this)
  (void))
(define (PointsUtil.jnew_0)
  (define this (new PointsUtil% [jclass "PointsUtil"]))
  (PointsUtil.jinit_0 this)
  this)

(define (PointsUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PointsUtil.jstatic_instance)))))



