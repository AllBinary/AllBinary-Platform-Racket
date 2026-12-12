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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ImageSwtUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageSwtUtil")))
(define (ImageSwtUtil.jclassValue) ImageSwtUtil%)
(JR.registerType "ImageSwtUtil" ImageSwtUtil%)

(define ImageSwtUtil.jcell_instance 'jnone)
(define (ImageSwtUtil.jstatic_instance)
  (when (eq? ImageSwtUtil.jcell_instance 'jnone) (set! ImageSwtUtil.jcell_instance (ImageSwtUtil.jnew_0)))
  ImageSwtUtil.jcell_instance)
(define (ImageSwtUtil.jsetstatic_instance value) (set! ImageSwtUtil.jcell_instance value))

(define (ImageSwtUtil.jinit_0 this)
  (void))
(define (ImageSwtUtil.jnew_0)
  (define this (new ImageSwtUtil% [jclass "ImageSwtUtil"]))
  (ImageSwtUtil.jinit_0 this)
  this)

(define (ImageSwtUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageSwtUtil.jstatic_instance)))))



