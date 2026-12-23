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
;; package org.allbinary.input.media.image

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define InputImageType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.InputImageType")
    (field [f_name JR.null])
    (field [f_index 0])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat "ImageType: " (JR.send this jm_getName_0))))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_index this)))))))
(define (InputImageType.jclassValue) InputImageType%)
(JR.registerType "InputImageType" InputImageType%)

(define InputImageType.jcell_hashMap 'jnone)
(define (InputImageType.jstatic_hashMap)
  (when (eq? InputImageType.jcell_hashMap 'jnone) (set! InputImageType.jcell_hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))
  InputImageType.jcell_hashMap)
(define (InputImageType.jsetstatic_hashMap value) (set! InputImageType.jcell_hashMap value))

(define InputImageType.jcell_TYPE_VECTOR 'jnone)
(define (InputImageType.jstatic_TYPE_VECTOR)
  (when (eq? InputImageType.jcell_TYPE_VECTOR 'jnone) (set! InputImageType.jcell_TYPE_VECTOR (BasicArrayListD.jnew_0)))
  InputImageType.jcell_TYPE_VECTOR)
(define (InputImageType.jsetstatic_TYPE_VECTOR value) (set! InputImageType.jcell_TYPE_VECTOR value))

(define InputImageType.jcell_CAPTURE 'jnone)
(define (InputImageType.jstatic_CAPTURE)
  (when (eq? InputImageType.jcell_CAPTURE 'jnone) (set! InputImageType.jcell_CAPTURE (InputImageType.jnew_2 "Capture" 0)))
  InputImageType.jcell_CAPTURE)
(define (InputImageType.jsetstatic_CAPTURE value) (set! InputImageType.jcell_CAPTURE value))

(define InputImageType.jcell_COMPARISON 'jnone)
(define (InputImageType.jstatic_COMPARISON)
  (when (eq? InputImageType.jcell_COMPARISON 'jnone) (set! InputImageType.jcell_COMPARISON (InputImageType.jnew_2 "Comparison" 1)))
  InputImageType.jcell_COMPARISON)
(define (InputImageType.jsetstatic_COMPARISON value) (set! InputImageType.jcell_COMPARISON value))

(define InputImageType.jcell_MOTION 'jnone)
(define (InputImageType.jstatic_MOTION)
  (when (eq? InputImageType.jcell_MOTION 'jnone) (set! InputImageType.jcell_MOTION (InputImageType.jnew_2 "Motion" 2)))
  InputImageType.jcell_MOTION)
(define (InputImageType.jsetstatic_MOTION value) (set! InputImageType.jcell_MOTION value))

(define (InputImageType.jinit_2 this _name _index)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_index this _index)
        (JR.send (InputImageType.jstatic_TYPE_VECTOR) jm_add_1 this)
        (JR.send (InputImageType.jstatic_hashMap) jm_put_2 (JR.send this jm_getName_0) this))))
(define (InputImageType.jnew_2 _name _index)
  (define this (new InputImageType% [jclass "InputImageType"]))
  (InputImageType.jinit_2 this _name _index)
  this)

(define (InputImageType.jm_getInstance_1 _imageTypeString)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (InputImageType.jstatic_hashMap) jm_get_1 _imageTypeString)))))

(define (InputImageType.jm_getAllAsVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputImageType.jstatic_TYPE_VECTOR)))))



