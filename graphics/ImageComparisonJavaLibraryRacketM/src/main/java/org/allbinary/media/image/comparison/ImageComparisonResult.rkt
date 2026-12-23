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
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/image/ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageComparisonResult%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.ImageComparisonResult")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_bufferedImages JR.null])
    (field [f_name JR.null])
    (field [f_isSameHeight #f])
    (field [f_isSameWidth #f])
    (field [f_imageHeight 0])
    (field [f_imageWidth 0])
    (field [f_nonMatchingPixelVector JR.null])
    (field [f_frameOne JR.null])
    (field [f_frameTwo JR.null])
    (field [f_pixelsThatMatch 0])
    (field [f_pixelsIgnored 0])
    (field [f_tolerance 0])
    (field [f_matchingPercent 0.0])
    (define/public (jm_getMatchingPercent_0)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_matchingPercent this) (JR.f32 (JR.i32 (- 1))))
            (begin
            (JR.set-field! f_matchingPercent this (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_pixelsThatMatch this)) (JR.f32 (JR.i32 (* (JR.get-field f_imageWidth this) (JR.get-field f_imageHeight this)))))))))
        (jreturn (JR.get-field f_matchingPercent this)))))
    (define/public (jm_add_1 _pixel)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nonMatchingPixelVector this) jm_add_1 _pixel))))
    (define/public (jm_getNonMatchingPixelVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_nonMatchingPixelVector this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "ImageComparisonInfo: ") jm_append_1 (JR.get-field f_name this)) jm_append_1 " Number Of Matching Pixels: ") jm_appendint_1 (JR.get-field f_pixelsThatMatch this)) jm_append_1 "\nNumber Of Non-Matching Pixels: ") jm_appendint_1 (JR.send (JR.send this jm_getNonMatchingPixelVector_0) jm_size_0)) jm_append_1 "\nNumber Of Pixels Ignored: ") jm_appendint_1 (JR.get-field f_pixelsIgnored this)) jm_append_1 "\nMatching Percentage: ") jm_appendfloat_1 (JR.send this jm_getMatchingPercent_0)) jm_toString_0)))))
    (define/public (jm_getBufferedImages_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bufferedImages this)))))
    (define/public (jm_getTolerance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tolerance this)))))
    (define/public (jm_setTolerance_1 _tolerance)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tolerance this _tolerance))))
    (define/public (jm_getFrameOne_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frameOne this)))))
    (define/public (jm_getFrameTwo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frameTwo this)))))))
(define (ImageComparisonResult.jclassValue) ImageComparisonResult%)
(JR.registerType "ImageComparisonResult" ImageComparisonResult%)

(define (ImageComparisonResult.jinit_6 this _name _bufferedImage _bufferedImage2 _frameOne _frameTwo _tolerance)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_bufferedImages this (JR.newArray JR.null 2))
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_matchingPercent this (JR.f32 (JR.i32 (- 1))))
    (let ([_imageHeight JR.null][_imageWidth JR.null][_imageUtil JR.null])
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_nonMatchingPixelVector this (BasicArrayListD.jnew_0))
        (vector-set! (JR.get-field f_bufferedImages this) 0 _bufferedImage)
        (vector-set! (JR.get-field f_bufferedImages this) 1 _bufferedImage2)
        (JR.set-field! f_frameOne this _frameOne)
        (JR.set-field! f_frameTwo this _frameTwo)
        (JR.send this jm_setTolerance_1 0)
        (set! _imageHeight (JR.send _bufferedImage jm_getHeight_0))
        (set! _imageWidth (JR.send _bufferedImage jm_getWidth_0))
        (if (not (= (JR.send _bufferedImage jm_getHeight_0) (JR.send _bufferedImage2 jm_getHeight_0)))
            (begin
            (JR.set-field! f_isSameHeight this #f)
            (when (> _imageHeight (JR.send _bufferedImage2 jm_getHeight_0))
                (begin
                (set! _imageHeight (JR.send _bufferedImage2 jm_getHeight_0)))))
            (begin
            (JR.set-field! f_isSameHeight this #t)))
        (if (not (= (JR.send _bufferedImage jm_getWidth_0) (JR.send _bufferedImage2 jm_getWidth_0)))
            (begin
            (JR.set-field! f_isSameWidth this #f)
            (when (> _imageWidth (JR.send _bufferedImage2 jm_getWidth_0))
                (begin
                (set! _imageWidth (JR.send _bufferedImage2 jm_getWidth_0)))))
            (begin
            (JR.set-field! f_isSameWidth this #t)))
        (JR.set-field! f_imageWidth this _imageWidth)
        (JR.set-field! f_imageHeight this _imageHeight)
        (when (or (not (JR.get-field f_isSameWidth this)) (not (JR.get-field f_isSameHeight this)))
            (begin
            (set! _imageUtil (ImageUtil.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Images were not the same size? Most likely a resolution change." this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "1: " (JR.send _imageUtil jm_toString_1 _bufferedImage)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "2: " (JR.send _imageUtil jm_toString_1 _bufferedImage2)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (ImageComparisonResult.jnew_6 _name _bufferedImage _bufferedImage2 _frameOne _frameTwo _tolerance)
  (define this (new ImageComparisonResult% [jclass "ImageComparisonResult"]))
  (ImageComparisonResult.jinit_6 this _name _bufferedImage _bufferedImage2 _frameOne _frameTwo _tolerance)
  this)



