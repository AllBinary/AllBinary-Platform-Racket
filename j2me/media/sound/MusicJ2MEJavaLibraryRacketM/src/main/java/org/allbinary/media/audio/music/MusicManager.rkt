#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../javax/microedition/media/PlayerListener.rkt"
  "../../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../../javax/microedition/media/Player.rkt" (Player.jstatic_STARTED)])
(lazy-require ["../../../../../org/allbinary/AvianUtil.rkt" (AvianUtil.jm_isAvian_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3 PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/NoSound.rkt" (NoSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/PlayerStateUtil.rkt" (PlayerStateUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define MusicManager%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.MusicManager")
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_basicArrayListUtil JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_playerStateUtil JR.null])
    (field [f_timeDelayHelper JR.null])
    (field [f_playerListener JR.null])
    (field [f_PLAY JR.null])
    (field [f_SONG JR.null])
    (field [f_NEXT_SONG JR.null])
    (field [f_STOPPING JR.null])
    (field [f_ENDING JR.null])
    (field [f_WAITING_FOR_MEDIA_TO_END JR.null])
    (field [f_ALREADY_PLAYING JR.null])
    (field [f_ALREADY_ENDED JR.null])
    (field [f_songList JR.null])
    (field [f_currentSongSound JR.null])
    (field [f_nextSongSound JR.null])
    (field [f_reset #f])
    (field [f_noDuration #f])
    (field [f_stopped #f])
    (define/public (jm_startNewSong_0)
    (let ([_randomSongSound JR.null])
      (let/ec jreturn
        (when (eq? (JR.get-field f_nextSongSound this) (NoSound.jm_getInstance_0))
            (begin
            (set! _randomSongSound (JR.send (JR.get-field f_basicArrayListUtil this) jm_getRandom_1 (JR.get-field f_songList this)))
            (JR.send this jm_nextSong_3 _randomSongSound 0 0)))
        (JR.send this jm_process_0))))
    (define/public (jm_nextSong_3 _nextSongSound _leftVolume _rightVolume)
    (let ()
      (let/ec jreturn
        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_NEXT_SONG this)) jm_append_1 (JR.send _nextSongSound jm_getResource_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (JR.set-field! f_nextSongSound this _nextSongSound)
        (JR.send this jm_reset_0)
        (JR.set-field! f_stopped this #f))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_reset this #t))))
    (define/public (jm_process_0)
    (let ([_endingCurrentSongSound JR.null][_nextSongSound JR.null][_startingCurrentSongSound JR.null][_duration JR.null][_NO_DURATION_FOR JR.null][_resource JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _resource (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (when (not (eq? (JR.get-field f_currentSongSound this) (NoSound.jm_getInstance_0)))
                (begin
                (set! _resource (JR.send (JR.get-field f_currentSongSound this) jm_getResource_0))))
            (PreLogUtil.jm_putOE_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) _resource) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (when (JR.get-field f_stopped this)
                (begin
                (jreturn (void))))
            (when (= (JR.send (JR.get-field f_songList this) jm_size_0) 0)
                (begin
                (jreturn (void))))
            (when (or (and (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this))) (not (JR.get-field f_noDuration this))) (JR.get-field f_reset this))
                (begin
                (JR.set-field! f_reset this #f)
                (JR.set-field! f_noDuration this #f)
                (set! _endingCurrentSongSound (JR.get-field f_currentSongSound this))
                (set! _nextSongSound (JR.get-field f_nextSongSound this))
                (JR.set-field! f_nextSongSound this (NoSound.jm_getInstance_0))
                (if (eq? _nextSongSound (NoSound.jm_getInstance_0))
                    (begin
                    (JR.set-field! f_currentSongSound this (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getRandom_1 (JR.get-field f_songList this))))
                    (begin
                    (JR.set-field! f_currentSongSound this _nextSongSound)))
                (set! _startingCurrentSongSound (JR.get-field f_currentSongSound this))
                (set! _duration (JR.castIntegral 'LONG (JR.send (JR.get-field f_currentSongSound this) jm_getDuration_0)))
                (JR.set-field! f_delay (JR.get-field f_timeDelayHelper this) (JR.castIntegral 'INT _duration))
                (when (<= _duration 0)
                    (begin
                    (set! _NO_DURATION_FOR "No Duration for: ")
                    (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _NO_DURATION_FOR) jm_append_1 (JR.send (JR.get-field f_currentSongSound this) jm_getResource_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
                    (JR.send (JR.send (JR.get-field f_currentSongSound this) jm_getPlayerP_0) jm_addPlayerListener_1 (JR.get-field f_playerListener this))
                    (JR.set-field! f_noDuration this #t)))
                (if (not (eq? _endingCurrentSongSound (NoSound.jm_getInstance_0)))
                    (begin
                    (if (and (eq? _endingCurrentSongSound _startingCurrentSongSound) (= (JR.send (JR.send _endingCurrentSongSound jm_getPlayerP_0) jm_getState_0) (Player.jstatic_STARTED)))
                        (begin
                        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_ALREADY_PLAYING this)) jm_append_1 (JR.send _endingCurrentSongSound jm_getResource_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
                        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_STOPPING this)) jm_append_1 (JR.send _endingCurrentSongSound jm_getResource_0)) jm_append_1 (JR.get-field f_SONG this)) jm_appendlong_1 _duration) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
                        (JR.send (JR.send _endingCurrentSongSound jm_getPlayerP_0) jm_stop_0)
                        (JR.send this jm_waitForStateChange_2 _endingCurrentSongSound _startingCurrentSongSound))
                        (begin
                        (if (= (JR.send (JR.send _endingCurrentSongSound jm_getPlayerP_0) jm_getState_0) (Player.jstatic_STARTED))
                            (begin
                            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_STOPPING this)) jm_append_1 (JR.send _endingCurrentSongSound jm_getResource_0)) jm_append_1 (JR.get-field f_SONG this)) jm_appendlong_1 _duration) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
                            (JR.send (JR.send _endingCurrentSongSound jm_getPlayerP_0) jm_stop_0)
                            (JR.send this jm_waitForStateChange_2 _endingCurrentSongSound _startingCurrentSongSound))
                            (begin
                            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_ALREADY_ENDED this)) jm_append_1 (JR.get-field f_PLAY this)) jm_append_1 (JR.send _startingCurrentSongSound jm_getResource_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
                            (when (AvianUtil.jm_isAvian_0)
                                (begin
                                (JR.send (JR.send _endingCurrentSongSound jm_getPlayerP_0) jm_stop_0)
                                (JR.send (JR.send _startingCurrentSongSound jm_getPlayerP_0) jm_stop_0)))
                            (JR.send (JR.send _startingCurrentSongSound jm_getPlayerP_0) jm_start_0))))))
                    (begin
                    (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_PLAY this)) jm_append_1 (JR.send (JR.get-field f_currentSongSound this) jm_getResource_0)) jm_append_1 (JR.get-field f_SONG this)) jm_appendlong_1 _duration) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
                    (JR.send (JR.send (JR.get-field f_currentSongSound this) jm_getPlayerP_0) jm_start_0)))))))))
    (define/public (jm_waitForStateChange_2 _endingCurrentSongSound _startingCurrentSongSound)
    (let ()
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (= (JR.send (JR.send _endingCurrentSongSound jm_getPlayerP_0) jm_getState_0) (Player.jstatic_STARTED))
                (let/ec jcontinue
            (PreLogUtil.jm_put_3 (JR.get-field f_WAITING_FOR_MEDIA_TO_END this) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (Thread.jm_sleep_1 100)) (jloop))))
        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send (JR.get-field f_playerStateUtil this) jm_convert_1 (JR.send (JR.send _endingCurrentSongSound jm_getPlayerP_0) jm_getState_0))) jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this))) jm_append_1 (JR.get-field f_PLAY this)) jm_append_1 (JR.send _startingCurrentSongSound jm_getResource_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (JR.send (JR.send _startingCurrentSongSound jm_getPlayerP_0) jm_start_0))))
    (define/public (jm_stop_0)
    (let ([_currentSongSound JR.null][_resource JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _resource (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (when (not (eq? (JR.get-field f_currentSongSound this) (NoSound.jm_getInstance_0)))
                (begin
                (set! _resource (JR.send (JR.get-field f_currentSongSound this) jm_getResource_0))))
            (PreLogUtil.jm_putOE_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) _resource) this (JR.get-field f_END (JR.get-field f_commonStrings this)) _e)))])
            (set! _currentSongSound (JR.get-field f_currentSongSound this))
            (when (not (eq? _currentSongSound (NoSound.jm_getInstance_0)))
                (begin
                (JR.set-field! f_stopped this #t)
                (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_ENDING this)) jm_append_1 (JR.send _currentSongSound jm_getResource_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
                (JR.send (JR.send _currentSongSound jm_getPlayerP_0) jm_stop_0)))
            (JR.send (JR.get-field f_timeDelayHelper this) jm_setStartTime_1 0)
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_END (JR.get-field f_commonStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _currentSongSound)) jm_toString_0) this (JR.get-field f_END (JR.get-field f_commonStrings this)))))))))
(define (MusicManager.jclassValue) MusicManager%)
(JR.registerType "MusicManager" MusicManager%)

(define (MusicManager.jinit_2 this _musicServiceClass _songList)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_playerStateUtil this (PlayerStateUtil.jm_getInstance_0))
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 0))
    (set-field! f_playerListener this (MusicManager_MusicManagerPlayerListener.jnew_2 this this))
    (set-field! f_PLAY this "Play ")
    (set-field! f_SONG this " for: ")
    (set-field! f_NEXT_SONG this (JR.concat (JR.get-field f_NEXT (CommonLabels.jm_getInstance_0)) " Song: "))
    (set-field! f_STOPPING this "Stopping Current Song: ")
    (set-field! f_ENDING this "Ending Current Song: ")
    (set-field! f_WAITING_FOR_MEDIA_TO_END this "Waiting for media to end")
    (set-field! f_ALREADY_PLAYING this "Already Playing: ")
    (set-field! f_ALREADY_ENDED this "Last Song already ended: ")
    
    (set-field! f_currentSongSound this (NoSound.jm_getInstance_0))
    (set-field! f_nextSongSound this (NoSound.jm_getInstance_0))
    
    
    (set-field! f_stopped this #t)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_songList this _songList))))
(define (MusicManager.jnew_2 _musicServiceClass _songList)
  (define this (new MusicManager% [jclass "MusicManager"]))
  (MusicManager.jinit_2 this _musicServiceClass _songList)
  this)

;Handle Media ending for Avian
(define MusicManager_MusicManagerPlayerListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.MusicManager_MusicManagerPlayerListener")
    (field [f_jouter JR.null])
    (field [f_musicManager JR.null])
    (define/public (jm_playerUpdate_3 _player _event _eventData)
    (let ()
      (let/ec jreturn
            (PreLogUtil.jm_put_3 _event this (JR.get-field f_PROCESS (JR.get-field f_commonStrings (JR.get-field f_musicManager this))))
            (when (or (or (eq? _event (PlayerListener.jstatic_END_OF_MEDIA)) (eq? _event (PlayerListener.jstatic_STOPPED))) (eq? _event (PlayerListener.jstatic_CLOSED)))
                (begin
                (JR.send (JR.get-field f_musicManager this) jm_reset_0))))))))
(define (MusicManager_MusicManagerPlayerListener.jclassValue) MusicManager_MusicManagerPlayerListener%)
(JR.registerType "MusicManager_MusicManagerPlayerListener" MusicManager_MusicManagerPlayerListener%)

(define (MusicManager_MusicManagerPlayerListener.jinit_2 this _jouter _musicManager)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_musicManager this _musicManager))))
(define (MusicManager_MusicManagerPlayerListener.jnew_2 _jouter _musicManager)
  (define this (new MusicManager_MusicManagerPlayerListener% [jclass "MusicManager_MusicManagerPlayerListener"]))
  (MusicManager_MusicManagerPlayerListener.jinit_2 this _jouter _musicManager)
  this)




