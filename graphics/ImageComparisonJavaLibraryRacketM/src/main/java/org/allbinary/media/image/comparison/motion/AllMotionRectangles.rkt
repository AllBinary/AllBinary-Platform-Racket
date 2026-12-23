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
;; package org.allbinary.media.image.comparison.motion

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Rectangle.rkt"
  "./MotionRectangles.rkt")
(lazy-require ["./MotionRectangle.rkt" (MotionRectangle.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./MotionRectangles.rkt"))

(define AllMotionRectangles%
  (class MotionRectangles%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.AllMotionRectangles")
    (define/public (jm_createMotionRectangles_1 _imageComparisonInfo)
    (let ([_vector JR.null][_size JR.null][_pixelDelta JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (JR.send _imageComparisonInfo jm_getNonMatchingPixelVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _pixelDelta (JR.send _vector jm_get_1 _index))
            (JR.send this jm_addPixelDeltaToAMotionRectangle_1 _pixelDelta))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_addPixelDeltaToExistingMotionRectangle_1 _pixelDelta)
    (let ([_vector JR.null][_size JR.null][_motionRectangle JR.null][_newWidth JR.null][_newHeight JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (JR.send this jm_getVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _motionRectangle (JR.send _vector jm_get_1 _index))
            (when (JR.send this jm_shouldPixelDeltaPartOfMotionRectangle_2 _motionRectangle _pixelDelta)
                (begin
                (set! _newWidth (JR.i32 (- (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getX_0) (JR.get-field f_x (JR.send _motionRectangle jm_getRectangle_0)))))
                (set! _newHeight (JR.i32 (- (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getY_0) (JR.get-field f_y (JR.send _motionRectangle jm_getRectangle_0)))))
                (when (< _newWidth (JR.get-field f_width (JR.send _motionRectangle jm_getRectangle_0)))
                    (begin
                    (set! _newWidth (JR.get-field f_width (JR.send _motionRectangle jm_getRectangle_0)))))
                (when (< _newHeight (JR.get-field f_height (JR.send _motionRectangle jm_getRectangle_0)))
                    (begin
                    (set! _newHeight (JR.get-field f_height (JR.send _motionRectangle jm_getRectangle_0)))))
                (JR.send (JR.send _motionRectangle jm_getRectangle_0) jm_setSize_2 _newWidth _newHeight)
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_addPixelDeltaToAMotionRectangle_1 _pixelDelta)
    (let ([_newRectangle JR.null][_motionRectangle JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_addPixelDeltaToExistingMotionRectangle_1 _pixelDelta))
            (begin
            (set! _newRectangle (Rectangle.jnew_4 (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getX_0) (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getY_0) 1 1))
            (set! _motionRectangle (MotionRectangle.jnew_1 _newRectangle))
            (JR.send (JR.send _motionRectangle jm_getPixelDeltaVector_0) jm_add_1 _pixelDelta)
            (JR.send (JR.send this jm_getVector_0) jm_add_1 _motionRectangle))))))
    (define/public (jm_shouldPixelDeltaPartOfMotionRectangle_2 _motionRectangle _pixelDelta)
    (let ([_isPixelLeftOfTheRectangle JR.null])
      (let/ec jreturn
        (set! _isPixelLeftOfTheRectangle #f)
        (when (> (JR.get-field f_y (JR.send _motionRectangle jm_getRectangle_0)) (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getY_0))
            (begin
            (raise (JR.newException "Exception" "PixelAboveTheRectangle"))))
        (when (> (JR.get-field f_x (JR.send _motionRectangle jm_getRectangle_0)) (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getX_0))
            (begin
            (set! _isPixelLeftOfTheRectangle #t)))
        (when (not _isPixelLeftOfTheRectangle)
            (begin
            (jreturn (JR.send this jm_isPixelDeltaLikelyPartOfMotionRectangle_2 _motionRectangle _pixelDelta))))
        (jreturn #f))))
    (define/public (jm_isPixelDeltaLikelyPartOfMotionRectangle_2 _motionRectangle _pixelDelta)
    (let ([_maxX JR.null][_maxY JR.null][_horizontalDistance JR.null][_verticalDistance JR.null])
      (let/ec jreturn
        (set! _maxX (JR.i32 (+ (JR.get-field f_x (JR.send _motionRectangle jm_getRectangle_0)) (JR.get-field f_width (JR.send _motionRectangle jm_getRectangle_0)))))
        (set! _maxY (JR.i32 (+ (JR.get-field f_y (JR.send _motionRectangle jm_getRectangle_0)) (JR.get-field f_height (JR.send _motionRectangle jm_getRectangle_0)))))
        (set! _horizontalDistance (JR.i32 (- (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getX_0) _maxX)))
        (set! _verticalDistance (JR.i32 (- (JR.send (JR.send _pixelDelta jm_getPoint_0) jm_getY_0) _maxY)))
        (when (and (< _horizontalDistance (JR.get-field f_MAX_PIXEL_DISTANCE_THRESHOLD this)) (< _verticalDistance (JR.get-field f_MAX_PIXEL_DISTANCE_THRESHOLD this)))
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (AllMotionRectangles.jclassValue) AllMotionRectangles%)
(JR.registerType "AllMotionRectangles" AllMotionRectangles%)

(JR.registerClass! AllMotionRectangles% MotionRectangles% #f)

(define AllMotionRectangles.jcell_NAME 'jnone)
(define (AllMotionRectangles.jstatic_NAME)
  (when (eq? AllMotionRectangles.jcell_NAME 'jnone) (set! AllMotionRectangles.jcell_NAME "allMotionRectangles_"))
  AllMotionRectangles.jcell_NAME)
(define (AllMotionRectangles.jsetstatic_NAME value)
  (JR.clinitChain MotionRectangles%) (set! AllMotionRectangles.jcell_NAME value))

(define (AllMotionRectangles.jinit_1 this _imageComparisonResult)
  (MotionRectangles.jinit_2 this (AllMotionRectangles.jstatic_NAME) _imageComparisonResult)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_createMotionRectangles_1 _imageComparisonResult))))
(define (AllMotionRectangles.jnew_1 _imageComparisonResult)
  (JR.clinitChain MotionRectangles%)
  (define this (new AllMotionRectangles% [jclass "AllMotionRectangles"]))
  (AllMotionRectangles.jinit_1 this _imageComparisonResult)
  this)



