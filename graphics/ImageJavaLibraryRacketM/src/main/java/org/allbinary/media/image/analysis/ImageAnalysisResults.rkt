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
;; package org.allbinary.media.image.analysis

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./ImageColorRangeResults.rkt" (ImageColorRangeResults.jnew_0)])
(lazy-require ["./ImageColorResults.rkt" (ImageColorResults.jnew_0)])
(provide (all-defined-out))

(define ImageAnalysisResults%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.analysis.ImageAnalysisResults")
    (field [f_imageColorRangeResults JR.null])
    (field [f_imageColorResults JR.null])
    (field [f_averageAmbientLevel 0.0])
    (define/public (jm_getImageColorRangeResults_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageColorRangeResults this)))))
    (define/public (jm_setImageColorRangeResults_1 _imageColorRangeResults)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageColorRangeResults this _imageColorRangeResults))))
    (define/public (jm_getAverageAmbientLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_averageAmbientLevel this)))))
    (define/public (jm_setAverageAmbientLevel_1 _averageAmbientLevel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_averageAmbientLevel this _averageAmbientLevel))))
    (define/public (jm_getImageColorResults_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageColorResults this)))))
    (define/public (jm_setImageColorResults_1 _imageColorResults)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageColorResults this _imageColorResults))))))
(define (ImageAnalysisResults.jclassValue) ImageAnalysisResults%)
(JR.registerType "ImageAnalysisResults" ImageAnalysisResults%)

(define (ImageAnalysisResults.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageColorRangeResults this (ImageColorRangeResults.jnew_0))
        (JR.set-field! f_imageColorResults this (ImageColorResults.jnew_0)))))
(define (ImageAnalysisResults.jnew_0)
  (define this (new ImageAnalysisResults% [jclass "ImageAnalysisResults"]))
  (ImageAnalysisResults.jinit_0 this)
  this)



