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
  "../../../../../../java/lang/Integer.rkt"
  "../../../../../../java/lang/Double.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/workarea/WorkAreaJPanel.rkt" (WorkAreaJPanel.jm_getDocument_0)])
(lazy-require ["../../../../../../org/allbinary/math/PositionStrings.rkt" (PositionStrings.jm_getInstance_0)])
(lazy-require ["./PointsUtil.rkt" (PointsUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define PointsDomUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil")
    (field [f_LINES JR.null])
    (field [f_POINTONE JR.null])
    (field [f_POINTTWO JR.null])
    (field [f_ROTATEDPOINTONE JR.null])
    (field [f_ROTATEDPOINTTWO JR.null])
    (field [f_LINE JR.null])
    (define/public (jm_toDom_2 _canvasDom _pointVector)
    (let ([_tempPointVector JR.null][_document JR.null][_linesNode JR.null][_size2 JR.null][_size JR.null][_firstPoint JR.null][_rotatedFirstPoint JR.null][_index JR.null][_lineNode JR.null][_rotatedSecondPoint JR.null][_secondPoint JR.null][_pointOneNode JR.null][_pointTwoNode JR.null][_rotatedPointOneNode JR.null][_rotatedPointTwoNode JR.null])
      (let/ec jreturn
        (set! _tempPointVector (JR.send (PointsUtil.jm_getInstance_0) jm_doTransforms_3 _pointVector (JR.send _canvasDom jm_getAngle_0) (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send (JR.send _canvasDom jm_getDimension_0) jm_getWidth_0) (JR.send (JR.send _canvasDom jm_getDimension_0) jm_getHeight_0))))
        (set! _document (WorkAreaJPanel.jm_getDocument_0))
        (set! _linesNode (JR.send _document jm_createElement_1 (JR.get-field f_LINES this)))
        (set! _size2 (JR.send _tempPointVector jm_size_0))
        (set! _size (JR.send _pointVector jm_size_0))
        (set! _firstPoint JR.null)
        (set! _rotatedFirstPoint JR.null)
        (set! _index 0)
        (when (and (< _index _size) (< _index _size2))
            (begin
            (set! _rotatedFirstPoint (JR.send _tempPointVector jm_get_1 _index))
            (set! _firstPoint (JR.send _pointVector jm_get_1 _index))
            (set! _index (JR.i32 (+ _index 1)))))
        (let/ec jbreak (let jloop () (when (and (< _index _size) (< _index _size2))
                (let/ec jcontinue
            (set! _lineNode (JR.send _document jm_createElement_1 (JR.get-field f_LINE this)))
            (set! _rotatedSecondPoint (JR.send _tempPointVector jm_get_1 _index))
            (set! _secondPoint (JR.send _pointVector jm_get_1 _index))
            (set! _pointOneNode (JR.send this jm_getPointNode_2 _firstPoint (JR.get-field f_POINTONE this)))
            (set! _pointTwoNode (JR.send this jm_getPointNode_2 _secondPoint (JR.get-field f_POINTTWO this)))
            (set! _rotatedPointOneNode (JR.send this jm_getPointNode_2 _rotatedFirstPoint (JR.get-field f_ROTATEDPOINTONE this)))
            (set! _rotatedPointTwoNode (JR.send this jm_getPointNode_2 _rotatedSecondPoint (JR.get-field f_ROTATEDPOINTTWO this)))
            (JR.send _lineNode jm_appendChild_1 _pointOneNode)
            (JR.send _lineNode jm_appendChild_1 _pointTwoNode)
            (JR.send _lineNode jm_appendChild_1 _rotatedPointOneNode)
            (JR.send _lineNode jm_appendChild_1 _rotatedPointTwoNode)
            (set! _firstPoint _secondPoint)
            (set! _rotatedFirstPoint _rotatedSecondPoint)
            (JR.send _linesNode jm_appendChild_1 _lineNode)
            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
        (jreturn _linesNode))))
    (define/public (jm_getPointNode_2 _point _pointName)
    (let ([_document JR.null][_pointNode JR.null][_xNode JR.null][_xTextNode JR.null][_yNode JR.null][_yTextNode JR.null])
      (let/ec jreturn
        (set! _document (WorkAreaJPanel.jm_getDocument_0))
        (set! _pointNode (JR.send _document jm_createElement_1 _pointName))
        (set! _xNode (JR.send _document jm_createElement_1 (JR.get-field f_X (PositionStrings.jm_getInstance_0))))
        (set! _xTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send _point jm_getX_0))))
        (JR.send _xNode jm_appendChild_1 _xTextNode)
        (set! _yNode (JR.send _document jm_createElement_1 (JR.get-field f_Y (PositionStrings.jm_getInstance_0))))
        (set! _yTextNode (JR.send _document jm_createTextNode_1 (JR.str (JR.send _point jm_getY_0))))
        (JR.send _yNode jm_appendChild_1 _yTextNode)
        (JR.send _pointNode jm_appendChild_1 _xNode)
        (JR.send _pointNode jm_appendChild_1 _yNode)
        (jreturn _pointNode))))))
(define (PointsDomUtil.jclassValue) PointsDomUtil%)
(JR.registerType "PointsDomUtil" PointsDomUtil%)

(define PointsDomUtil.jcell_instance 'jnone)
(define (PointsDomUtil.jstatic_instance)
  (when (eq? PointsDomUtil.jcell_instance 'jnone) (set! PointsDomUtil.jcell_instance (PointsDomUtil.jnew_0)))
  PointsDomUtil.jcell_instance)
(define (PointsDomUtil.jsetstatic_instance value) (set! PointsDomUtil.jcell_instance value))

(define (PointsDomUtil.jinit_0 this)
    (set-field! f_LINES this "lines")
    (set-field! f_POINTONE this "pointOne")
    (set-field! f_POINTTWO this "pointTwo")
    (set-field! f_ROTATEDPOINTONE this "rotatedPointOne")
    (set-field! f_ROTATEDPOINTTWO this "rotatedPointTwo")
    (set-field! f_LINE this "line")
  (void))
(define (PointsDomUtil.jnew_0)
  (define this (new PointsDomUtil% [jclass "PointsDomUtil"]))
  (PointsDomUtil.jinit_0 this)
  this)

(define (PointsDomUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PointsDomUtil.jstatic_instance)))))



