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
  "../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../java/io/DataInputStream.rkt"
  "../../../../java/io/EOFException.rkt"
  "../../../../java/io/IOException.rkt"
  "./HighScores.rkt")
(lazy-require ["../../../../javax/microedition/rms/RecordComparator.rkt" (RecordComparator.jstatic_PRECEDES RecordComparator.jstatic_FOLLOWS)])
(lazy-require ["../../../../javax/microedition/rms/RecordStore.rkt" (RecordStore.jm_openRecordStore_2)])
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameInfo.rkt" (GameInfo.jstatic_NONE)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/NullRecordComparator.rkt" (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/NullRecordFilter.rkt" (NullRecordFilter.jstatic_NULL_RECORD_FILTER)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/NullRecordStore.rkt" (NullRecordStore.jstatic_NULL_RECORD_STORE)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/persistance/PlatformRecordIdUtil.rkt" (PlatformRecordIdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./HighScore.rkt" (HighScore.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "./HighScores.rkt"))

(define RecordStoreHighScores%
  (class HighScores%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.score.RecordStoreHighScores")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_platformRecordIdUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_RECORD_ID JR.null])
    (field [f_MAXHIGHSCORES 0])
    (field [f_gameInfo JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_recordComparatorInterface JR.null])
    (define/public (jm_getRecordId_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_platformRecordIdUtil this) jm_getRecordId_2 _abeClientInformation (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send this jm_getName_0)) jm_append_1 (JR.get-field f_RECORD_ID this)) jm_toString_0))))))
    (define/override (jm_addHighScore_1 _newHighScore)
    (let ([_recordStore JR.null][_highScoreBytes JR.null][_recordId JR.null])
      (let/ec jreturn
        (set! _recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "RecordStoreException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)) _e)))][(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)) _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Adding HighScore: ") jm_appendlong_1 (JR.send _newHighScore jm_getScore_0)) jm_toString_0) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)))
            (when (JR.send this jm_isTooManyHighScores_0)
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Removing Lowest Score" this (JR.get-field f_ADD (JR.get-field f_commonStrings this)))
                (JR.send this jm_removeLowestHighScore_0)))
            (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 (JR.get-field f_abeClientInformation this)) #t))
            (set! _highScoreBytes (JR.send _newHighScore jm_getAsBytes_0))
            (set! _recordId (JR.send _recordStore jm_addRecord_3 _highScoreBytes 0 (JR.length _highScoreBytes)))
            (JR.send this jm_load_0)))
            (lambda ()
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "RecordStoreException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)) _e)))])
                (when (not (JR.null? _recordStore))
                    (begin
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this (JR.get-field f_ADD (JR.get-field f_commonStrings this)))
                    (JR.send _recordStore jm_closeRecordStore_0)))))))))
    (define/public (jm_removeLowestHighScore_0)
    (let ([_recordStore JR.null][_recordEnum JR.null][_scoreComparator JR.null][_bestHighScore JR.null][_recordAsBytes JR.null][_byteArrayInputStream JR.null][_inputStream JR.null][_id JR.null][_name JR.null][_nextScore JR.null][_nextCurrentHighScore JR.null])
      (let/ec jreturn
        (set! _recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "RecordStoreException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removeLowestHighScore" _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removeLowestHighScore" _e)))])
            (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 (JR.get-field f_abeClientInformation this)) #t))
            (set! _recordEnum (JR.send _recordStore jm_enumerateRecords_3 (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) #t))
            (set! _scoreComparator (JR.get-field f_recordComparatorInterface this))
            (set! _bestHighScore (HighScore.jnew_4 (JR.i32 (- 1)) "none" (GameInfo.jstatic_NONE) (JR.send _scoreComparator jm_getBestScore_0)))
            (set! _recordAsBytes JR.null)
            (set! _byteArrayInputStream JR.null)
            (set! _inputStream JR.null)
            (let/ec jbreak (let jloop () (when (JR.send _recordEnum jm_hasNextElement_0)
                    (let/ec jcontinue
                (set! _id (JR.send _recordEnum jm_nextRecordId_0))
                (set! _recordAsBytes (JR.send (JR.get-field f_tsUtil this) jm_getRecord_2 _recordStore _id))
                (when (not (JR.null? _recordAsBytes))
                    (begin
                    (set! _byteArrayInputStream (ByteArrayInputStream.jnew_1 _recordAsBytes))
                    (set! _inputStream (DataInputStream.jnew_1 _byteArrayInputStream))
                    (set! _name (JR.send _inputStream jm_readUTF_0))
                    (set! _nextScore (JR.send _inputStream jm_readLong_0))
                    (set! _nextCurrentHighScore (HighScore.jnew_4 _id _name (GameInfo.jstatic_NONE) _nextScore))
                    (when (= (JR.send (JR.get-field f_recordComparatorInterface this) jm_compare_2 (JR.send _nextCurrentHighScore jm_getAsBytes_0) (JR.send _bestHighScore jm_getAsBytes_0)) (RecordComparator.jstatic_FOLLOWS))
                        (begin
                        (set! _bestHighScore _nextCurrentHighScore)))))) (jloop))))
            (when (not (= (JR.send _bestHighScore jm_getId_0) (JR.i32 (- 1))))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Removing Lowest HighScore: ") jm_appendlong_1 (JR.send _bestHighScore jm_getScore_0)) jm_toString_0) this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)))
                (JR.send _recordStore jm_deleteRecord_1 (JR.send _bestHighScore jm_getId_0))))))
            (lambda ()
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "RecordStoreException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removeLowestHighScore" _e)))])
                (when (not (JR.null? _recordStore))
                    (begin
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this "removeLowestHighScore")
                    (JR.send _recordStore jm_closeRecordStore_0)))))))))
    (define/public (jm_load_0)
    (let ([_recordStore JR.null][_recordEnum JR.null][_recordAsBytes JR.null][_byteArrayInputStream JR.null][_inputStream JR.null][_id JR.null][_name JR.null][_score JR.null][_newHighScore JR.null][_list JR.null][_size JR.null][_lastIndex JR.null][_highScore JR.null][_index JR.null])
      (let/ec jreturn
        (set! _recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "RecordStoreNotFoundException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "No High Scores" this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)) _e)))][(lambda (jerror) (JR.catches? jerror "RecordStoreException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_UNKNOWN (JR.get-field f_commonStrings this)) this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)) _e)))][(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_UNKNOWN (JR.get-field f_commonStrings this)) this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)) _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_UNKNOWN (JR.get-field f_commonStrings this)) this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)) _e)))])
            (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 (JR.get-field f_abeClientInformation this)) #t))
            (JR.send this jm_setList_1 (BasicArrayListD.jnew_0))
            (set! _recordEnum (JR.send _recordStore jm_enumerateRecords_3 (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) #t))
            (set! _recordAsBytes JR.null)
            (set! _byteArrayInputStream JR.null)
            (set! _inputStream JR.null)
            (let/ec jbreak (let jloop () (when (JR.send _recordEnum jm_hasNextElement_0)
                    (let/ec jcontinue
                (set! _id (JR.send _recordEnum jm_nextRecordId_0))
                (set! _recordAsBytes (JR.send (JR.get-field f_tsUtil this) jm_getRecord_2 _recordStore _id))
                (when (not (JR.null? _recordAsBytes))
                    (begin
                    (set! _byteArrayInputStream (ByteArrayInputStream.jnew_1 _recordAsBytes))
                    (set! _inputStream (DataInputStream.jnew_1 _byteArrayInputStream))
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "EOFException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (JR.send (JR.get-field f_logUtil this) jm_put_4 "EOF" this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)) _e)
                        (raise _e)))])
                        (set! _name (JR.send _inputStream jm_readUTF_0))
                        (set! _score (JR.send _inputStream jm_readLong_0))
                        (set! _newHighScore (HighScore.jnew_4 _id _name (GameInfo.jstatic_NONE) _score))
                        (set! _list (JR.send this jm_getList_0))
                        (set! _size (JR.send _list jm_size_0))
                        (set! _lastIndex _size)
                        (begin
                            (set! _index 0)
                            (let/ec jbreak (let jloop () (when (< _index _size)
                                (let/ec jcontinue
                            (set! _highScore (vector-ref (JR.get-field f_objectArray _list) _index))
                            (when (= (JR.send (JR.get-field f_recordComparatorInterface this) jm_compare_2 (JR.send _newHighScore jm_getAsBytes_0) (JR.send _highScore jm_getAsBytes_0)) (RecordComparator.jstatic_PRECEDES))
                                (begin
                                (set! _lastIndex _index)
                                (jbreak (void)))))
                                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                        (JR.send _list jm_addAt_2 _lastIndex _newHighScore))))) (jloop))))))
            (lambda ()
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "RecordStoreException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)) _e)))])
                (when (not (JR.null? _recordStore))
                    (begin
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this (JR.get-field f_LOAD (JR.get-field f_commonStrings this)))
                    (JR.send _recordStore jm_closeRecordStore_0)))))))))
    (define/public (jm_isTooManyHighScores_0)
    (let ()
      (let/ec jreturn
        (if (and (not (JR.null? (JR.send this jm_getList_0))) (< (JR.send (JR.send this jm_getList_0) jm_size_0) (JR.get-field f_MAXHIGHSCORES this)))
            (begin
            (jreturn #f))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "HighScores RecordStore Max Reached: ") jm_appendint_1 (JR.get-field f_MAXHIGHSCORES this)) jm_toString_0) this "isTooManyHighScores")
            (jreturn #t))))))
    (define/override (jm_isBestScore_1 _newHighScore)
    (let ([_list JR.null][_size JR.null][_highScore JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)) _e)
            (raise _e)))])
            (if (not (JR.send this jm_isTooManyHighScores_0))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Slot Available for a High Score" this "isBestScore")
                (jreturn #t))
                (begin
                (set! _list (JR.send this jm_getList_0))
                (set! _size (JR.send _list jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _highScore (vector-ref (JR.get-field f_objectArray _list) _index))
                    (when (= (JR.send (JR.get-field f_recordComparatorInterface this) jm_compare_2 (JR.send _newHighScore jm_getAsBytes_0) (JR.send _highScore jm_getAsBytes_0)) (RecordComparator.jstatic_FOLLOWS))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Obtained a High Score" this "isBestScore")
                        (jreturn #t))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Not a High Score" this "isBestScore")
            (jreturn #f)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_list JR.null][_size JR.null][_highScore JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (set! _list (JR.send this jm_getList_0))
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _highScore (vector-ref (JR.get-field f_objectArray _list) _index))
            (JR.send _stringBuffer jm_append_1 (JR.send _highScore jm_getScoreString_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMA_SEP (CommonSeps.jm_getInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (RecordStoreHighScores.jclassValue) RecordStoreHighScores%)
(JR.registerType "RecordStoreHighScores" RecordStoreHighScores%)

(JR.registerClass! RecordStoreHighScores% HighScores% #f)

(define RecordStoreHighScores.jcell_hashTable 'jnone)
(define (RecordStoreHighScores.jstatic_hashTable)
  (JR.clinitChain HighScores%)
  (when (eq? RecordStoreHighScores.jcell_hashTable 'jnone) (set! RecordStoreHighScores.jcell_hashTable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0)))
  RecordStoreHighScores.jcell_hashTable)
(define (RecordStoreHighScores.jsetstatic_hashTable value)
  (JR.clinitChain HighScores%) (set! RecordStoreHighScores.jcell_hashTable value))

(define (RecordStoreHighScores.jinit_6 this _abeClientInformation _gameInfo _name _heading _columnTwoHeading _recordComparatorInterface)
  (HighScores.jinit_3 this _name _heading _columnTwoHeading)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_platformRecordIdUtil this (PlatformRecordIdUtil.jm_getInstance_0))
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (set-field! f_RECORD_ID this "_HS")
    (set-field! f_MAXHIGHSCORES this 100)
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_gameInfo this _gameInfo)
        (JR.set-field! f_recordComparatorInterface this _recordComparatorInterface)
        (JR.send this jm_load_0))))
(define (RecordStoreHighScores.jnew_6 _abeClientInformation _gameInfo _name _heading _columnTwoHeading _recordComparatorInterface)
  (JR.clinitChain HighScores%)
  (define this (new RecordStoreHighScores% [jclass "RecordStoreHighScores"]))
  (RecordStoreHighScores.jinit_6 this _abeClientInformation _gameInfo _name _heading _columnTwoHeading _recordComparatorInterface)
  this)

(define (RecordStoreHighScores.jm_getInstance_6 _abeClientInformation _gameInfo _highScoreName _heading _columnTwoHeading _recordComparatorInterface)
  (JR.clinitChain HighScores%)
    (let ([_highScoresCanBeNull JR.null][_highScores JR.null])
      (let/ec jreturn
        (set! _highScoresCanBeNull (JR.send (RecordStoreHighScores.jstatic_hashTable) jm_get_1 _highScoreName))
        (when (JR.null? _highScoresCanBeNull)
            (begin
            (set! _highScores (RecordStoreHighScores.jnew_6 _abeClientInformation _gameInfo _highScoreName _heading _columnTwoHeading _recordComparatorInterface))
            (JR.send (RecordStoreHighScores.jstatic_hashTable) jm_put_2 (JR.send _highScores jm_getName_0) _highScores)
            (jreturn _highScores)))
        (jreturn _highScoresCanBeNull))))



