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
  "../../../../../java/awt/Rectangle.rkt"
  "../../../../../java/awt/Color.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt")
(provide (all-defined-out))

(define ImageComparatorConstraintsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface")
    (define/public (jm_getMaxNonMatchingPixelDeltas_0)
      (raise (JR.newException "AbstractMethodError" "getMaxNonMatchingPixelDeltas")))
    (define/public (jm_isCollisionWithAvoidRectangles_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Rectangle"))
         ((lambda (_rectangle)
      (raise (JR.newException "AbstractMethodError" "isCollisionWithAvoidRectangles"))) jp1)]
        [else
         ((lambda (_point)
      (raise (JR.newException "AbstractMethodError" "isCollisionWithAvoidRectangles"))) jp1)]))
    (define/public (jm_isColorAllowed_3 _frame _point _color)
      (raise (JR.newException "AbstractMethodError" "isColorAllowed")))
    (define/public (jm_isImageValid_1 _bufferedImage)
      (raise (JR.newException "AbstractMethodError" "isImageValid")))
    (define/public (jm_isFrameAllowed_1 _frame)
      (raise (JR.newException "AbstractMethodError" "isFrameAllowed")))))
(define (ImageComparatorConstraintsInterface.jclassValue) ImageComparatorConstraintsInterface%)
(JR.registerType "ImageComparatorConstraintsInterface" ImageComparatorConstraintsInterface%)

(define (ImageComparatorConstraintsInterface.jinit_0 this)
  (void))
(define (ImageComparatorConstraintsInterface.jnew_0)
  (define this (new ImageComparatorConstraintsInterface% [jclass "ImageComparatorConstraintsInterface"]))
  (ImageComparatorConstraintsInterface.jinit_0 this)
  this)



