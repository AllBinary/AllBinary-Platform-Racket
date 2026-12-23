#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.media

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/awt/Dimension.rkt"
  "../../../java/awt/DisplayMode.rkt"
  "../../../java/awt/GraphicsDevice.rkt"
  "../../../java/awt/GraphicsEnvironment.rkt"
  "../../../java/awt/Toolkit.rkt")
(lazy-require ["../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(provide (all-defined-out))

(define DisplaysUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.DisplaysUtil")
    (define/public (jm_getPrimaryScreenSize_0)
    (let ([_dimension JR.null])
      (let/ec jreturn
        (set! _dimension (JR.send (Toolkit.jm_getDefaultToolkit_0) jm_getScreenSize_0))
        (jreturn (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) (JR.get-field f_width _dimension) (JR.get-field f_height _dimension))))))
    (define/public (jm_getScreenSizesAsRectangleArray_0)
    (let ([_graphicsEnvironment JR.null][_graphicsDeviceArray JR.null][_graphicsDevice JR.null][_displayMode JR.null][_rectangle JR.null][_size JR.null][_rectangleArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _graphicsEnvironment (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
        (set! _graphicsDeviceArray (JR.send _graphicsEnvironment jm_getScreenDevices_0))
        (set! _graphicsDevice JR.null)
        (set! _displayMode JR.null)
        (set! _rectangle JR.null)
        (set! _size (JR.length _graphicsDeviceArray))
        (set! _rectangleArray (JR.newArray JR.null _size))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _graphicsDevice (vector-ref _graphicsDeviceArray _index))
            (set! _displayMode (JR.send _graphicsDevice jm_getDisplayMode_0))
            (set! _rectangle (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) (JR.send _displayMode jm_getWidth_0) (JR.send _displayMode jm_getHeight_0)))
            (vector-set! _rectangleArray _index _rectangle))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _rectangleArray))))))
(define (DisplaysUtil.jclassValue) DisplaysUtil%)
(JR.registerType "DisplaysUtil" DisplaysUtil%)

(define DisplaysUtil.jcell_instance 'jnone)
(define (DisplaysUtil.jstatic_instance)
  (when (eq? DisplaysUtil.jcell_instance 'jnone) (set! DisplaysUtil.jcell_instance (DisplaysUtil.jnew_0)))
  DisplaysUtil.jcell_instance)
(define (DisplaysUtil.jsetstatic_instance value) (set! DisplaysUtil.jcell_instance value))

(define (DisplaysUtil.jinit_0 this)
  (void))
(define (DisplaysUtil.jnew_0)
  (define this (new DisplaysUtil% [jclass "DisplaysUtil"]))
  (DisplaysUtil.jinit_0 this)
  this)

(define (DisplaysUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DisplaysUtil.jstatic_instance)))))



