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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/configuration/persistance/BasicPersitance.rkt")
(lazy-require ["../../../../javax/microedition/rms/RecordStore.rkt" (RecordStore.jm_openRecordStore_2)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/NullRecordComparator.rkt" (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/NullRecordFilter.rkt" (NullRecordFilter.jstatic_NULL_RECORD_FILTER)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/configuration/persistance/BasicPersitance.rkt"))

;GameInputNoPersistanceLibrary
(define InputPersistance%
  (class BasicPersitance%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.InputPersistance")
    (field [f_hashtableUtil JR.null])
    (define/public (jm_loadAll_1 _abeClientInformation)
    (let ([_recordStore JR.null][_recordEnum JR.null][_hashtable JR.null][_stringBuffer JR.null][_smallIntegerSingletonFactory JR.null][_id JR.null])
      (let/ec jreturn
        (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 _abeClientInformation) #t))
        (set! _recordEnum (JR.send _recordStore jm_enumerateRecords_3 (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) #t))
        (set! _hashtable JR.null)
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _id 0)
        (let/ec jbreak (let jloop () (when (JR.send _recordEnum jm_hasNextElement_0)
                (let/ec jcontinue
            (set! _id (JR.send _recordEnum jm_nextRecordId_0))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_LOADING_ID (JR.get-field f_persistanceStrings this))) jm_appendint_1 _id) jm_toString_0) this (JR.get-field f_LOAD_ALL (JR.get-field f_persistanceStrings this)))
            (set! _hashtable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
            (JR.send (JR.get-field f_valueList this) jm_add_1 _hashtable)
            (JR.send (JR.get-field f_idList this) jm_add_1 (JR.send _smallIntegerSingletonFactory jm_getAt_1 _id))) (jloop))))
        (JR.send _recordStore jm_closeRecordStore_0))))
    (define/public (jm_save_2 _abeClientInformation _hashtable)
    (let ([_recordStore JR.null][_gameActionInput JR.null][_list JR.null][_input JR.null][_inputObjectArray JR.null][_size JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_NOT_SAVING (JR.get-field f_persistanceStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _hashtable)) jm_toString_0) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)))
        (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 _abeClientInformation) #t))
        (set! _gameActionInput JR.null)
        (set! _list JR.null)
        (set! _input JR.null)
        (set! _inputObjectArray (JR.send (JR.get-field f_hashtableUtil this) jm_getKeysAsArray_1 _hashtable))
        (set! _size (JR.length _inputObjectArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _gameActionInput (vector-ref _inputObjectArray _index))
            (set! _list (JR.send _hashtable jm_get_1 (vector-ref _inputObjectArray _index)))
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 (JR.send _list jm_size_0))
                    (let/ec jcontinue
                (set! _input (JR.send _list jm_get_1 _index2)))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _recordStore jm_closeRecordStore_0))))))
(define (InputPersistance.jclassValue) InputPersistance%)
(JR.registerType "InputPersistance" InputPersistance%)

(JR.registerClass! InputPersistance% BasicPersitance% #f)

(define (InputPersistance.jinit_1 this _name)
  (BasicPersitance.jinit_1 this _name)
    (set-field! f_hashtableUtil this (HashtableUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (InputPersistance.jnew_1 _name)
  (JR.clinitChain BasicPersitance%)
  (define this (new InputPersistance% [jclass "InputPersistance"]))
  (InputPersistance.jinit_1 this _name)
  this)



