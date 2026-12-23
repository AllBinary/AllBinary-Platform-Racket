#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../android/content/Intent.rkt" (Intent.jnew_2)])
(lazy-require ["../../../../../org/allbinary/android/AndroidServicesUtil.rkt" (AndroidServicesUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/NoSound.rkt" (NoSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStateStrings.rkt" (CommonStateStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["./MusicStrings.rkt" (MusicStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define MusicManager%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.MusicManager")
    (field [f_PLAY JR.null])
    (field [f_FOR JR.null])
    (field [f_commonStrings JR.null])
    (field [f_musicStrings JR.null])
    (field [f_commonStateStrings JR.null])
    (field [f_basicArrayListUtil JR.null])
    (field [f_resourceUtil JR.null])
    (field [f_androidServicesUtil JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_timeDelayHelper JR.null])
    (field [f_timeDelayHelper2 JR.null])
    (field [f_songList JR.null])
    (field [f_currentSongSound JR.null])
    (field [f_nextSongSound JR.null])
    (field [f_leftVolume 0])
    (field [f_rightVolume 0])
    (field [f_musicServiceClass JR.null])
    (field [f_currentIntent JR.null])
    (define/public (jm_nextSong_3 _nextSongSound _leftVolume _rightVolume)
    (let ()
      (let/ec jreturn
        (when (JR.null? _nextSongSound)
            (begin
            (set! _nextSongSound (NoSound.jm_getInstance_0))))
        (JR.set-field! f_nextSongSound this _nextSongSound)
        (JR.set-field! f_leftVolume this _leftVolume)
        (JR.set-field! f_rightVolume this _rightVolume)
        (JR.send this jm_reset_0))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_delay (JR.get-field f_timeDelayHelper this) 0))))
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn
        (when (= (JR.send (JR.get-field f_songList this) jm_size_0) 0)
            (begin
            (jreturn (void))))
        (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this)))
            (begin
            (JR.send this jm_startNewSong_0)
            (jreturn (void))))
        (when (JR.send (JR.get-field f_timeDelayHelper2 this) jm_isTime_1 (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this)))
            (begin
            (if (JR.send (JR.get-field f_androidServicesUtil this) jm_isServiceRunning_1 (JR.get-field f_musicServiceClass this))
                (begin
                (void))
                (begin
                (JR.send this jm_startNewSong_0))))))))
    (define/public (jm_show_0)
    (let ([_sound JR.null][_duration JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send (JR.get-field f_songList this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _sound (JR.send (JR.get-field f_songList this) jm_get_1 _index))
            (set! _duration (JR.castIntegral 'LONG (JR.send _sound jm_getDuration_0)))
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_PLAY this)) jm_append_1 (JR.send _sound jm_getResource_0)) jm_append_1 (JR.get-field f_FOR this)) jm_appendlong_1 _duration) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))) (jloop))))))))
    (define/public (jm_startNewSong_0)
    (let ([_duration JR.null][_resource JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _resource (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (when (not (JR.null? (JR.get-field f_currentSongSound this)))
                (begin
                (set! _resource (JR.send (JR.get-field f_currentSongSound this) jm_getResource_0))))
            (PreLogUtil.jm_putOE_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) _resource) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.send (JR.get-field f_resourceUtil this) jm_getContext_0) jm_stopService_1 (JR.get-field f_currentIntent this))
            (if (eq? (JR.get-field f_nextSongSound this) (NoSound.jm_getInstance_0))
                (begin
                (JR.set-field! f_currentSongSound this (JR.send (JR.get-field f_basicArrayListUtil this) jm_getRandom_1 (JR.get-field f_songList this))))
                (begin
                (JR.set-field! f_currentSongSound this (JR.get-field f_nextSongSound this))
                (JR.set-field! f_nextSongSound this (NoSound.jm_getInstance_0))))
            (set! _duration (JR.castIntegral 'LONG (JR.send (JR.get-field f_currentSongSound this) jm_getDuration_0)))
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_PLAY this)) jm_append_1 (JR.send (JR.get-field f_currentSongSound this) jm_getResource_0)) jm_append_1 (JR.get-field f_FOR this)) jm_appendlong_1 _duration) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (JR.set-field! f_delay (JR.get-field f_timeDelayHelper this) (JR.castIntegral 'INT _duration))
            (JR.send (JR.get-field f_currentIntent this) jm_putExtra_2 (JR.get-field f_SONG_EXTRA (JR.get-field f_musicStrings this)) (JR.valueCall (JR.send (JR.get-field f_resourceUtil this) jm_getResourceId_1 (JR.send (JR.get-field f_currentSongSound this) jm_getResource_0)) 'jm_intValue_0))
            (JR.send (JR.get-field f_currentIntent this) jm_putExtra_2 (JR.get-field f_LEFT_VOLUME (JR.get-field f_musicStrings this)) (JR.get-field f_leftVolume this))
            (JR.send (JR.get-field f_currentIntent this) jm_putExtra_2 (JR.get-field f_RIGHT_VOLUME (JR.get-field f_musicStrings this)) (JR.get-field f_rightVolume this))
            (JR.send (JR.send (JR.get-field f_resourceUtil this) jm_getContext_0) jm_startService_1 (JR.get-field f_currentIntent this))))))
    (define/public (jm_stop_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_resourceUtil this) jm_getContext_0) jm_stopService_1 (JR.get-field f_currentIntent this)))))))
(define (MusicManager.jclassValue) MusicManager%)
(JR.registerType "MusicManager" MusicManager%)

(define (MusicManager.jinit_2 this _musicServiceClass _songList)
    (set-field! f_PLAY this "Play ")
    (set-field! f_FOR this " for: ")
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_musicStrings this (MusicStrings.jm_getInstance_0))
    (set-field! f_commonStateStrings this (CommonStateStrings.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (set-field! f_resourceUtil this (ResourceUtil.jm_getInstance_0))
    (set-field! f_androidServicesUtil this (AndroidServicesUtil.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 0))
    (set-field! f_timeDelayHelper2 this (TimeDelayHelper.jnew_1 1200))
    
    (set-field! f_currentSongSound this (NoSound.jm_getInstance_0))
    (set-field! f_nextSongSound this (NoSound.jm_getInstance_0))
    (set-field! f_leftVolume this 100)
    (set-field! f_rightVolume this 100)
    
    
    (let ()
      (let/ec jreturn
        (PreLogUtil.jm_put_3 (JR.concat (JR.get-field f_CONTEXT (JR.get-field f_commonStateStrings this)) (JR.str (JR.send (JR.get-field f_resourceUtil this) jm_getContext_0))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_musicServiceClass this _musicServiceClass)
        (JR.set-field! f_currentIntent this (Intent.jnew_2 (JR.send (JR.get-field f_resourceUtil this) jm_getContext_0) _musicServiceClass))
        (JR.set-field! f_songList this _songList))))
(define (MusicManager.jnew_2 _musicServiceClass _songList)
  (define this (new MusicManager% [jclass "MusicManager"]))
  (MusicManager.jinit_2 this _musicServiceClass _songList)
  this)

(define (MusicManager.jm_pause_2 _activity _musicServiceClass)
    (let ([_commonStateStrings JR.null][_musicPauseIntent JR.null])
      (let/ec jreturn
        (set! _commonStateStrings (CommonStateStrings.jm_getInstance_0))
        (set! _musicPauseIntent (Intent.jnew_2 _activity _musicServiceClass))
        (JR.send _musicPauseIntent jm_putExtra_2 (JR.get-field f_ON_START_COMMAND _commonStateStrings) 1)
        (JR.send _activity jm_startService_1 _musicPauseIntent))))

(define (MusicManager.jm_resume_2 _activity _musicServiceClass)
    (let ([_commonStateStrings JR.null][_musicResumeIntent JR.null])
      (let/ec jreturn
        (when (JR.send (AndroidServicesUtil.jm_getInstance_0) jm_isServiceRunning_1 _musicServiceClass)
            (begin
            (set! _commonStateStrings (CommonStateStrings.jm_getInstance_0))
            (set! _musicResumeIntent (Intent.jnew_2 _activity _musicServiceClass))
            (JR.send _musicResumeIntent jm_putExtra_2 (JR.get-field f_ON_START_COMMAND _commonStateStrings) 2)
            (JR.send _activity jm_startService_1 _musicResumeIntent))))))



