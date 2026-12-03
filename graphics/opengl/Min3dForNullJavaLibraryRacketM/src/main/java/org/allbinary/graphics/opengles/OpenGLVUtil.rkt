#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./OpenGLVUtilBase.rkt")
(provide (all-defined-out))
(provide (all-from-out "./OpenGLVUtilBase.rkt"))

(define OpenGLVUtil%
  (class OpenGLVUtilBase%
    (super-new)))
(define (OpenGLVUtil.jclassValue) OpenGLVUtil%)

(define OpenGLVUtil.jcell_instance 'jnone)
(define (OpenGLVUtil.jstatic_instance)
  (when (eq? OpenGLVUtil.jcell_instance 'jnone) (set! OpenGLVUtil.jcell_instance (OpenGLVUtil.jnew_0)))
  OpenGLVUtil.jcell_instance)
(define (OpenGLVUtil.jsetstatic_instance value) (set! OpenGLVUtil.jcell_instance value))

(define (OpenGLVUtil.jinit_0 this)
  (void))
(define (OpenGLVUtil.jnew_0)
  (define this (new OpenGLVUtil% [jclass "OpenGLVUtil"]))
  (OpenGLVUtil.jinit_0 this)
  this)

(define (OpenGLVUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLVUtil.jstatic_instance)))))



