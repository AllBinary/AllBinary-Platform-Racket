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
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define OpenGLESImageExclusionUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLESImageExclusionUtil")
    (field [f_EXCLUSION JR.null])
    (field [f_list JR.null])
    (define/public (jm_isCustomScaling_1 _image)
    (let ([_imageName JR.null][_isNormalScaling JR.null][_size JR.null][_name JR.null][_index JR.null])
      (let/ec jreturn
        (set! _imageName (JR.send _image jm_getName_0))
        (set! _isNormalScaling (or (= (JR.send (JR.get-field f_list this) jm_size_0) 0) (JR.startsWith _imageName (JR.get-field f_EXCLUSION this))))
        (if _isNormalScaling
            (begin
            (jreturn #f))
            (begin
            (set! _size (JR.send (JR.get-field f_list this) jm_size_0))
            (set! _name JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _name (JR.send (JR.get-field f_list this) jm_get_1 _index))
                (when (JR.startsWith _imageName _name)
                    (begin
                    (set! _isNormalScaling #t))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (if _isNormalScaling
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))))
(define (OpenGLESImageExclusionUtil.jclassValue) OpenGLESImageExclusionUtil%)
(JR.registerType "OpenGLESImageExclusionUtil" OpenGLESImageExclusionUtil%)

(define OpenGLESImageExclusionUtil.jcell_instance 'jnone)
(define (OpenGLESImageExclusionUtil.jstatic_instance)
  (when (eq? OpenGLESImageExclusionUtil.jcell_instance 'jnone) (set! OpenGLESImageExclusionUtil.jcell_instance (OpenGLESImageExclusionUtil.jnew_0)))
  OpenGLESImageExclusionUtil.jcell_instance)
(define (OpenGLESImageExclusionUtil.jsetstatic_instance value) (set! OpenGLESImageExclusionUtil.jcell_instance value))

(define (OpenGLESImageExclusionUtil.jinit_0 this)
    (set-field! f_EXCLUSION this "font")
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (OpenGLESImageExclusionUtil.jnew_0)
  (define this (new OpenGLESImageExclusionUtil% [jclass "OpenGLESImageExclusionUtil"]))
  (OpenGLESImageExclusionUtil.jinit_0 this)
  this)

(define (OpenGLESImageExclusionUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLESImageExclusionUtil.jstatic_instance)))))



