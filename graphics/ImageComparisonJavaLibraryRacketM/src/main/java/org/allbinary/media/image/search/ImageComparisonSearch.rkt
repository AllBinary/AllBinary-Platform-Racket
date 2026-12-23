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
  "../../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/image/ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageComparisonSearch%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.search.ImageComparisonSearch")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_isSameHeight #f])
    (field [f_isSameWidth #f])
    (field [f_pixelsThatMatch 0])
    (field [f_pixelsIgnored 0])
    (field [f_imageHeight 0])
    (field [f_imageWidth 0])
    (field [f_tolerance 0])
    (field [f_nonMatchingPixelVector JR.null])
    (field [f_bufferedImages JR.null])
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
        (jreturn (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "ImageComparisonInfo: " " Number Of Matching Pixels: ") (JR.str (JR.get-field f_pixelsThatMatch this))) "\nNumber Of Non-Matching Pixels: ") (JR.str (JR.send (JR.send this jm_getNonMatchingPixelVector_0) jm_size_0))) "\nNumber Of Pixels Ignored: ") (JR.str (JR.get-field f_pixelsIgnored this))) "\nMatching Percentage: ") (JR.floatString (JR.send this jm_getMatchingPercent_0)))))))
    (define/public (jm_getBufferedImages_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bufferedImages this)))))
    (define/public (jm_setBufferedImages_1 _bufferedImages)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_bufferedImages this _bufferedImages))))
    (define/public (jm_getTolerance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tolerance this)))))
    (define/public (jm_setTolerance_1 _tolerance)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tolerance this _tolerance))))))
(define (ImageComparisonSearch.jclassValue) ImageComparisonSearch%)
(JR.registerType "ImageComparisonSearch" ImageComparisonSearch%)

(define (ImageComparisonSearch.jinit_3 this _bufferedImage _bufferedImage2 _tolerance)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    (set-field! f_matchingPercent this (JR.f32 (JR.i32 (- 1))))
    (let ([_imageUtil JR.null])
      (let/ec jreturn
        (JR.set-field! f_nonMatchingPixelVector this (BasicArrayListD.jnew_0))
        (JR.send this jm_setBufferedImages_1 (JR.newArray JR.null 2))
        (vector-set! (JR.send this jm_getBufferedImages_0) 0 _bufferedImage)
        (vector-set! (JR.send this jm_getBufferedImages_0) 1 _bufferedImage2)
        (JR.set-field! f_imageHeight this (JR.send _bufferedImage jm_getHeight_0))
        (JR.set-field! f_imageWidth this (JR.send _bufferedImage jm_getWidth_0))
        (if (not (= (JR.send _bufferedImage jm_getHeight_0) (JR.send _bufferedImage2 jm_getHeight_0)))
            (begin
            (JR.set-field! f_isSameHeight this #f)
            (when (> (JR.get-field f_imageHeight this) (JR.send _bufferedImage2 jm_getHeight_0))
                (begin
                (JR.set-field! f_imageHeight this (JR.send _bufferedImage2 jm_getHeight_0)))))
            (begin
            (JR.set-field! f_isSameHeight this #t)))
        (if (not (= (JR.send _bufferedImage jm_getWidth_0) (JR.send _bufferedImage2 jm_getWidth_0)))
            (begin
            (JR.set-field! f_isSameWidth this #f)
            (when (> (JR.get-field f_imageWidth this) (JR.send _bufferedImage2 jm_getWidth_0))
                (begin
                (JR.set-field! f_imageWidth this (JR.send _bufferedImage2 jm_getWidth_0)))))
            (begin
            (JR.set-field! f_isSameWidth this #t)))
        (when (or (not (JR.get-field f_isSameWidth this)) (not (JR.get-field f_isSameHeight this)))
            (begin
            (set! _imageUtil (ImageUtil.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Images were not the same size? Most likely a resolution change." this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "1: " (JR.send _imageUtil jm_toString_1 _bufferedImage)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "2: " (JR.send _imageUtil jm_toString_1 _bufferedImage2)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (ImageComparisonSearch.jnew_3 _bufferedImage _bufferedImage2 _tolerance)
  (define this (new ImageComparisonSearch% [jclass "ImageComparisonSearch"]))
  (ImageComparisonSearch.jinit_3 this _bufferedImage _bufferedImage2 _tolerance)
  this)



