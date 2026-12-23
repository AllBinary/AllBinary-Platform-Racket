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
  "../../../../../org/allbinary/logic/util/event/BasicEventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/BasicEventListenerInterface.rkt"))

(define ImageComparisonSearchResultsListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.search.ImageComparisonSearchResultsListener")
    (define/public (jm_onImageComparisonResultsEvent_1 _imageComparisonSearchResultsEvent)
      (raise (JR.newException "AbstractMethodError" "onImageComparisonResultsEvent")))))
(define (ImageComparisonSearchResultsListener.jclassValue) ImageComparisonSearchResultsListener%)
(JR.registerType "ImageComparisonSearchResultsListener" ImageComparisonSearchResultsListener%)

(define (ImageComparisonSearchResultsListener.jinit_0 this)
  (void))
(define (ImageComparisonSearchResultsListener.jnew_0)
  (define this (new ImageComparisonSearchResultsListener% [jclass "ImageComparisonSearchResultsListener"]))
  (ImageComparisonSearchResultsListener.jinit_0 this)
  this)



