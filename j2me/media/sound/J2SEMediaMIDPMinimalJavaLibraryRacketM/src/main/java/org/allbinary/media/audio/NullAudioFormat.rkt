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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../javax/sound/sampled/AudioFormat.rkt")
(provide (all-defined-out))

(define NullAudioFormat%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.NullAudioFormat")))
(define (NullAudioFormat.jclassValue) NullAudioFormat%)
(JR.registerType "NullAudioFormat" NullAudioFormat%)

(define NullAudioFormat.jcell_NULL_AUDIO_FORMAT 'jnone)
(define (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT)
  (when (eq? NullAudioFormat.jcell_NULL_AUDIO_FORMAT 'jnone) (set! NullAudioFormat.jcell_NULL_AUDIO_FORMAT (AudioFormat.jnew_7 (JR.get-field f_PCM_UNSIGNED (AudioFormat.jstatic_Encoding)) (JR.f32 0.0) 0 0 0 (JR.f32 0.0) #f)))
  NullAudioFormat.jcell_NULL_AUDIO_FORMAT)
(define (NullAudioFormat.jsetstatic_NULL_AUDIO_FORMAT value) (set! NullAudioFormat.jcell_NULL_AUDIO_FORMAT value))

(define (NullAudioFormat.jinit_0 this)
  (void))
(define (NullAudioFormat.jnew_0)
  (define this (new NullAudioFormat% [jclass "NullAudioFormat"]))
  (NullAudioFormat.jinit_0 this)
  this)



