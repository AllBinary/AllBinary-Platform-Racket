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
;; package org.allbinary.image

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../javax/microedition/lcdui/ChoiceGroupImageFactory.rkt" (ChoiceGroupImageFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["./PreResourceImageUtil.rkt" (PreResourceImageUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ChoiceGroupImageUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.ChoiceGroupImageUtil")
    (define/public (jm_init_0)
    (let ([_features JR.null][_choiceGroupFactory JR.null][_imageArray JR.null][_preResourceImageUtil JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (set! _imageArray (JR.send _choiceGroupFactory jm_getImageArray_0))
        (when (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (set! _size (JR.length _imageArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (vector-set! _imageArray _index (JR.send _preResourceImageUtil jm_encapsulate_1 (vector-ref _imageArray _index))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send _choiceGroupFactory jm_init_1 _imageArray))))))
    (define/public (jm_update_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "GL"))
         ((lambda (_gl)
    (let ([_features JR.null][_choiceGroupFactory JR.null][_imageArray JR.null][_preResourceImageUtil JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (set! _imageArray (JR.send _choiceGroupFactory jm_getImageArray_0))
        (when (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (set! _size (JR.length _imageArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _preResourceImageUtil jm_updateGL_2 _gl (vector-ref _imageArray _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (JR.send _choiceGroupFactory jm_init_1 _imageArray)))) jp1)]
        [else
         ((lambda (_graphics)
    (let ([_features JR.null][_choiceGroupFactory JR.null][_imageArray JR.null][_preResourceImageUtil JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (set! _imageArray (JR.send _choiceGroupFactory jm_getImageArray_0))
        (when (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (set! _size (JR.length _imageArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _preResourceImageUtil jm_update_2 _graphics (vector-ref _imageArray _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (JR.send _choiceGroupFactory jm_init_1 _imageArray)))) jp1)]))))
(define (ChoiceGroupImageUtil.jclassValue) ChoiceGroupImageUtil%)
(JR.registerType "ChoiceGroupImageUtil" ChoiceGroupImageUtil%)

(define ChoiceGroupImageUtil.jcell_instance 'jnone)
(define (ChoiceGroupImageUtil.jstatic_instance)
  (when (eq? ChoiceGroupImageUtil.jcell_instance 'jnone) (set! ChoiceGroupImageUtil.jcell_instance (ChoiceGroupImageUtil.jnew_0)))
  ChoiceGroupImageUtil.jcell_instance)
(define (ChoiceGroupImageUtil.jsetstatic_instance value) (set! ChoiceGroupImageUtil.jcell_instance value))

(define (ChoiceGroupImageUtil.jinit_0 this)
  (void))
(define (ChoiceGroupImageUtil.jnew_0)
  (define this (new ChoiceGroupImageUtil% [jclass "ChoiceGroupImageUtil"]))
  (ChoiceGroupImageUtil.jinit_0 this)
  this)

(define (ChoiceGroupImageUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ChoiceGroupImageUtil.jstatic_instance)))))



