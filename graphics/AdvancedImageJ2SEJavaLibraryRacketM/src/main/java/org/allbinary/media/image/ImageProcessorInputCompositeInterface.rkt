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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ImageProcessorInputCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageProcessorInputCompositeInterface")
    (define/public (jm_getImageProcessorInput_0)
      (raise (JR.newException "AbstractMethodError" "getImageProcessorInput")))
    (define/public (jm_setImageProcessorInput_1 _imageProcessorInput)
      (raise (JR.newException "AbstractMethodError" "setImageProcessorInput")))))
(define (ImageProcessorInputCompositeInterface.jclassValue) ImageProcessorInputCompositeInterface%)
(JR.registerType "ImageProcessorInputCompositeInterface" ImageProcessorInputCompositeInterface%)

(define (ImageProcessorInputCompositeInterface.jinit_0 this)
  (void))
(define (ImageProcessorInputCompositeInterface.jnew_0)
  (define this (new ImageProcessorInputCompositeInterface% [jclass "ImageProcessorInputCompositeInterface"]))
  (ImageProcessorInputCompositeInterface.jinit_0 this)
  this)



