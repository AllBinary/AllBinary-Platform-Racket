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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SoundInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.SoundInterface")
    (define/public (jm_getResource_0)
      (raise (JR.newException "AbstractMethodError" "getResource")))
    (define/public (jm_getPlayerP_0)
      (raise (JR.newException "AbstractMethodError" "getPlayerP")))
    (define/public (jm_init_0)
      (raise (JR.newException "AbstractMethodError" "init")))))
(define (SoundInterface.jclassValue) SoundInterface%)
(JR.registerType "SoundInterface" SoundInterface%)

(define (SoundInterface.jinit_0 this)
  (void))
(define (SoundInterface.jnew_0)
  (define this (new SoundInterface% [jclass "SoundInterface"]))
  (SoundInterface.jinit_0 this)
  this)



