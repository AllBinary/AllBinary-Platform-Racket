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
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "./MotionRectangles.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./MotionRectangles.rkt"))

(define ConstrainedMotionRectangles%
  (class MotionRectangles%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.ConstrainedMotionRectangles")
    (field [f_logUtil JR.null])
    (field [f_motionRectangleConstraintsInterface JR.null])
    (define/public (jm_applyMotionRectangleConstraints_1 _motionRectangles)
    (let ([_bufferedImageArray JR.null][_bufferedImage JR.null][_vector JR.null][_vector2 JR.null][_size JR.null][_motionRectangle JR.null][_rectangle JR.null][_isTooSmall JR.null][_isAreaTooSmall JR.null][_isTooBig JR.null][_isValid JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Start - Size Before: " (JR.str (JR.send (JR.send _motionRectangles jm_getVector_0) jm_size_0))) this "applyMotionRectangleConstraints")
        (set! _bufferedImageArray (JR.send (JR.send _motionRectangles jm_getImageComparisonResult_0) jm_getBufferedImages_0))
        (set! _bufferedImage (vector-ref _bufferedImageArray 1))
        (set! _vector (BasicArrayListD.jnew_0))
        (set! _vector2 (JR.send _motionRectangles jm_getVector_0))
        (set! _size (JR.send _vector2 jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _motionRectangle (JR.send _vector2 jm_get_1 _index))
            (set! _rectangle (JR.send _motionRectangle jm_getRectangle_0))
            (set! _isTooSmall (JR.send (JR.send this jm_getMotionRectangleConstraintsInterface_0) jm_isTooSmall_1 _rectangle))
            (when _isTooSmall
                (begin
                (jcontinue (void))))
            (set! _isAreaTooSmall (JR.send (JR.send this jm_getMotionRectangleConstraintsInterface_0) jm_isAreaTooSmall_1 _rectangle))
            (when _isAreaTooSmall
                (begin
                (jcontinue (void))))
            (set! _isTooBig (JR.send (JR.send this jm_getMotionRectangleConstraintsInterface_0) jm_isTooBig_1 _rectangle))
            (when _isTooBig
                (begin
                (jcontinue (void))))
            (set! _isValid (JR.send (JR.send this jm_getMotionRectangleConstraintsInterface_0) jm_isValid_3 (JR.send (JR.send this jm_getImageComparisonResult_0) jm_getFrameTwo_0) _bufferedImage (JR.send _motionRectangle jm_getRectangle_0)))
            (when (not _isValid)
                (begin
                (jcontinue (void))))
            (when (and (and (and (not _isTooSmall) (not _isAreaTooSmall)) (not _isTooBig)) _isValid)
                (begin
                (JR.send _vector jm_add_1 _motionRectangle))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_setVector_1 _vector))))
    (define/public (jm_getMotionRectangleConstraintsInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_motionRectangleConstraintsInterface this)))))
    (define/public (jm_setMotionRectangleConstraintsInterface_1 _motionRectangleConstraintsInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_motionRectangleConstraintsInterface this _motionRectangleConstraintsInterface))))))
(define (ConstrainedMotionRectangles.jclassValue) ConstrainedMotionRectangles%)
(JR.registerType "ConstrainedMotionRectangles" ConstrainedMotionRectangles%)

(JR.registerClass! ConstrainedMotionRectangles% MotionRectangles% #f)

(define ConstrainedMotionRectangles.jcell_NAME 'jnone)
(define (ConstrainedMotionRectangles.jstatic_NAME)
  (when (eq? ConstrainedMotionRectangles.jcell_NAME 'jnone) (set! ConstrainedMotionRectangles.jcell_NAME "constrainedMotionRectangles_"))
  ConstrainedMotionRectangles.jcell_NAME)
(define (ConstrainedMotionRectangles.jsetstatic_NAME value)
  (JR.clinitChain MotionRectangles%) (set! ConstrainedMotionRectangles.jcell_NAME value))

(define (ConstrainedMotionRectangles.jinit_2 this _motionRectangleConstraintsInterface _motionRectangles)
  (MotionRectangles.jinit_2 this (ConstrainedMotionRectangles.jstatic_NAME) (JR.send _motionRectangles jm_getImageComparisonResult_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setMotionRectangleConstraintsInterface_1 _motionRectangleConstraintsInterface))))
(define (ConstrainedMotionRectangles.jnew_2 _motionRectangleConstraintsInterface _motionRectangles)
  (JR.clinitChain MotionRectangles%)
  (define this (new ConstrainedMotionRectangles% [jclass "ConstrainedMotionRectangles"]))
  (ConstrainedMotionRectangles.jinit_2 this _motionRectangleConstraintsInterface _motionRectangles)
  this)



