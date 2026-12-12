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
;; package org.allbinary.graphics.opengles.renderer

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define AllBinaryRendererBase3%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3")
    (field [f_list JR.null])
    (define/public (jm_update_1 _gl)
    (let ([_openGLESImage JR.null])
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (> (JR.send (JR.get-field f_list this) jm_size_0) 0)
                (let/ec jcontinue
            (set! _openGLESImage (JR.send (JR.get-field f_list this) jm_removeAt_1 0))
            (when (not (JR.null? _openGLESImage))
                (begin
                (JR.send _openGLESImage jm_set_1 _gl)))) (jloop)))))))
    (define/public (jm_add_1 _image)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_add_1 _image))))))
(define (AllBinaryRendererBase3.jclassValue) AllBinaryRendererBase3%)
(JR.registerType "AllBinaryRendererBase3" AllBinaryRendererBase3%)

(define (AllBinaryRendererBase3.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
  (void))
(define (AllBinaryRendererBase3.jnew_0)
  (define this (new AllBinaryRendererBase3% [jclass "AllBinaryRendererBase3"]))
  (AllBinaryRendererBase3.jinit_0 this)
  this)



