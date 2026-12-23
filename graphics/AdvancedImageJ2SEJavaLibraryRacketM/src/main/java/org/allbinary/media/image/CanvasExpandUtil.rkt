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
  "../../../../java/awt/image/BufferedImage.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./ImageUtil.rkt" (ImageUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define CanvasExpandUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.CanvasExpandUtil")
    (field [f_logUtil JR.null])
    (field [f_stringUtil JR.null])
    (define/public (jm_process_4 _imageProcessorInput _increaseX _increaseY _visitor)
    (let ([_imageUtil JR.null][_bufferedImageArray JR.null][_subBufferedImageArray JR.null][_size JR.null][_bufferedImage JR.null][_index JR.null])
      (let/ec jreturn
        (set! _imageUtil (ImageUtil.jm_getInstance_0))
        (set! _bufferedImageArray (JR.send _imageProcessorInput jm_getBufferedImageArray_0))
        (set! _subBufferedImageArray (JR.newArray JR.null (JR.length _bufferedImageArray)))
        (set! _size (JR.length _bufferedImageArray))
        (set! _bufferedImage JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _bufferedImage (vector-ref _bufferedImageArray _index))
            (vector-set! _subBufferedImageArray _index (JR.send _imageUtil jm_createBufferedImage_4 _bufferedImage (JR.i32 (+ (JR.send _bufferedImage jm_getWidth_0) _increaseX)) (JR.i32 (+ (JR.send _bufferedImage jm_getHeight_0) _increaseY)) #f))
            (JR.send _visitor jm_visit_3 (vector-ref _subBufferedImageArray _index) (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)) _index))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (CanvasExpandUtil.jclassValue) CanvasExpandUtil%)
(JR.registerType "CanvasExpandUtil" CanvasExpandUtil%)

(define CanvasExpandUtil.jcell_instance 'jnone)
(define (CanvasExpandUtil.jstatic_instance)
  (when (eq? CanvasExpandUtil.jcell_instance 'jnone) (set! CanvasExpandUtil.jcell_instance (CanvasExpandUtil.jnew_0)))
  CanvasExpandUtil.jcell_instance)
(define (CanvasExpandUtil.jsetstatic_instance value) (set! CanvasExpandUtil.jcell_instance value))

(define (CanvasExpandUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
  (void))
(define (CanvasExpandUtil.jnew_0)
  (define this (new CanvasExpandUtil% [jclass "CanvasExpandUtil"]))
  (CanvasExpandUtil.jinit_0 this)
  this)

(define (CanvasExpandUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CanvasExpandUtil.jstatic_instance)))))



