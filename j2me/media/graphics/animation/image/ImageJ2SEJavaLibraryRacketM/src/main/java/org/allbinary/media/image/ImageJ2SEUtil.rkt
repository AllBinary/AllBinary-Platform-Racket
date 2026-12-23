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
  "../../../../java/awt/Color.rkt")
(provide (all-defined-out))

(define ImageJ2SEUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageJ2SEUtil")
    (field [f_TRANSPARENT_COLOR JR.null])))
(define (ImageJ2SEUtil.jclassValue) ImageJ2SEUtil%)
(JR.registerType "ImageJ2SEUtil" ImageJ2SEUtil%)

(define ImageJ2SEUtil.jcell_instance 'jnone)
(define (ImageJ2SEUtil.jstatic_instance)
  (when (eq? ImageJ2SEUtil.jcell_instance 'jnone) (set! ImageJ2SEUtil.jcell_instance (ImageJ2SEUtil.jnew_0)))
  ImageJ2SEUtil.jcell_instance)
(define (ImageJ2SEUtil.jsetstatic_instance value) (set! ImageJ2SEUtil.jcell_instance value))

(define (ImageJ2SEUtil.jinit_0 this)
    (set-field! f_TRANSPARENT_COLOR this (Color.jnew_4 0 0 0 0))
  (void))
(define (ImageJ2SEUtil.jnew_0)
  (define this (new ImageJ2SEUtil% [jclass "ImageJ2SEUtil"]))
  (ImageJ2SEUtil.jinit_0 this)
  this)

(define (ImageJ2SEUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageJ2SEUtil.jstatic_instance)))))



