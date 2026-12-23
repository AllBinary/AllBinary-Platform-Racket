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
  "./ImageProcessorInputCompositeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ImageProcessorInputCompositeInterface.rkt"))

(define ImageProcessedVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageProcessedVisitor")
    (define/public (jm_visit_3 _generatedBufferedImage _nameEnding _index)
      (raise (JR.newException "AbstractMethodError" "visit")))))
(define (ImageProcessedVisitor.jclassValue) ImageProcessedVisitor%)
(JR.registerType "ImageProcessedVisitor" ImageProcessedVisitor%)

(define (ImageProcessedVisitor.jinit_0 this)
  (void))
(define (ImageProcessedVisitor.jnew_0)
  (define this (new ImageProcessedVisitor% [jclass "ImageProcessedVisitor"]))
  (ImageProcessedVisitor.jinit_0 this)
  this)



