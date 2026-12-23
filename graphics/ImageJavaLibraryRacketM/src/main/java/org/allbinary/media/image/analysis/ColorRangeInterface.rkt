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
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/Color.rkt")
(provide (all-defined-out))

(define ColorRangeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.analysis.ColorRangeInterface")
    (define/public (jm_getMinRed_0)
      (raise (JR.newException "AbstractMethodError" "getMinRed")))
    (define/public (jm_setMinRed_1 _minRed)
      (raise (JR.newException "AbstractMethodError" "setMinRed")))
    (define/public (jm_getMaxRed_0)
      (raise (JR.newException "AbstractMethodError" "getMaxRed")))
    (define/public (jm_setMaxRed_1 _maxRed)
      (raise (JR.newException "AbstractMethodError" "setMaxRed")))
    (define/public (jm_getMinGreen_0)
      (raise (JR.newException "AbstractMethodError" "getMinGreen")))
    (define/public (jm_setMinGreen_1 _minGreen)
      (raise (JR.newException "AbstractMethodError" "setMinGreen")))
    (define/public (jm_getMaxGreen_0)
      (raise (JR.newException "AbstractMethodError" "getMaxGreen")))
    (define/public (jm_setMaxGreen_1 _maxGreen)
      (raise (JR.newException "AbstractMethodError" "setMaxGreen")))
    (define/public (jm_getMinBlue_0)
      (raise (JR.newException "AbstractMethodError" "getMinBlue")))
    (define/public (jm_setMinBlue_1 _minBlue)
      (raise (JR.newException "AbstractMethodError" "setMinBlue")))
    (define/public (jm_getMaxBlue_0)
      (raise (JR.newException "AbstractMethodError" "getMaxBlue")))
    (define/public (jm_setMaxBlue_1 _maxBlue)
      (raise (JR.newException "AbstractMethodError" "setMaxBlue")))
    (define/public (jm_isInRange_1 _color)
      (raise (JR.newException "AbstractMethodError" "isInRange")))))
(define (ColorRangeInterface.jclassValue) ColorRangeInterface%)
(JR.registerType "ColorRangeInterface" ColorRangeInterface%)

(define (ColorRangeInterface.jinit_0 this)
  (void))
(define (ColorRangeInterface.jnew_0)
  (define this (new ColorRangeInterface% [jclass "ColorRangeInterface"]))
  (ColorRangeInterface.jinit_0 this)
  this)



