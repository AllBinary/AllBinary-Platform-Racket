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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/Color.rkt"
  "../../../../../java/awt/Rectangle.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/collision/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_isCollision_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface.rkt"))

(define ImageComparatorConstraints%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.ImageComparatorConstraints")
    (field [f_logUtil JR.null])
    (field [f_avoidVector JR.null])
    (field [f_maxNonMatchingPixelDeltas 0])
    (field [f_doImageComparisonEveryNthFrame 0])
    (define/public (jm_getAvoidVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_avoidVector this)))))
    (define/public (jm_isColorAllowed_3 _frame _point _color)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isCollisionWithAvoidRectangles_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Rectangle"))
         ((lambda (_rectangle)
    (let ([_isCollsionWithAvoidRectangles JR.null][_avoidVector JR.null][_size JR.null][_avoidRectangle JR.null][_index JR.null])
      (let/ec jreturn
        (set! _isCollsionWithAvoidRectangles #f)
        (set! _avoidVector (JR.send this jm_getAvoidVector_0))
        (set! _size (JR.send _avoidVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _avoidRectangle (JR.send _avoidVector jm_get_1 _index))
            (when (RectangleCollisionUtil.jm_isCollision_2 _avoidRectangle _rectangle)
                (begin
                (set! _isCollsionWithAvoidRectangles #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _isCollsionWithAvoidRectangles)))) jp1)]
        [else
         ((lambda (_point)
    (let ([_isCollsionWithAvoidRectangles JR.null][_avoidVector JR.null][_size JR.null][_avoidRectangle JR.null][_index JR.null])
      (let/ec jreturn
        (set! _isCollsionWithAvoidRectangles #f)
        (set! _avoidVector (JR.send this jm_getAvoidVector_0))
        (set! _size (JR.send _avoidVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _avoidRectangle (JR.send _avoidVector jm_get_1 _index))
            (when (RectangleCollisionUtil.jm_isCollision_2 _avoidRectangle _point)
                (begin
                (set! _isCollsionWithAvoidRectangles #t)
                (jbreak (void)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _isCollsionWithAvoidRectangles)))) jp1)]))
    (define/public (jm_setAvoidVector_1 _avoidVector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_avoidVector this _avoidVector))))
    (define/public (jm_getMaxNonMatchingPixelDeltas_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxNonMatchingPixelDeltas this)))))
    (define/public (jm_setMaxNonMatchingPixelDeltas_1 _maxNonMatchingPixelDeltas)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxNonMatchingPixelDeltas this _maxNonMatchingPixelDeltas))))
    (define/public (jm_isFrameAllowed_1 _frame)
    (let ([_remainder JR.null])
      (let/ec jreturn
        (set! _remainder (JR.irem (JR.i32 (+ _frame 1)) (JR.get-field f_doImageComparisonEveryNthFrame this)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat " Frame: " (JR.str _frame)) " remainder: ") (JR.str _remainder)) " this.doImageComparisonEveryNthFrame: ") (JR.str (JR.get-field f_doImageComparisonEveryNthFrame this))) this "isCollisionWithAvoidRectangles")
        (if (= _remainder 0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isImageValid_1 _bufferedImage)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_log_0)
    (let ([_avoidVector JR.null][_size JR.null][_avoidRectangle JR.null][_index JR.null])
      (let/ec jreturn
        (set! _avoidVector (JR.send this jm_getAvoidVector_0))
        (set! _size (JR.send _avoidVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _avoidRectangle (JR.send _avoidVector jm_get_1 _index))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Avoid Rectangle: " (JR.str _avoidRectangle)) this "log"))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (ImageComparatorConstraints.jclassValue) ImageComparatorConstraints%)
(JR.registerType "ImageComparatorConstraints" ImageComparatorConstraints%)

(define (ImageComparatorConstraints.jinit_1 this _doImageComparisonEveryNthFrame)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_doImageComparisonEveryNthFrame this _doImageComparisonEveryNthFrame)
        (JR.send this jm_setAvoidVector_1 (BasicArrayListD.jnew_0)))))
(define (ImageComparatorConstraints.jnew_1 _doImageComparisonEveryNthFrame)
  (define this (new ImageComparatorConstraints% [jclass "ImageComparatorConstraints"]))
  (ImageComparatorConstraints.jinit_1 this _doImageComparisonEveryNthFrame)
  this)



