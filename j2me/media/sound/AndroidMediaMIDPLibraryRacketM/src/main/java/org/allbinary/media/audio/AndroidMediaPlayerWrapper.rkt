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
  "./BasicPlayer.rkt")
(lazy-require ["../../../../javax/microedition/media/Player.rkt" (Player.jstatic_PREFETCHED Player.jstatic_STARTED)])
(lazy-require ["../../../../android/media/MediaPlayer.rkt" (MediaPlayer.jm_create_2)])
(lazy-require ["../../../../org/allbinary/android/NullAndroidCanvas.rkt" (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER)])
(lazy-require ["../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicPlayer.rkt"))

(define AndroidMediaPlayerWrapper%
  (class BasicPlayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapper")
    (field [f_logUtil JR.null])
    (field [f_mediaPlayer JR.null])
    (define/override (jm_setLoopCount_1 _count)
    (let ()
      (let/ec jreturn
        (super jm_setLoopCount_1 _count)
        (when (and (not (eq? (JR.get-field f_mediaPlayer this) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))) (not (JR.null? (JR.get-field f_mediaPlayer this))))
            (begin
            (if (= _count 0)
                (begin
                (JR.send (JR.get-field f_mediaPlayer this) jm_setLooping_1 #f))
                (begin
                (void))))))))
    (define/override (jm_addPlayerListener_1 _playerListener)
    (let ()
      (let/ec jreturn
        (super jm_addPlayerListener_1 _playerListener))))
    (define/override (jm_removePlayerListener_1 _playerListener)
    (let ()
      (let/ec jreturn
        (super jm_removePlayerListener_1 _playerListener))))
    (define/override (jm_getState_0)
    (let ()
      (let/ec jreturn
        (if (JR.send (JR.get-field f_mediaPlayer this) jm_isPlaying_0)
            (begin
            (jreturn (Player.jstatic_STARTED)))
            (begin
            (jreturn (Player.jstatic_PREFETCHED)))))))
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CLOSE (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_mediaPlayer this) jm_release_0)
            (JR.set-field! f_mediaPlayer this (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))))))
    (define/override (jm_start_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_START_METHOD_NAME (JR.get-field f_commonStrings this)) _e)))])
            (when (JR.send (JR.get-field f_mediaPlayer this) jm_isPlaying_0)
                (begin
                (JR.send (JR.get-field f_mediaPlayer this) jm_pause_0)
                (JR.send (JR.get-field f_mediaPlayer this) jm_seekTo_1 0)))
            (JR.send (JR.get-field f_mediaPlayer this) jm_start_0)
            (super jm_start_0)))))
    (define/override (jm_stop_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "stop" _e)))])
            (JR.send (JR.get-field f_mediaPlayer this) jm_stop_0)
            (JR.send (JR.get-field f_mediaPlayer this) jm_prepare_0)
            (super jm_stop_0)))))
    (define/public (jm_update_1 _event)
    (let ([_size JR.null][_listener JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "LineEvent: " _event) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)))
        (set! _size (JR.send (JR.get-field f_listenersList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _listener (vector-ref (JR.get-field f_objectArray (JR.get-field f_listenersList this)) _index))
            (JR.send _listener jm_playerUpdate_3 this _event (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_setVolume_2 _leftVolume _rightVolume)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_mediaPlayer this) jm_setVolume_2 (JR.f32 (JR.fdiv (JR.f32 _leftVolume) (JR.f32 100.0))) (JR.f32 (JR.fdiv (JR.f32 _rightVolume) (JR.f32 100.0)))))))
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'LONG (JR.send (JR.get-field f_mediaPlayer this) jm_getDuration_0))))))
    (define/public (jm_setMediaPlayer_1 _mediaPlayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mediaPlayer this _mediaPlayer))))
    (define/public (jm_getMediaPlayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mediaPlayer this)))))))
(define (AndroidMediaPlayerWrapper.jclassValue) AndroidMediaPlayerWrapper%)
(JR.registerType "AndroidMediaPlayerWrapper" AndroidMediaPlayerWrapper%)

(JR.registerClass! AndroidMediaPlayerWrapper% BasicPlayer% #f)

(define AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER 'jnone)
(define (AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER)
  (JR.clinitChain BasicPlayer%)
  (when (eq? AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER 'jnone) (set! AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER (AndroidMediaPlayerWrapper.jm_createPlayerWrapper_0)))
  AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER)
(define (AndroidMediaPlayerWrapper.jsetstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER value)
  (JR.clinitChain BasicPlayer%) (set! AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER value))

(define (AndroidMediaPlayerWrapper.jinit_1 this _resource)
  (BasicPlayer.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_mediaPlayer this (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))
    (let ([_resourceUtil JR.null][_mediaPlayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) _resource) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)
            (raise _e)))])
            (if (eq? _resource (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
                (begin
                (void))
                (begin
                (set! _resourceUtil (ResourceUtil.jm_getInstance_0))
                (set! _mediaPlayer (MediaPlayer.jm_create_2 (JR.send _resourceUtil jm_getContext_0) (JR.valueCall (JR.send _resourceUtil jm_getResourceId_1 _resource) 'jm_intValue_0)))
                (when (JR.null? _mediaPlayer)
                    (begin
                    (raise (JR.newException "Exception" (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Failed to create media player for: ") jm_append_1 _resource) jm_append_1 " with id: ") jm_append_1 (JR.toString (JR.send _resourceUtil jm_getResourceId_1 _resource))) jm_toString_0)))))
                (JR.send this jm_setMediaPlayer_1 _mediaPlayer)
                (JR.send (JR.get-field f_mediaPlayer this) jm_setLooping_1 #f)))))))
(define (AndroidMediaPlayerWrapper.jnew_1 _resource)
  (JR.clinitChain BasicPlayer%)
  (define this (new AndroidMediaPlayerWrapper% [jclass "AndroidMediaPlayerWrapper"]))
  (AndroidMediaPlayerWrapper.jinit_1 this _resource)
  this)

(define (AndroidMediaPlayerWrapper.jm_createPlayerWrapper_0)
  (JR.clinitChain BasicPlayer%)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise (JR.newException "RuntimeException"))))])
            (jreturn (AndroidMediaPlayerWrapper.jnew_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))



