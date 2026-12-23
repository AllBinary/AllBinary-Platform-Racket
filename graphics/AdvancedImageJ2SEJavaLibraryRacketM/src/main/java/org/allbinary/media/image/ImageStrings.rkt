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

(define ImageStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageStrings")
    (field [f_PNG JR.null])
    (field [f_PNG_EXTENSION JR.null])))
(define (ImageStrings.jclassValue) ImageStrings%)
(JR.registerType "ImageStrings" ImageStrings%)

(define ImageStrings.jcell_instance 'jnone)
(define (ImageStrings.jstatic_instance)
  (when (eq? ImageStrings.jcell_instance 'jnone) (set! ImageStrings.jcell_instance (ImageStrings.jnew_0)))
  ImageStrings.jcell_instance)
(define (ImageStrings.jsetstatic_instance value) (set! ImageStrings.jcell_instance value))

(define (ImageStrings.jinit_0 this)
    (set-field! f_PNG this "PNG")
    (set-field! f_PNG_EXTENSION this ".png")
  (void))
(define (ImageStrings.jnew_0)
  (define this (new ImageStrings% [jclass "ImageStrings"]))
  (ImageStrings.jinit_0 this)
  this)

(define (ImageStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageStrings.jstatic_instance)))))



