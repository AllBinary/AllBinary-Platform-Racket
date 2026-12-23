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
;; package org.allbinary.game.score.remote

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Long.rkt"
  "./RemoteHighScoresSubmissionProcessorInterface.rkt")
(lazy-require ["../../../../../org/allbinary/game/GameInfoData.rkt" (GameInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/configuration/GameConfigurationCentral.rkt" (GameConfigurationCentral.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient.rkt" (XmlRpcAbeClient.jstatic_isOnline)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/crypt/jcehelper/NoCrypt.rkt" (NoCrypt.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(lazy-require ["./RemoteHighScoresData.rkt" (RemoteHighScoresData.jm_getInstance_0)])
(lazy-require ["./XmlRpcRemoteHighScoresClient.rkt" (XmlRpcRemoteHighScoresClient.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./RemoteHighScoresSubmissionProcessorInterface.rkt"))

(define RemoteHighScoresSubmissionProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_noCrypt JR.null])
    (define/public (jm_process_3 _remoteHighScores _abeClientInformation _highScore)
    (let ([_gameInfoData JR.null][_hashtable JR.null][_displayInfoSingleton JR.null][_resultHashtable JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Begin Remote HighScores Submission" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (set! _gameInfoData (GameInfoData.jm_getInstance_0))
            (set! _hashtable (JR.send _abeClientInformation jm_toHashtable_0))
            (JR.send (HashtableUtil.jm_getInstance_0) jm_putAll_2 (JR.send (JR.send _highScore jm_getGameInfo_0) jm_toHashtable_0) _hashtable)
            (JR.send _hashtable jm_put_2 (JR.get-field f_CUSTOMER_USER_NAME (RemoteHighScoresData.jm_getInstance_0)) "None")
            (JR.send _hashtable jm_put_2 (JR.get-field f_DISPLAY_NAME (RemoteHighScoresData.jm_getInstance_0)) (JR.send _highScore jm_getName_0))
            (JR.send _hashtable jm_put_2 (JR.get-field f_SOFTWARE_INFORMATION _gameInfoData) (JR.toString (JR.send _remoteHighScores jm_getSoftwareInformation_0)))
            (JR.send _hashtable jm_put_2 (JR.get-field f_ASCENDING _remoteHighScores) (JR.toString (JR.send _remoteHighScores jm_getAscending_0)))
            (set! _displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
            (JR.send _hashtable jm_put_2 (JR.get-field f_ORIENTATION _displayInfoSingleton) (JR.send (BooleanFactory.jm_getInstance_0) jm_toStringb_1 (JR.send _displayInfoSingleton jm_isPortrait_0)))
            (JR.send _hashtable jm_put_2 (JR.get-field f_GAME_CONFIGURATION (RemoteHighScoresData.jm_getInstance_0)) (JR.send (GameConfigurationCentral.jm_getInstance_0) jm_toString_0))
            (JR.send _hashtable jm_put_2 (JR.get-field f_SCORE (RemoteHighScoresData.jm_getInstance_0)) (JR.str (JR.send _highScore jm_getScore_0)))
            (when (XmlRpcAbeClient.jstatic_isOnline)
                (begin
                (set! _resultHashtable (JR.send (XmlRpcRemoteHighScoresClient.jnew_3 _abeClientInformation "highscoresubmissionservicessl.php" "HighScoreSubmissionService.process") jm_get_2 _hashtable (JR.get-field f_noCrypt this)))
                (JR.send _remoteHighScores jm_update_1 _resultHashtable)))))))))
(define (RemoteHighScoresSubmissionProcessor.jclassValue) RemoteHighScoresSubmissionProcessor%)
(JR.registerType "RemoteHighScoresSubmissionProcessor" RemoteHighScoresSubmissionProcessor%)

(define (RemoteHighScoresSubmissionProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_noCrypt this (NoCrypt.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (RemoteHighScoresSubmissionProcessor.jnew_0)
  (define this (new RemoteHighScoresSubmissionProcessor% [jclass "RemoteHighScoresSubmissionProcessor"]))
  (RemoteHighScoresSubmissionProcessor.jinit_0 this)
  this)



