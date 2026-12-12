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
  "../../../../allbinary_java.rkt"
  "./Sound.rkt")
(lazy-require ["./PlayerComposite.rkt" (PlayerComposite.jnew_2)])
(lazy-require ["./AllBinaryMediaManager.rkt" (AllBinaryMediaManager.jm_createPlayer_1)])
(provide (all-defined-out))
(provide (all-from-out "./Sound.rkt"))

(define CompositeSound%
  (class Sound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.CompositeSound")
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setPlayerP_1 (PlayerComposite.jnew_2 (AllBinaryMediaManager.jm_createPlayer_1 (JR.send this jm_getResource_0)) 570)))))))
(define (CompositeSound.jclassValue) CompositeSound%)
(JR.registerType "CompositeSound" CompositeSound%)

(JR.registerClass! CompositeSound% Sound% #f)

(define (CompositeSound.jinit_1 this _resource)
  (Sound.jinit_1 this _resource)
    (let ()
      (let/ec jreturn
        (void))))
(define (CompositeSound.jnew_1 _resource)
  (JR.clinitChain Sound%)
  (define this (new CompositeSound% [jclass "CompositeSound"]))
  (CompositeSound.jinit_1 this _resource)
  this)



