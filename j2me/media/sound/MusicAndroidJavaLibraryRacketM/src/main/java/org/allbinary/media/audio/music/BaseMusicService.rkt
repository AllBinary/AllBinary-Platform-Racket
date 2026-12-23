#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../android/app/Service.rkt"
  "../../../../../org/allbinary/thread/ARunnable.rkt"
  "../../../../../java/lang/System.rkt"
  "../../../../../java/lang/Thread.rkt"
  "../../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../../android/media/MediaPlayer.rkt" (MediaPlayer.jm_create_2)])
(lazy-require ["../../../../../org/allbinary/android/NullAndroidCanvas.rkt" (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStateStrings.rkt" (CommonStateStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./MusicStrings.rkt" (MusicStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../android/app/Service.rkt"))

(define BaseMusicService%
  (class Service%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.BaseMusicService")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonStateStrings JR.null])
    (field [f_ALREADY_PLAYING JR.null])
    (field [f_WAITING_FOR_MUSIC_TO_END JR.null])
    (field [f_player JR.null])
    (field [f_songId 0])
    (field [f_leftVolume 0])
    (field [f_rightVolume 0])
    (define/override (jm_onBind_1 _intent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_BIND (JR.get-field f_commonStateStrings this)))
        (jreturn JR.null))))
    (define/override (jm_onCreate_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CREATE (JR.get-field f_commonStateStrings this))))))
    (define/override (jm_onDestroy_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_DESTROY (JR.get-field f_commonStateStrings this)))
        (when (not (eq? (JR.get-field f_player this) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PAUSE (JR.get-field f_commonStateStrings this)))
            (JR.send (JR.get-field f_player this) jm_stop_0)
            (JR.send (JR.get-field f_player this) jm_reset_0)
            (JR.send (JR.get-field f_player this) jm_release_0))))))
    (define/public (jm_pause_0)
    (let ()
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_player this) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PAUSE (JR.get-field f_commonStateStrings this)))
            (JR.send (JR.get-field f_player this) jm_pause_0))))))
    (define/public (jm_resume_0)
    (let ()
      (let/ec jreturn
        (when (and (not (eq? (JR.get-field f_player this) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))) (not (JR.send (JR.get-field f_player this) jm_isPlaying_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_RESUME (JR.get-field f_commonStateStrings this)))
            (JR.send (JR.get-field f_player this) jm_start_0))))))
    (define/public (jm_start_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_player this (MediaPlayer.jm_create_2 this (JR.get-field f_songId this)))
        (JR.send (JR.get-field f_player this) jm_setVolume_2 (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_leftVolume this)) (JR.f32 100.0))) (JR.f32 (JR.fdiv (JR.f32 (JR.get-field f_rightVolume this)) (JR.f32 100.0))))
        (JR.send (JR.get-field f_player this) jm_setLooping_1 #f)
        (JR.send (JR.get-field f_player this) jm_start_0))))
    (define/override (jm_onStart_2 _intent _startid)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onStartCommandIntent_1 _intent)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_START (JR.get-field f_commonStateStrings this))))))
    (define/override (jm_onStartCommand_3 _intent _flags _startId)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onStartCommandIntent_1 _intent)
        (jreturn (Service.jstatic_START_STICKY)))))
    (define/public (jm_onStartCommandIntent_1 _intent)
    (let ([_musicStrings JR.null][_command JR.null][_player JR.null][_runnable JR.null][_thread JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_ON_START_COMMAND (JR.get-field f_commonStateStrings this)))
        (set! _musicStrings (MusicStrings.jm_getInstance_0))
        (if (not (JR.null? _intent))
            (begin
            (set! _command (JR.send _intent jm_getIntExtra_2 (JR.get-field f_ON_START_COMMAND (JR.get-field f_commonStateStrings this)) (JR.i32 (- 1))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_COMMAND_LABEL (CommonLabels.jm_getInstance_0)) (JR.str _command)) this (JR.get-field f_ON_START_COMMAND (JR.get-field f_commonStateStrings this)))
            (if (= _command 1)
                (begin
                (JR.send this jm_pause_0)
                (jreturn (void)))
                (if (= _command 2)
                (begin
                (JR.send this jm_resume_0)
                (jreturn (void)))
                (begin
                (JR.set-field! f_songId this (JR.send _intent jm_getIntExtra_2 (JR.get-field f_SONG_EXTRA _musicStrings) (JR.i32 (- 1))))
                (JR.set-field! f_leftVolume this (JR.send _intent jm_getIntExtra_2 (JR.get-field f_LEFT_VOLUME _musicStrings) (JR.i32 (- 1))))
                (JR.set-field! f_rightVolume this (JR.send _intent jm_getIntExtra_2 (JR.get-field f_RIGHT_VOLUME _musicStrings) (JR.i32 (- 1))))))))
            (begin
            (raise (JR.newException "RuntimeException" "Started service without intent"))))
        (when (not (= (JR.get-field f_songId this) (JR.i32 (- 1))))
            (begin
            (System.jm_gc_0)
            (when (and (not (eq? (JR.get-field f_player this) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))) (JR.send (JR.get-field f_player this) jm_isPlaying_0))
                (begin
                (set! _player (JR.get-field f_player this))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_ALREADY_PLAYING this) this (JR.get-field f_ON_START_COMMAND (JR.get-field f_commonStateStrings this)))
                (set! _runnable (BaseMusicService_MusicRunnable.jnew_3 this _player _intent))
                (set! _thread (Thread.jnew_1 _runnable))
                (JR.send _thread jm_start_0)
                (jreturn (void))))
            (JR.send this jm_start_0))))))))
(define (BaseMusicService.jclassValue) BaseMusicService%)
(JR.registerType "BaseMusicService" BaseMusicService%)

(define (BaseMusicService.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonStateStrings this (CommonStateStrings.jm_getInstance_0))
    (set-field! f_ALREADY_PLAYING this "This is one song per music service")
    (set-field! f_WAITING_FOR_MUSIC_TO_END this "Waiting for music to end")
    (set-field! f_player this (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))
    (set-field! f_songId this (JR.i32 (- 1)))
    (set-field! f_leftVolume this (JR.i32 (- 1)))
    (set-field! f_rightVolume this (JR.i32 (- 1)))
  (void))
(define (BaseMusicService.jnew_0)
  (define this (new BaseMusicService% [jclass "BaseMusicService"]))
  (BaseMusicService.jinit_0 this)
  this)

;A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
(define BaseMusicService_MusicRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.BaseMusicService_MusicRunnable")
    (field [f_baseMusicService JR.null])
    (field [f_player JR.null])
    (field [f_intent JR.null])
    (define/override (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null][_commonStateStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (set! _commonStateStrings (CommonStateStrings.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_ON_START_COMMAND _commonStateStrings) _e)))])
                (let/ec jbreak (let jloop () (when (JR.send (JR.get-field f_player this) jm_isPlaying_0)
                        (let/ec jcontinue
                    (JR.send _logUtil jm_putF_3 (JR.get-field f_WAITING_FOR_MUSIC_TO_END (JR.get-field f_baseMusicService this)) this (JR.get-field f_ON_START_COMMAND _commonStateStrings))
                    (Thread.jm_sleep_1 1200)) (jloop))))
                (JR.send (JR.get-field f_baseMusicService this) jm_onStartCommandIntent_1 (JR.get-field f_intent this))))))))
(define (BaseMusicService_MusicRunnable.jclassValue) BaseMusicService_MusicRunnable%)
(JR.registerType "BaseMusicService_MusicRunnable" BaseMusicService_MusicRunnable%)

(JR.registerClass! BaseMusicService_MusicRunnable% ARunnable% #f)

(define (BaseMusicService_MusicRunnable.jinit_3 this _baseMusicService _player _intent)
  (ARunnable.jinit_0 this)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_baseMusicService this _baseMusicService)
            (JR.set-field! f_player this _player)
            (JR.set-field! f_intent this _intent))))
(define (BaseMusicService_MusicRunnable.jnew_3 _baseMusicService _player _intent)
  (JR.clinitChain ARunnable%)
  (define this (new BaseMusicService_MusicRunnable% [jclass "BaseMusicService_MusicRunnable"]))
  (BaseMusicService_MusicRunnable.jinit_3 this _baseMusicService _player _intent)
  this)




