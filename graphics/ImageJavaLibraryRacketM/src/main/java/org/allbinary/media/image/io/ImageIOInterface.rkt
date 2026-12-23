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
;; package org.allbinary.media.image.io

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Long.rkt")
(provide (all-defined-out))

(define ImageIOInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.io.ImageIOInterface")
    (define/public (jm_save_1 _frame)
      (raise (JR.newException "AbstractMethodError" "save")))))
(define (ImageIOInterface.jclassValue) ImageIOInterface%)
(JR.registerType "ImageIOInterface" ImageIOInterface%)

(define (ImageIOInterface.jinit_0 this)
  (void))
(define (ImageIOInterface.jnew_0)
  (define this (new ImageIOInterface% [jclass "ImageIOInterface"]))
  (ImageIOInterface.jinit_0 this)
  this)



