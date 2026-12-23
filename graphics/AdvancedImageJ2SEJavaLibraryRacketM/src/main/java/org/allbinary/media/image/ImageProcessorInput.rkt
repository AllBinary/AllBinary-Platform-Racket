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
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/io/File.rkt")
(provide (all-defined-out))

(define ImageProcessorInput%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageProcessorInput")
    (field [f_bufferedImageArray JR.null])
    (field [f_files JR.null])
    (define/public (jm_getBufferedImageArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bufferedImageArray this)))))
    (define/public (jm_getFiles_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_files this)))))))
(define (ImageProcessorInput.jclassValue) ImageProcessorInput%)
(JR.registerType "ImageProcessorInput" ImageProcessorInput%)

(define (ImageProcessorInput.jinit_2 this _files _bufferedImageArray)
  (void)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_bufferedImageArray this _bufferedImageArray)
        (JR.set-field! f_files this _files))))
(define (ImageProcessorInput.jnew_2 _files _bufferedImageArray)
  (define this (new ImageProcessorInput% [jclass "ImageProcessorInput"]))
  (ImageProcessorInput.jinit_2 this _files _bufferedImageArray)
  this)



