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
;; package org.allbinary.media.image.search

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define ImageComparisonSearchResultsEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.search.ImageComparisonSearchResultsEvent")
    (field [f_imageComparisonSearch JR.null])
    (define/public (jm_getImageComparisonSearch_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageComparisonSearch this)))))
    (define/public (jm_setImageComparisonSearch_1 _imageComparisonSearch)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageComparisonSearch this _imageComparisonSearch))))))
(define (ImageComparisonSearchResultsEvent.jclassValue) ImageComparisonSearchResultsEvent%)
(JR.registerType "ImageComparisonSearchResultsEvent" ImageComparisonSearchResultsEvent%)

(JR.registerClass! ImageComparisonSearchResultsEvent% AllBinaryEventObject% #f)

(define (ImageComparisonSearchResultsEvent.jinit_2 this _anyType _imageComparisonSearch)
  (AllBinaryEventObject.jinit_1 this _anyType)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setImageComparisonSearch_1 _imageComparisonSearch))))
(define (ImageComparisonSearchResultsEvent.jnew_2 _anyType _imageComparisonSearch)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new ImageComparisonSearchResultsEvent% [jclass "ImageComparisonSearchResultsEvent"]))
  (ImageComparisonSearchResultsEvent.jinit_2 this _anyType _imageComparisonSearch)
  this)



