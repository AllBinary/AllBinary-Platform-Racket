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
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ImageJ2SERotationUtil.rkt" (ImageJ2SERotationUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageArrayRotationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageArrayRotationUtil")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_TOTAL_ANGLE JR.null])
    (define/public (jm_process_3 _imageProcessorInput _input _visitor)
    (let ([_totalAngle JR.null][_generatedBufferedImage JR.null][_bufferedImageArray JR.null][_index JR.null])
      (let/ec jreturn
        (set! _totalAngle JR.null)
        (if (eq? _input (JR.get-field f_UP (JR.get-field f_commonStrings this)))
            (begin
            (set! _totalAngle (Integer.jm_valueOf_1 (JR.i32 (- 90)))))
            (if (eq? _input (JR.get-field f_DOWN (JR.get-field f_commonStrings this)))
            (begin
            (set! _totalAngle (Integer.jm_valueOf_1 90)))
            (begin
            (set! _totalAngle (Integer.jm_valueOf_1 _input)))))
        (set! _generatedBufferedImage JR.null)
        (set! _bufferedImageArray (JR.send _imageProcessorInput jm_getBufferedImageArray_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _bufferedImageArray))
                (let/ec jcontinue
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_TOTAL_ANGLE this) (JR.str _totalAngle)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (set! _generatedBufferedImage (JR.send (ImageJ2SERotationUtil.jm_getInstance_0) jm_getRotatedImage_2 (vector-ref _bufferedImageArray _index) (JR.i32 (JR.toIntegral _totalAngle))))
            (JR.send _visitor jm_visit_3 _generatedBufferedImage _input _index))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (ImageArrayRotationUtil.jclassValue) ImageArrayRotationUtil%)
(JR.registerType "ImageArrayRotationUtil" ImageArrayRotationUtil%)

(define ImageArrayRotationUtil.jcell_instance 'jnone)
(define (ImageArrayRotationUtil.jstatic_instance)
  (when (eq? ImageArrayRotationUtil.jcell_instance 'jnone) (set! ImageArrayRotationUtil.jcell_instance (ImageArrayRotationUtil.jnew_0)))
  ImageArrayRotationUtil.jcell_instance)
(define (ImageArrayRotationUtil.jsetstatic_instance value) (set! ImageArrayRotationUtil.jcell_instance value))

(define (ImageArrayRotationUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_TOTAL_ANGLE this "totalAngle: ")
  (void))
(define (ImageArrayRotationUtil.jnew_0)
  (define this (new ImageArrayRotationUtil% [jclass "ImageArrayRotationUtil"]))
  (ImageArrayRotationUtil.jinit_0 this)
  this)

(define (ImageArrayRotationUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageArrayRotationUtil.jstatic_instance)))))



