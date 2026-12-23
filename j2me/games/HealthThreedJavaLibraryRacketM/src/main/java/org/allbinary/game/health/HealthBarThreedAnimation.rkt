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
;; package org.allbinary.game.health

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./HealthBarAnimation.rkt")
(lazy-require ["../../../../min3d/objectPrimitives/Rectangle.rkt" (Rectangle.jnew_5)])
(lazy-require ["../../../../org/allbinary/graphics/threed/min3d/renderer/Object3dProcessorUtil.rkt" (Object3dProcessorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./HealthBarAnimation.rkt"))

(define HealthBarThreedAnimation%
  (class HealthBarAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.health.HealthBarThreedAnimation")
    (field [f_rectangle JR.null])
    (field [f_object3dProcessor JR.null])
    (define/public (jm_updateColor_0)
    (let ([_colorBufferList JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _colorBufferList (JR.send (JR.send (JR.get-field f_rectangle this) jm_getVertices_0) jm_getColor4BufferList_0))
        (set! _size (JR.send _colorBufferList jm_size_0))
        (begin
            (set! _index _size)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send _colorBufferList jm_set_2 _index (JR.get-field f_basicColor this))) (jloop))))))))
    (define/public (jm_updateSize_0)
    (let ([_number3dBufferList JR.null][_width JR.null][_height JR.null][_segsH JR.null][_segsW JR.null][_row JR.null][_col JR.null][_w JR.null][_h JR.null][_width5 JR.null][_height5 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _number3dBufferList (JR.send (JR.send (JR.get-field f_rectangle this) jm_getVertices_0) jm_getPointsOnFacesNumber3dBufferList_0))
        (set! _width (JR.get-field f_x2 this))
        (set! _height (JR.i32 (* (JR.get-field f_thickness this) 2)))
        (set! _segsH 1)
        (set! _segsW 1)
        (set! _row 0)
        (set! _col 0)
        (set! _w (JR.f32 (JR.idiv _width _segsW)))
        (set! _h (JR.f32 (JR.idiv _height _segsH)))
        (set! _width5 (JR.f32 (JR.fdiv (JR.f32 _width) (JR.f32 2.0))))
        (set! _height5 (JR.f32 (JR.fdiv (JR.f32 _height) (JR.f32 2.0))))
        (set! _index 0)
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (<= _row _segsH)
                (let/ec jcontinue
            (begin
                (set! _col 0)
                (let/ec jbreak (let jloop () (when (<= _col _segsW)
                    (let/ec jcontinue
                (JR.send _number3dBufferList jm_set_4 (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue) (JR.f32 (- (JR.f32 (* (JR.f32 _col) _w)) _width5)) (JR.f32 (- (JR.f32 (* (JR.f32 _row) _h)) _height5)) (JR.f32 0.0)))
                    (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop))))))))
    (define/override (jm_onHealthChange_1 _newX2)
    (let ()
      (let/ec jreturn
        (super jm_onHealthChange_1 _newX2)
        (JR.send this jm_updateColor_0)
        (JR.send this jm_updateSize_0))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ([_openGLESGraphics JR.null][_gl JR.null][_viewPosition JR.null][_positionNumber3d JR.null])
      (let/ec jreturn
        (set! _openGLESGraphics _graphics)
        (set! _gl (JR.send _openGLESGraphics jm_getGl10_0))
        (set! _viewPosition (JR.send (JR.get-field f_allbinaryLayer this) jm_getViewPosition_0))
        (set! _positionNumber3d (JR.send (JR.get-field f_rectangle this) jm_getPosition_0))
        (JR.set-field! f_x _positionNumber3d (JR.d2i (- (JR.f32 (JR.send _viewPosition jm_getX_0)))))
        (JR.set-field! f_z _positionNumber3d (JR.d2i (- (JR.f32 (JR.send _viewPosition jm_getY_0)))))
        (JR.set-field! f_y _positionNumber3d (JR.i32 (+ (JR.send _viewPosition jm_getZ_0) (JR.send (JR.get-field f_allbinaryLayer this) jm_getHeight_0))))
        (JR.send (JR.get-field f_object3dProcessor this) jm_drawObject_2 _gl (JR.get-field f_rectangle this)))))))
(define (HealthBarThreedAnimation.jclassValue) HealthBarThreedAnimation%)
(JR.registerType "HealthBarThreedAnimation" HealthBarThreedAnimation%)

(JR.registerClass! HealthBarThreedAnimation% HealthBarAnimation% #f)

(define (HealthBarThreedAnimation.jinit_2 this _layerInterface _location)
  (HealthBarAnimation.jinit_2 this _layerInterface _location)
    
    (set-field! f_basicColorFactory this (BasicColorFactory.jm_getInstance_0))
    (set-field! f_object3dProcessor this (JR.send (Object3dProcessorUtil.jm_getInstance_0) jm_getInstanceObject3dProcessor_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_basicColor this (JR.get-field f_GREEN (JR.get-field f_basicColorFactory this)))
        (JR.set-field! f_colorP this (JR.valueCall (JR.get-field f_basicColor this) 'jm_intValue_0))
        (JR.set-field! f_rectangle this (Rectangle.jnew_5 0 0 1 1 (JR.get-field f_basicColor this)))
        (JR.send (JR.get-field f_rectangle this) jm_setDoubleSidedEnabled_1 #t)
        (JR.send (JR.get-field f_rectangle this) jm_setNormalsEnabled_1 #f)
        (JR.send (JR.get-field f_rectangle this) jm_setTexturesEnabled_1 #f))))
(define (HealthBarThreedAnimation.jnew_2 _layerInterface _location)
  (JR.clinitChain HealthBarAnimation%)
  (define this (new HealthBarThreedAnimation% [jclass "HealthBarThreedAnimation"]))
  (HealthBarThreedAnimation.jinit_2 this _layerInterface _location)
  this)



