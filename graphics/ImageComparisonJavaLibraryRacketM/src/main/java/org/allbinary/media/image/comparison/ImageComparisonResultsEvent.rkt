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
;; package org.allbinary.media.image.comparison

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define ImageComparisonResultsEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ImageComparisonResultsEvent")
    (field [f_imageComparisonResult JR.null])
    (define/public (jm_getImageComparisonResult_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageComparisonResult this)))))
    (define/public (jm_setImageComparisonResult_1 _imageComparisonResult)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageComparisonResult this _imageComparisonResult))))))
(define (ImageComparisonResultsEvent.jclassValue) ImageComparisonResultsEvent%)
(JR.registerType "ImageComparisonResultsEvent" ImageComparisonResultsEvent%)

(JR.registerClass! ImageComparisonResultsEvent% AllBinaryEventObject% #f)

(define (ImageComparisonResultsEvent.jinit_2 this _anyType _imageComparisonInfo)
  (AllBinaryEventObject.jinit_1 this _anyType)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setImageComparisonResult_1 _imageComparisonInfo))))
(define (ImageComparisonResultsEvent.jnew_2 _anyType _imageComparisonInfo)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new ImageComparisonResultsEvent% [jclass "ImageComparisonResultsEvent"]))
  (ImageComparisonResultsEvent.jinit_2 this _anyType _imageComparisonInfo)
  this)



