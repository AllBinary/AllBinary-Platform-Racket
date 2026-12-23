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
  "../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../java/io/InputStream.rkt"
  "../../../../javax/sound/sampled/AudioInputStream.rkt"
  "../../../../javax/sound/sampled/AudioSystem.rkt"
  "../../../../javax/sound/sampled/Clip.rkt"
  "../../../../javax/sound/sampled/FloatControl.rkt"
  "../../../../javax/sound/sampled/LineEvent.rkt"
  "../../../../javax/sound/sampled/LineListener.rkt"
  "./BasicPlayer.rkt")
(lazy-require ["../../../../org/allbinary/thread/ARunnable.rkt" (ARunnable.jnew_0 ARunnable.jclassValue ARunnable.jinit_0)])
(lazy-require ["../../../../javax/microedition/media/PlayerListener.rkt" (PlayerListener.jstatic_END_OF_MEDIA)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/MusicThreadPool.rkt" (MusicThreadPool.jm_getInstance_0)])
(lazy-require ["./NullAudioFormat.rkt" (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT)])
(lazy-require ["./NullClip.rkt" (NullClip.jnew_0)])
(lazy-require ["./NullControl.rkt" (NullControl.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicPlayer.rkt"))

(define PCClipWavPlayer%
  (class BasicPlayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.PCClipWavPlayer")
    (field [f_logUtil JR.null])
    (field [f_audioInputStream JR.null])
    (field [f_clip JR.null])
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (JR.send (MusicThreadPool.jm_getInstance_0) jm_runTask_1 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (PreLogUtil.jm_putOE_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_PROCESS (get-field f_commonStrings this)) _e)))])
                    (send this jm_close2_0)))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))
    (define/public (jm_close2_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_clip this) jm_drain_0)
        (JR.send (JR.get-field f_clip this) jm_flush_0)
        (JR.send (JR.get-field f_clip this) jm_close_0))))
    (define/override (jm_getContentType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/override (jm_start_0)
    (let ()
      (let/ec jreturn
        (JR.send (MusicThreadPool.jm_getInstance_0) jm_runTask_1 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (PreLogUtil.jm_putOE_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_PROCESS (get-field f_commonStrings this)) _e)))])
                    (send this jm_start2_0)))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))
    (define/public (jm_start2_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_clip this) jm_setFramePosition_1 0)
        (JR.send (JR.get-field f_clip this) jm_loop_1 (JR.send this jm_getLoopCount_0))
        (JR.send (JR.get-field f_clip this) jm_start_0)
        (super jm_start_0))))
    (define/public (jm_create_1 _audioInputStream)
    (let ([_clip JR.null])
      (let/ec jreturn
        (set! _clip (AudioSystem.jm_getClip_0))
        (JR.send _clip jm_addLineListener_1 this)
        (JR.send _clip jm_open_1 _audioInputStream)
        (jreturn _clip))))
    (define/override (jm_stop_0)
    (let ()
      (let/ec jreturn
        (JR.send (MusicThreadPool.jm_getInstance_0) jm_runTask_1 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (PreLogUtil.jm_putOE_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_PROCESS (get-field f_commonStrings this)) _e)))])
                    (send this jm_stop2_0)))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))
    (define/public (jm_stop2_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_clip this) jm_stop_0)
        (super jm_stop_0))))
    (define/override (jm_getControl_1 _controlType)
    (let ()
      (let/ec jreturn
        (jreturn (NullControl.jnew_0)))))
    (define/override (jm_getControls_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newArray JR.null 0)))))
    (define/override (jm_setVolume_2 _leftVolume _rightVolume)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setVolumeF_1 (JR.f32 (JR.fdiv (JR.f32 _leftVolume) (JR.f32 100.0)))))))
    (define/public (jm_getVolume_0)
    (let ([_masterGainFloatControl JR.null])
      (let/ec jreturn
        (set! _masterGainFloatControl (JR.send (JR.get-field f_clip this) jm_getControl_1 (JR.get-field f_MASTER_GAIN (FloatControl.jstatic_Type))))
        (jreturn (JR.f32 (pow (JR.f32 10.0) (JR.fdiv (JR.send _masterGainFloatControl jm_getValue_0) (JR.f32 20.0))))))))
    (define/public (jm_setVolumeF_1 _volume)
    (let ([_masterGainFloatControl JR.null])
      (let/ec jreturn
        (when (or (< _volume (JR.f32 0.0)) (> _volume (JR.f32 1.0)))
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Volume: " (JR.floatString _volume))))))
        (set! _masterGainFloatControl (JR.send (JR.get-field f_clip this) jm_getControl_1 (JR.get-field f_MASTER_GAIN (FloatControl.jstatic_Type))))
        (JR.send _masterGainFloatControl jm_setValue_1 (JR.f32 (* (JR.f32 20.0) (JR.f32 (log10 _volume))))))))
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send (JR.get-field f_clip this) jm_getMicrosecondLength_0) 1000)))))
    (define/public (jm_update_1 _event)
    (let ([_size JR.null][_listener JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.equals (JR.send _event jm_getType_0) (JR.get-field f_STOP (LineEvent.jstatic_Type)))
            (begin
            (set! _size (JR.send (JR.get-field f_listenersList this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _listener (JR.send (JR.get-field f_listenersList this) jm_get_1 _size))
                (JR.send _listener jm_playerUpdate_3 this (PlayerListener.jstatic_END_OF_MEDIA) JR.null))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))))
(define (PCClipWavPlayer.jclassValue) PCClipWavPlayer%)
(JR.registerType "PCClipWavPlayer" PCClipWavPlayer%)

(JR.registerClass! PCClipWavPlayer% BasicPlayer% #f)

(define (PCClipWavPlayer.jinit_1 this _inputStream)
  (BasicPlayer.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_audioInputStream JR.null][_clip JR.null])
      (let/ec jreturn
        (set! _audioInputStream (AudioInputStream.jnew_3 (ByteArrayInputStream.jnew_1 (JR.get-field f_NULL_BYTE_ARRAY (NullUtil.jm_getInstance_0))) (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT) 0))
        (set! _clip (NullClip.jnew_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _audioInputStream (AudioSystem.jm_getAudioInputStream_1 _inputStream))
            (set! _clip (JR.send this jm_create_1 _audioInputStream))
            (when (JR.null? _clip)
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Clip was null" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) (JR.newException "Exception"))
                (raise (JR.newException "RuntimeException")))))
        (JR.set-field! f_audioInputStream this _audioInputStream)
        (JR.set-field! f_clip this _clip))))
(define (PCClipWavPlayer.jnew_1 _inputStream)
  (JR.clinitChain BasicPlayer%)
  (define this (new PCClipWavPlayer% [jclass "PCClipWavPlayer"]))
  (PCClipWavPlayer.jinit_1 this _inputStream)
  this)



