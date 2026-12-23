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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ImageComparisonSearchConstraintsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.search.ImageComparisonSearchConstraintsInterface")
    (define/public (jm_getStatisticalMatchConstraintsVector_0)
      (raise (JR.newException "AbstractMethodError" "getStatisticalMatchConstraintsVector")))))
(define (ImageComparisonSearchConstraintsInterface.jclassValue) ImageComparisonSearchConstraintsInterface%)
(JR.registerType "ImageComparisonSearchConstraintsInterface" ImageComparisonSearchConstraintsInterface%)

(define (ImageComparisonSearchConstraintsInterface.jinit_0 this)
  (void))
(define (ImageComparisonSearchConstraintsInterface.jnew_0)
  (define this (new ImageComparisonSearchConstraintsInterface% [jclass "ImageComparisonSearchConstraintsInterface"]))
  (ImageComparisonSearchConstraintsInterface.jinit_0 this)
  this)



