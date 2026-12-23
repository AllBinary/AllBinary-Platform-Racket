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
  "../../../../java/io/IOException.rkt"
  "../../../../javax/sound/sampled/AudioFormat.rkt"
  "../../../../javax/sound/sampled/AudioInputStream.rkt"
  "../../../../javax/sound/sampled/BooleanControl.rkt"
  "../../../../javax/sound/sampled/Clip.rkt"
  "../../../../javax/sound/sampled/Control.rkt"
  "../../../../javax/sound/sampled/Control/Type.rkt"
  "../../../../javax/sound/sampled/DataLine/Info.rkt"
  "../../../../javax/sound/sampled/LineListener.rkt"
  "../../../../javax/sound/sampled/LineUnavailableException.rkt")
(lazy-require ["./NullJ2SEControl.rkt" (NullJ2SEControl.jnew_1)])
(lazy-require ["./NullAudioFormat.rkt" (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT)])
(provide (all-defined-out))

(define NullClip%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.NullClip")
    (define/public (jm_open_4 _format _data _offset _bufferSize)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_open_1 _stream)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getFrameLength_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_getMicrosecondLength_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_setFramePosition_1 _frames)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setMicrosecondPosition_1 _microseconds)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setLoopPoints_2 _start _end)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_loop_1 _count)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_drain_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_flush_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_start_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_stop_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_isActive_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getFormat_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT)))))
    (define/public (jm_getBufferSize_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_available_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_getFramePosition_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_getLongFramePosition_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_getMicrosecondPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_getLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 0.0)))))
    (define/public (jm_getLineInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (Info.jnew_2 (JR.javaClass this) (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT))))))
    (define/public (jm_open_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_close_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isOpen_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getControls_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newArray JR.null 0)))))
    (define/public (jm_isControlSupported_1 _control)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getControl_1 _control)
    (let ()
      (let/ec jreturn
        (jreturn (NullClip.jstatic_NULL_CONTROL)))))
    (define/public (jm_addLineListener_1 _listener)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_removeLineListener_1 _listener)
    (let ()
      (let/ec jreturn (void))))))
(define (NullClip.jclassValue) NullClip%)
(JR.registerType "NullClip" NullClip%)

(define NullClip.jcell_NULL_CONTROL 'jnone)
(define (NullClip.jstatic_NULL_CONTROL)
  (when (eq? NullClip.jcell_NULL_CONTROL 'jnone) (set! NullClip.jcell_NULL_CONTROL (NullJ2SEControl.jnew_1 (JR.get-field f_MUTE (BooleanControl.jstatic_Type)))))
  NullClip.jcell_NULL_CONTROL)
(define (NullClip.jsetstatic_NULL_CONTROL value) (set! NullClip.jcell_NULL_CONTROL value))

(define (NullClip.jinit_0 this)
  (void))
(define (NullClip.jnew_0)
  (define this (new NullClip% [jclass "NullClip"]))
  (NullClip.jinit_0 this)
  this)



