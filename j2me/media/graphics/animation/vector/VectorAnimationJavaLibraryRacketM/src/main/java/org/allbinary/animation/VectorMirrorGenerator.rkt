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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/graphics/pipeline/BasicGraphicsPipeline.rkt" (BasicGraphicsPipeline.jnew_1)])
(lazy-require ["../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(lazy-require ["./VectorAnimationUtil.rkt" (VectorAnimationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define VectorMirrorGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorMirrorGenerator")
    (field [f_logUtil JR.null])
    (field [f_vectorAnimationUtil JR.null])
    (define/public (jm_getInstance_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (vector? jp1)) (exact-integer? jp2))
         ((lambda (_points _width)
    (let ([_pointFactory JR.null][_pointBasicArrayList JR.null][_nextPoints JR.null][_size2 JR.null][_size JR.null][_pointsBasicArrayList JR.null][_index JR.null][_frame JR.null][_newPoints JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)
            (jreturn (JR.get-field f_NULL_INT_ARRAY_ARRAY_ARRAY (NullUtil.jm_getInstance_0)))))])
            (set! _pointFactory (PointFactory.jm_getInstance_0))
            (set! _pointBasicArrayList JR.null)
            (set! _nextPoints JR.null)
            (set! _size2 0)
            (set! _size (JR.length _points))
            (set! _pointsBasicArrayList (BasicArrayListS.jnew_1 _size))
            (begin
                (set! _frame 0)
                (let/ec jbreak (let jloop () (when (< _frame _size)
                    (let/ec jcontinue
                (set! _nextPoints (vector-ref _points _frame))
                (set! _size2 (JR.length _nextPoints))
                (set! _pointBasicArrayList (BasicArrayListS.jnew_1 _size2))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size2)
                        (let/ec jcontinue
                    (JR.send _pointBasicArrayList jm_add_1 (JR.send _pointFactory jm_createXY_2 (vector-ref (vector-ref _nextPoints _index) 0) (vector-ref (vector-ref _nextPoints _index) 1))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (JR.send _pointsBasicArrayList jm_add_1 _pointBasicArrayList))
                    (set! _frame (JR.i32 (+ _frame 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _points))
                    (let/ec jcontinue
                (JR.send _pointsBasicArrayList jm_add_1 (JR.send this jm_getInstance_2 (vector-ref (JR.get-field f_objectArray _pointsBasicArrayList) _index) _width)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _newPoints (JR.send (JR.get-field f_vectorAnimationUtil this) jm_toAnimationArrayFromListOfPointList_1 _pointsBasicArrayList))
            (jreturn _newPoints))))) jp1 jp2)]
        [else
         ((lambda (_pointBasicArrayList _width)
    (let ([_graphicsPipe JR.null])
      (let/ec jreturn
        (set! _graphicsPipe (BasicGraphicsPipeline.jnew_1 _pointBasicArrayList))
        (JR.send _graphicsPipe jm_createMatrix_0)
        (JR.send _graphicsPipe jm_mirror_1 _width)
        (jreturn (JR.send _graphicsPipe jm_getMatrix_0))))) jp1 jp2)]))))
(define (VectorMirrorGenerator.jclassValue) VectorMirrorGenerator%)
(JR.registerType "VectorMirrorGenerator" VectorMirrorGenerator%)

(define VectorMirrorGenerator.jcell_instance 'jnone)
(define (VectorMirrorGenerator.jstatic_instance)
  (when (eq? VectorMirrorGenerator.jcell_instance 'jnone) (set! VectorMirrorGenerator.jcell_instance (VectorMirrorGenerator.jnew_0)))
  VectorMirrorGenerator.jcell_instance)
(define (VectorMirrorGenerator.jsetstatic_instance value) (set! VectorMirrorGenerator.jcell_instance value))

(define (VectorMirrorGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_vectorAnimationUtil this (VectorAnimationUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (VectorMirrorGenerator.jnew_0)
  (define this (new VectorMirrorGenerator% [jclass "VectorMirrorGenerator"]))
  (VectorMirrorGenerator.jinit_0 this)
  this)

(define (VectorMirrorGenerator.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (VectorMirrorGenerator.jstatic_instance)))))



