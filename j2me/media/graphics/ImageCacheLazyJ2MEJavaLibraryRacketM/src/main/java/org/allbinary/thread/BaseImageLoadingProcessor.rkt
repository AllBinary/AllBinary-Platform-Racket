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
;; package org.allbinary.thread

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BaseImageLoadingProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.BaseImageLoadingProcessor")
    (define/public (jm_runTask_0)
    (let ()
      (let/ec jreturn (void))))))
(define (BaseImageLoadingProcessor.jclassValue) BaseImageLoadingProcessor%)
(JR.registerType "BaseImageLoadingProcessor" BaseImageLoadingProcessor%)

(define BaseImageLoadingProcessor.jcell_instance 'jnone)
(define (BaseImageLoadingProcessor.jstatic_instance)
  (when (eq? BaseImageLoadingProcessor.jcell_instance 'jnone) (set! BaseImageLoadingProcessor.jcell_instance (BaseImageLoadingProcessor.jnew_0)))
  BaseImageLoadingProcessor.jcell_instance)
(define (BaseImageLoadingProcessor.jsetstatic_instance value) (set! BaseImageLoadingProcessor.jcell_instance value))

(define (BaseImageLoadingProcessor.jinit_0 this)
  (void))
(define (BaseImageLoadingProcessor.jnew_0)
  (define this (new BaseImageLoadingProcessor% [jclass "BaseImageLoadingProcessor"]))
  (BaseImageLoadingProcessor.jinit_0 this)
  this)

(define (BaseImageLoadingProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BaseImageLoadingProcessor.jstatic_instance)))))



