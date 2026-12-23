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
;; package org.allbinary.animation.vector

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem.rkt" (LinesGraphicItem.jm_getStaticName_0)])
(lazy-require ["../../../../org/allbinary/graphics/j2me/workarea/tools/Points.rkt" (Points.jnew_0)])
(lazy-require ["../../../../org/allbinary/graphics/pipeline/BasicGraphicsPipeline.rkt" (BasicGraphicsPipeline.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define VectorCenterGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.vector.VectorCenterGenerator")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_minX 0])
    (field [f_minY 0])
    (field [f_maxX 0])
    (field [f_maxY 0])
    (field [f_dx 0])
    (field [f_dy 0])
    (field [f_width 0])
    (field [f_height 0])
    (define/public (jm_calculate_1 _hashMap)
    (let ([_graphicItemArray JR.null][_size JR.null][_item JR.null][_index JR.null][_max JR.null][_middle JR.null][_commonLabels JR.null][_s JR.null][_currentMiddleX JR.null][_currentMiddleY JR.null])
      (let/ec jreturn
        (set! _graphicItemArray (JR.send (JR.send _hashMap jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (JR.send _hashMap jm_get_1 (vector-ref _graphicItemArray _index)))
            (when (eq? (JR.send _item jm_getName_0) (LinesGraphicItem.jm_getStaticName_0))
                (begin
                (JR.send this jm_getInstance_1 (JR.send (JR.send _item jm_getPointsInterface_0) jm_getPoints_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "minX: " (JR.str (JR.get-field f_minX this))) " minY: ") (JR.str (JR.get-field f_minY this))) " maxX: ") (JR.str (JR.get-field f_maxX this))) " maxY: ") (JR.str (JR.get-field f_maxY this))) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))
        (JR.send this jm_setWidth_1 (JR.i32 (- (JR.get-field f_maxX this) (JR.get-field f_minX this))))
        (JR.send this jm_setHeight_1 (JR.i32 (- (JR.get-field f_maxY this) (JR.get-field f_minY this))))
        (set! _max (JR.send this jm_getWidth_0))
        (when (> (JR.send this jm_getHeight_0) _max)
            (begin
            (set! _max (JR.send this jm_getHeight_0))))
        (set! _middle (JR.idiv _max 2))
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _s (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels)) jm_appendint_1 (JR.send this jm_getWidth_0)) jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels)) jm_appendint_1 (JR.send this jm_getHeight_0)) jm_append_1 " max: ") jm_appendint_1 _max) jm_append_1 " middle: ") jm_appendint_1 _middle) jm_toString_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 _s this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))
        (set! _currentMiddleX (JR.i32 (+ (JR.get-field f_minX this) (JR.idiv (JR.send this jm_getWidth_0) 2))))
        (set! _currentMiddleY (JR.i32 (+ (JR.get-field f_minY this) (JR.idiv (JR.send this jm_getHeight_0) 2))))
        (JR.set-field! f_dx this (JR.i32 (- _middle _currentMiddleX)))
        (JR.set-field! f_dy this (JR.i32 (- _middle _currentMiddleY))))))
    (define/public (jm_transform_1 _hashMap)
    (let ([_graphicItemArray JR.null][_size JR.null][_item JR.null][_list JR.null][_newPoints JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_calculate_1 _hashMap)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 " dx: ") jm_appendint_1 (JR.get-field f_dx this)) jm_append_1 " dy: ") jm_appendint_1 (JR.get-field f_dy this)) jm_toString_0) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))
        (set! _graphicItemArray (JR.send (JR.send _hashMap jm_keySet_0) jm_toArray_0))
        (set! _size (JR.length _graphicItemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (JR.send _hashMap jm_get_1 (vector-ref _graphicItemArray _index)))
            (set! _list (VectorCenterGenerator.jm_translate_3 (JR.send (JR.send _item jm_getPointsInterface_0) jm_getPoints_0) (JR.get-field f_dx this) (JR.get-field f_dy this)))
            (set! _newPoints (Points.jnew_0))
            (JR.send _newPoints jm_addPoints_1 _list)
            (JR.send _item jm_setPointsInterface_1 _newPoints))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getInstance_1 _pointVector)
    (let ([_size JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)) _e)
            (raise _e)))])
            (set! _size (JR.send _pointVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _point (JR.send _pointVector jm_get_1 _index))
                (when (< (JR.send _point jm_getX_0) (JR.get-field f_minX this))
                    (begin
                    (JR.set-field! f_minX this (JR.send _point jm_getX_0))))
                (when (> (JR.send _point jm_getX_0) (JR.get-field f_maxX this))
                    (begin
                    (JR.set-field! f_maxX this (JR.send _point jm_getX_0))))
                (when (< (JR.send _point jm_getY_0) (JR.get-field f_minY this))
                    (begin
                    (JR.set-field! f_minY this (JR.send _point jm_getY_0))))
                (when (> (JR.send _point jm_getY_0) (JR.get-field f_maxY this))
                    (begin
                    (JR.set-field! f_maxY this (JR.send _point jm_getY_0)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))
    (define/public (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_setWidth_1 _width)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width))))
    (define/public (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_setHeight_1 _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_height this _height))))))
(define (VectorCenterGenerator.jclassValue) VectorCenterGenerator%)
(JR.registerType "VectorCenterGenerator" VectorCenterGenerator%)

(define (VectorCenterGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_minX this (Integer.jstatic_MAX_VALUE))
    (set-field! f_minY this (Integer.jstatic_MAX_VALUE))
    (set-field! f_maxX this (Integer.jstatic_MIN_VALUE))
    (set-field! f_maxY this (Integer.jstatic_MIN_VALUE))
    (set-field! f_dx this 0)
    (set-field! f_dy this 0)
    
    
    (let ()
      (let/ec jreturn (void))))
(define (VectorCenterGenerator.jnew_0)
  (define this (new VectorCenterGenerator% [jclass "VectorCenterGenerator"]))
  (VectorCenterGenerator.jinit_0 this)
  this)

(define (VectorCenterGenerator.jm_translate_3 _list _x _y)
    (let ([_graphicsPipe JR.null])
      (let/ec jreturn
        (set! _graphicsPipe (BasicGraphicsPipeline.jnew_1 _list))
        (JR.send _graphicsPipe jm_createMatrix_0)
        (JR.send _graphicsPipe jm_translate_2 _x _y)
        (jreturn (JR.send _graphicsPipe jm_getMatrix_0)))))



