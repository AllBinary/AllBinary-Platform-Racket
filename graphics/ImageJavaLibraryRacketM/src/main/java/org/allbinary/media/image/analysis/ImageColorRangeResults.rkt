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
(lazy-require ["./ColorRange.rkt" (ColorRange.jnew_0)])
(provide (all-defined-out))

(define ImageColorRangeResults%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.analysis.ImageColorRangeResults")
    (field [f_colorRangeInterface JR.null])
    (field [f_matchingPixelsChecked 0])
    (field [f_totalPixelsChecked 0])
    (define/public (jm_getColorRangeInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorRangeInterface this)))))
    (define/public (jm_setColorRangeInterface_1 _colorRangeInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorRangeInterface this _colorRangeInterface))))
    (define/public (jm_getMatchingPixelsChecked_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_matchingPixelsChecked this)))))
    (define/public (jm_setMatchingPixelsChecked_1 _matchingPixelsChecked)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_matchingPixelsChecked this _matchingPixelsChecked))))
    (define/public (jm_addMatchingPixelsChecked_0)
    (let ()
      (let/ec jreturn
        (JR.update! (JR.get-field f_matchingPixelsChecked this) jold (JR.i64 (+ jold 1))))))
    (define/public (jm_getTotalPixelsChecked_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalPixelsChecked this)))))
    (define/public (jm_addTotalPixelsChecked_0)
    (let ()
      (let/ec jreturn
        (JR.update! (JR.get-field f_totalPixelsChecked this) jold (JR.i64 (+ jold 1))))))
    (define/public (jm_setTotalPixelsChecked_1 _totalPixelsChecked)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalPixelsChecked this _totalPixelsChecked))))
    (define/public (jm_getPercent_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 (JR.fdiv (JR.f32 (JR.send this jm_getMatchingPixelsChecked_0)) (JR.f32 (JR.send this jm_getTotalPixelsChecked_0))))))))))
(define (ImageColorRangeResults.jclassValue) ImageColorRangeResults%)
(JR.registerType "ImageColorRangeResults" ImageColorRangeResults%)

(define (ImageColorRangeResults.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setColorRangeInterface_1 (ColorRange.jnew_0)))))
(define (ImageColorRangeResults.jnew_0)
  (define this (new ImageColorRangeResults% [jclass "ImageColorRangeResults"]))
  (ImageColorRangeResults.jinit_0 this)
  this)



