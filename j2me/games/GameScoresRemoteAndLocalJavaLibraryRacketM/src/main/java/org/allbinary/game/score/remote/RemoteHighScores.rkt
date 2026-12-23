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
  "../../../../../java/util/Enumeration.rkt"
  "../../../../../org/allbinary/game/score/HighScores.rkt"
  "../../../../../java/lang/Long.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/game/score/HighScore.rkt" (HighScore.jnew_4)])
(lazy-require ["../../../../../org/allbinary/game/score/RemoteErrorHighScoresSingletonFactory.rkt" (RemoteErrorHighScoresSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/EnumerationUtil.rkt" (EnumerationUtil.jm_getInstance_0)])
(lazy-require ["./RemoteHighScoresProcessorFactory.rkt" (RemoteHighScoresProcessorFactory.jm_getInstance_0)])
(lazy-require ["./RemoteHighScoresSubmissionProcessorFactory.rkt" (RemoteHighScoresSubmissionProcessorFactory.jm_getInstance_0)])
(lazy-require ["./RemoteHighScoresData.rkt" (RemoteHighScoresData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/score/HighScores.rkt"))

(define RemoteHighScores%
  (class HighScores%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.remote.RemoteHighScores")
    (field [f_logUtil JR.null])
    (field [f_enumerationUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_softwareInformation JR.null])
    (field [f_ascending JR.null])
    (field [f_ASCENDING JR.null])
    (define/override (jm_addHighScore_1 _newHighScore)
    (let ()
      (let/ec jreturn
        (JR.send (RemoteHighScoresSubmissionProcessorFactory.jm_getInstance_0) jm_process_3 this (JR.get-field f_abeClientInformation this) _newHighScore))))
    (define/public (jm_update_1 _hashtable)
    (let ([_vector JR.null][_NEXT_ELEMENT JR.null][_commonStrings JR.null][_enumeration JR.null][_nextElement JR.null][_size JR.null][_highScoreVector JR.null][_displayName JR.null][_score JR.null][_longScore JR.null][_highScore JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.send this jm_getList_0) jm_clear_0)
        (set! _vector (JR.send _hashtable jm_get_1 (JR.get-field f_HIGH_SCORES (RemoteHighScoresData.jm_getInstance_0))))
        (if (not (JR.null? _vector))
            (begin
            (set! _size (JR.send _vector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _highScoreVector (JR.send _vector jm_get_1 _index))
                (set! _displayName (JR.send _highScoreVector jm_get_1 0))
                (set! _score (JR.send _highScoreVector jm_get_1 1))
                (set! _longScore (Long.jm_parseLong_1 _score))
                (set! _highScore (HighScore.jnew_4 (JR.i32 (- 1)) _displayName JR.null _longScore))
                (JR.send (JR.send this jm_getList_0) jm_add_1 _highScore))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (set! _NEXT_ELEMENT (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_NEXT (CommonLabels.jm_getInstance_0))) jm_append_1 "Element: ") jm_toString_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (set! _enumeration (JR.send _hashtable jm_elements_0))
            (set! _nextElement JR.null)
            (let/ec jbreak (let jloop () (when (JR.send (JR.get-field f_enumerationUtil this) jm_hasMoreElements_1 _enumeration)
                    (let/ec jcontinue
                (set! _nextElement (JR.send (JR.get-field f_enumerationUtil this) jm_nextElement_1 _enumeration))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat _NEXT_ELEMENT (JR.str _nextElement)) this (JR.get-field f_PROCESS _commonStrings))) (jloop)))))))))
    (define/public (jm_setAscending_1 _ascending)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ascending this _ascending))))
    (define/public (jm_getAscending_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ascending this)))))
    (define/public (jm_getSoftwareInformation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_softwareInformation this)))))))
(define (RemoteHighScores.jclassValue) RemoteHighScores%)
(JR.registerType "RemoteHighScores" RemoteHighScores%)

(JR.registerClass! RemoteHighScores% HighScores% #f)

(define RemoteHighScores.jcell_hashTable 'jnone)
(define (RemoteHighScores.jstatic_hashTable)
  (JR.clinitChain HighScores%)
  (when (eq? RemoteHighScores.jcell_hashTable 'jnone) (set! RemoteHighScores.jcell_hashTable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0)))
  RemoteHighScores.jcell_hashTable)
(define (RemoteHighScores.jsetstatic_hashTable value)
  (JR.clinitChain HighScores%) (set! RemoteHighScores.jcell_hashTable value))

(define (RemoteHighScores.jinit_7 this _abeClientInformation _softwareInformation _gameInfo _heading _columnTwoHeading _ascending _preload)
  (HighScores.jinit_3 this (JR.send _gameInfo jm_toString_0) _heading _columnTwoHeading)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_enumerationUtil this (EnumerationUtil.jm_getInstance_0))
    
    
    
    (set-field! f_ASCENDING this "ASCENDING")
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_softwareInformation this _softwareInformation)
        (JR.send this jm_setAscending_1 _ascending)
        (when _preload
            (begin
            (JR.send (RemoteHighScoresProcessorFactory.jm_getInstance_0) jm_process_3 this (JR.get-field f_abeClientInformation this) _gameInfo))))))
(define (RemoteHighScores.jnew_7 _abeClientInformation _softwareInformation _gameInfo _heading _columnTwoHeading _ascending _preload)
  (JR.clinitChain HighScores%)
  (define this (new RemoteHighScores% [jclass "RemoteHighScores"]))
  (RemoteHighScores.jinit_7 this _abeClientInformation _softwareInformation _gameInfo _heading _columnTwoHeading _ascending _preload)
  this)

(define (RemoteHighScores.jm_getInstance_6 _abeClientInformation _softwareInformation _gameInfo _heading _columnTwoHeading _isAscending)
  (JR.clinitChain HighScores%)
    (let ()
      (let/ec jreturn
        (jreturn (RemoteHighScores.jm_getInstancePreload_7 _abeClientInformation _softwareInformation _gameInfo _heading _columnTwoHeading _isAscending #t)))))

(define (RemoteHighScores.jm_getInstancePreload_7 _abeClientInformation _softwareInformation _gameInfo _heading _columnTwoHeading _isAscending _preload)
  (JR.clinitChain HighScores%)
    (let ([_logUtil JR.null][_highScores JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) (RemoteErrorHighScoresSingletonFactory.jm_getInstance_0) (JR.get-field f_GET_INSTANCE _commonStrings) _e)
            (jreturn (RemoteErrorHighScoresSingletonFactory.jm_getInstance_0))))])
            (set! _highScores (JR.send (RemoteHighScores.jstatic_hashTable) jm_get_1 _gameInfo))
            (when (JR.null? _highScores)
                (begin
                (set! _highScores (RemoteHighScores.jnew_7 _abeClientInformation _softwareInformation _gameInfo _heading _columnTwoHeading _isAscending _preload))
                (JR.send (RemoteHighScores.jstatic_hashTable) jm_put_2 _gameInfo _highScores)))
            (jreturn _highScores)))))



