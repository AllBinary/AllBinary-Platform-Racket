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
;; package org.allbinary.opengles

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/nio/Buffer.rkt"
  "../../../java/nio/ByteBuffer.rkt"
  "../../../java/nio/ByteOrder.rkt"
  "../../../java/nio/FloatBuffer.rkt")
(provide (all-defined-out))

(define GLUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.opengles.GLUtil")
    (field [f_BYTES_PER_FLOAT 0])
    (field [f_NULL_FLOAT_BUFFER JR.null])
    (define/public (jm_makeFloatBuffer3_3 _p_a _p_b _p_c)
    (let ([_b JR.null][_buffer JR.null])
      (let/ec jreturn
        (set! _b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* 3 (JR.get-field f_BYTES_PER_FLOAT this)))))
        (JR.send _b jm_order_1 (ByteOrder.jm_nativeOrder_0))
        (set! _buffer (JR.send _b jm_asFloatBuffer_0))
        (JR.send _buffer jm_put_1 _p_a)
        (JR.send _buffer jm_put_1 _p_b)
        (JR.send _buffer jm_put_1 _p_c)
        (JR.send this jm_position_2 _buffer 0)
        (jreturn _buffer))))
    (define/public (jm_makeFloatBuffer4_4 _p_a _p_b _p_c _p_d)
    (let ([_b JR.null][_buffer JR.null])
      (let/ec jreturn
        (set! _b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* 4 (JR.get-field f_BYTES_PER_FLOAT this)))))
        (JR.send _b jm_order_1 (ByteOrder.jm_nativeOrder_0))
        (set! _buffer (JR.send _b jm_asFloatBuffer_0))
        (JR.send _buffer jm_put_1 _p_a)
        (JR.send _buffer jm_put_1 _p_b)
        (JR.send _buffer jm_put_1 _p_c)
        (JR.send _buffer jm_put_1 _p_d)
        (JR.send this jm_position_2 _buffer 0)
        (jreturn _buffer))))
    (define/public (jm_makeFloatBuffer_1 _byteBuffer)
    (let ([_b JR.null][_buffer JR.null][_unsigned JR.null][_v JR.null])
      (let/ec jreturn
        (set! _b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.send _byteBuffer jm_limit_0) (JR.get-field f_BYTES_PER_FLOAT this)))))
        (JR.send _b jm_order_1 (ByteOrder.jm_nativeOrder_0))
        (set! _buffer (JR.send _b jm_asFloatBuffer_0))
        (set! _unsigned 0)
        (set! _v 0.0)
        (let/ec jbreak (let jloop () (when (JR.send _byteBuffer jm_hasRemaining_0)
                (let/ec jcontinue
            (set! _unsigned (bitwise-and (JR.castIntegral 'INT (JR.send _byteBuffer jm_get_0)) #xFF))
            (set! _v (JR.f32 (JR.fdiv (JR.f32 _unsigned) (JR.f32 255.0))))
            (JR.send _buffer jm_put_1 _v)) (jloop))))
        (JR.send this jm_position_2 _buffer 0)
        (jreturn _buffer))))
    (define/public (jm_position_2 _buffer _newPosition)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send _buffer jm_position_1 _newPosition)))))
    (define/public (jm_rotateUVs_4 _uvs _angleDegrees _pivotU _pivotV)
    (let ([_angleRad JR.null][_cosA JR.null][_sinA JR.null][_u JR.null][_v JR.null][_du JR.null][_dv JR.null][_ru JR.null][_rv JR.null][_i JR.null])
      (let/ec jreturn
        (set! _angleRad (toRadians (JR.toDouble _angleDegrees)))
        (set! _cosA (cos _angleRad))
        (set! _sinA (sin _angleRad))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _uvs))
                (let/ec jcontinue
            (set! _u (vector-ref _uvs _i))
            (set! _v (vector-ref _uvs (JR.i32 (+ _i 1))))
            (set! _du (JR.f32 (- _u _pivotU)))
            (set! _dv (JR.f32 (- _v _pivotV)))
            (set! _ru (JR.f32 (+ (JR.f32 (- (* _du _cosA) (* _dv _sinA))) _pivotU)))
            (set! _rv (JR.f32 (+ (JR.f32 (+ (* _du _sinA) (* _dv _cosA))) _pivotV)))
            (vector-set! _uvs _i _ru)
            (vector-set! _uvs (JR.i32 (+ _i 1)) _rv))
                (set! _i (JR.i32 (+ _i 2))) (jloop))))))))))
(define (GLUtil.jclassValue) GLUtil%)
(JR.registerType "GLUtil" GLUtil%)

(define GLUtil.jcell_instance 'jnone)
(define (GLUtil.jstatic_instance)
  (when (eq? GLUtil.jcell_instance 'jnone) (set! GLUtil.jcell_instance (GLUtil.jnew_0)))
  GLUtil.jcell_instance)
(define (GLUtil.jsetstatic_instance value) (set! GLUtil.jcell_instance value))

(define (GLUtil.jinit_0 this)
    (set-field! f_BYTES_PER_FLOAT this 4)
    (set-field! f_NULL_FLOAT_BUFFER this (JR.send (ByteBuffer.jm_allocateDirect_1 0) jm_asFloatBuffer_0))
  (void))
(define (GLUtil.jnew_0)
  (define this (new GLUtil% [jclass "GLUtil"]))
  (GLUtil.jinit_0 this)
  this)

(define (GLUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GLUtil.jstatic_instance)))))



