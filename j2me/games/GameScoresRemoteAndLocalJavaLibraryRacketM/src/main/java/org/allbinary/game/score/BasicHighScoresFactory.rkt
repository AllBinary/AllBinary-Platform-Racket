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
;; package org.allbinary.game.score

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./HighScoresBase.rkt")
(lazy-require ["../../../../org/allbinary/thread/ARunnable.rkt" (ARunnable.jnew_0 ARunnable.jclassValue ARunnable.jinit_0)])
(lazy-require ["../../../../org/allbinary/game/BasicHighScoresGameInfoFactory.rkt" (BasicHighScoresGameInfoFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/remote/RemoteHighScores.rkt" (RemoteHighScores.jm_getInstancePreload_7)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/SecondaryThreadPool.rkt" (SecondaryThreadPool.jm_getInstance_0)])
(lazy-require ["./RecordStoreHighScores.rkt" (RecordStoreHighScores.jm_getInstance_6)])
(lazy-require ["./ScoreComparator.rkt" (ScoreComparator.jnew_1)])
(lazy-require ["./LastFetchHighScoresFactory.rkt" (LastFetchHighScoresFactory.jm_getInstance_0)])
(lazy-require ["./HighScoresHelper2.rkt" (HighScoresHelper2.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./HighScoresBase.rkt"))

(define BasicHighScoresFactory%
  (class HighScoresBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.BasicHighScoresFactory")
    (field [f_logUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_softwareInformation JR.null])
    (field [f_highScoresArray JR.null])
    (field [f_TOP JR.null])
    (field [f_SCORES JR.null])
    (field [f_PERSONAL_HIGH_SCORES JR.null])
    (field [f_WORLD_TOP_SCORES JR.null])
    (field [f_FETCH JR.null])
    (define/override (jm_fetchHighScores_2 _gameInfo _highScoresResultsListener)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Getting Remote/Local HighScores" this (JR.get-field f_FETCH this))
        (JR.send this jm_fetchHighScoresPreload_3 _gameInfo _highScoresResultsListener #t))))
    (define/override (jm_fetchHighScoresPreload_3 _gameInfo _highScoresResultsListener _preload)
    (let ([_logUtil JR.null][_gameType JR.null][_gameTypeFactory JR.null][_gameInfo2 JR.null])
      (let/ec jreturn
        (JR.send (SecondaryThreadPool.jm_getInstance_0) jm_runTask_1 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_logUtil JR.null][_gameType JR.null][_gameTypeFactory JR.null][_gameInfo2 JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION (get-field f_commonStrings this)) janonSelf (get-field f_FETCH this) _e)))])
                    (send _logUtil jm_putF_3 (get-field f_START (get-field f_commonStrings this)) janonSelf (get-field f_FETCH this))
                    (vector-set! (get-field f_highScoresArray this) 0 (RecordStoreHighScores.jm_getInstance_6 (get-field f_abeClientInformation this) _gameInfo (get-field f_TOP this) (get-field f_PERSONAL_HIGH_SCORES this) (get-field f_SCORES this) (ScoreComparator.jnew_1 #t)))
                    (set! _gameType (send _gameInfo jm_getGameType_0))
                    (set! _gameTypeFactory (GameTypeFactory.jm_getInstance_0))
                    (set! _gameInfo2 _gameInfo)
                    (if (or (eq? _gameType (get-field f_SINGLE_PLAYER _gameTypeFactory)) (eq? _gameType (get-field f_BOT _gameTypeFactory)))
                        (begin
                        (set! _gameInfo2 (get-field f_SINGLE_PLAYER_SERVER (BasicHighScoresGameInfoFactory.jm_getInstance_0))))
                        (when (eq? _gameType (get-field f_MULTI_PLAYER _gameTypeFactory))
                        (begin
                        (set! _gameInfo2 (get-field f_MULTI_PLAYER_SERVER (BasicHighScoresGameInfoFactory.jm_getInstance_0))))))
                    (vector-set! (get-field f_highScoresArray this) 1 (RemoteHighScores.jm_getInstancePreload_7 (get-field f_abeClientInformation this) (get-field f_softwareInformation this) _gameInfo2 (get-field f_WORLD_TOP_SCORES this) (get-field f_SCORES this) (get-field f_FALSE (BooleanFactory.jm_getInstance_0)) _preload))
                    (send _logUtil jm_putF_3 (get-field f_END (get-field f_commonStrings this)) janonSelf (get-field f_FETCH this))
                    (set-field! f_highScoresArray (LastFetchHighScoresFactory.jm_getInstance_0) (get-field f_highScoresArray this))
                    (send _highScoresResultsListener jm_setHighScoresArray_1 (get-field f_highScoresArray this))))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))
    (define/override (jm_createHighScoresHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (HighScoresHelper2.jnew_0)))))))
(define (BasicHighScoresFactory.jclassValue) BasicHighScoresFactory%)
(JR.registerType "BasicHighScoresFactory" BasicHighScoresFactory%)

(JR.registerClass! BasicHighScoresFactory% HighScoresBase% #f)

(define (BasicHighScoresFactory.jinit_2 this _abeClientInformation _softwareInformation)
  (HighScoresBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (set-field! f_highScoresArray this (JR.newArray JR.null 2))
    (set-field! f_TOP this "Top")
    (set-field! f_SCORES this "Scores")
    (set-field! f_PERSONAL_HIGH_SCORES this "Personal Top Scores")
    (set-field! f_WORLD_TOP_SCORES this "World Top Scores")
    (set-field! f_FETCH this "fetchHighScores")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_softwareInformation this _softwareInformation))))
(define (BasicHighScoresFactory.jnew_2 _abeClientInformation _softwareInformation)
  (JR.clinitChain HighScoresBase%)
  (define this (new BasicHighScoresFactory% [jclass "BasicHighScoresFactory"]))
  (BasicHighScoresFactory.jinit_2 this _abeClientInformation _softwareInformation)
  this)

(define (BasicHighScoresFactory.jm_loaded_1 _index2)
  (JR.clinitChain HighScoresBase%)
    (let ()
      (let/ec jreturn
        (when (>= _index2 0)
            (begin
            (jreturn #t)))
        (jreturn #f))))



