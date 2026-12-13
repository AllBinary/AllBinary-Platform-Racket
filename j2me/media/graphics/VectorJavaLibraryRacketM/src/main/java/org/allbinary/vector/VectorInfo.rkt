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
;; package org.allbinary.vector

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define VectorInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.vector.VectorInfo")
    (field [f_width 0])
    (field [f_height 0])
    (field [f_points JR.null])
    (field [f_totalFrames 0])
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
        (JR.set-field! f_height this _height))))
    (define/public (jm_getPoints_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_points this)))))
    (define/public (jm_setPoints_1 _points)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_points this _points))))
    (define/public (jm_getTotalFrames_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalFrames this)))))
    (define/public (jm_setTotalFrames_1 _totalFrames)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalFrames this _totalFrames))))))
(define (VectorInfo.jclassValue) VectorInfo%)
(JR.registerType "VectorInfo" VectorInfo%)

(define (VectorInfo.jinit_4 this _width _height _points _totalFrames)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_points this _points)
        (JR.set-field! f_totalFrames this _totalFrames))))
(define (VectorInfo.jnew_4 _width _height _points _totalFrames)
  (define this (new VectorInfo% [jclass "VectorInfo"]))
  (VectorInfo.jinit_4 this _width _height _points _totalFrames)
  this)



