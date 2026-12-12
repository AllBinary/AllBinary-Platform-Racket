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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./Sound.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./NoPlayer.rkt" (NoPlayer.jstatic_NO_PLAYER)])
(provide (all-defined-out))
(provide (all-from-out "./Sound.rkt"))

(define NoSound%
  (class Sound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.NoSound")))
(define (NoSound.jclassValue) NoSound%)
(JR.registerType "NoSound" NoSound%)

(JR.registerClass! NoSound% Sound% #f)

(define NoSound.jcell_instance 'jnone)
(define (NoSound.jstatic_instance)
  (JR.clinitChain Sound%)
  (when (eq? NoSound.jcell_instance 'jnone) (set! NoSound.jcell_instance (NoSound.jnew_0)))
  NoSound.jcell_instance)
(define (NoSound.jsetstatic_instance value)
  (JR.clinitChain Sound%) (set! NoSound.jcell_instance value))

(define (NoSound.jinit_0 this)
  (Sound.jinit_1 this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setPlayerP_1 (NoPlayer.jstatic_NO_PLAYER)))))
(define (NoSound.jnew_0)
  (JR.clinitChain Sound%)
  (define this (new NoSound% [jclass "NoSound"]))
  (NoSound.jinit_0 this)
  this)

(define (NoSound.jm_getInstance_0)
  (JR.clinitChain Sound%)
    (let ()
      (let/ec jreturn
        (jreturn (NoSound.jstatic_instance)))))



