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
;; package org.allbinary.device

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LoadTextures%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.device.LoadTextures")
    (define/public (jm_load_1 _gl)
    (let ()
      (let/ec jreturn (void))))))
(define (LoadTextures.jclassValue) LoadTextures%)
(JR.registerType "LoadTextures" LoadTextures%)

(define (LoadTextures.jinit_0 this)
  (void))
(define (LoadTextures.jnew_0)
  (define this (new LoadTextures% [jclass "LoadTextures"]))
  (LoadTextures.jinit_0 this)
  this)



