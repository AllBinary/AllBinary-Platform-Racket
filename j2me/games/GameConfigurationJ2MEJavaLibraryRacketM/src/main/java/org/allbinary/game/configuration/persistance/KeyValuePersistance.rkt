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
;; package org.allbinary.game.configuration.persistance

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../java/io/DataInputStream.rkt"
  "../../../../../java/io/DataOutputStream.rkt"
  "./BasicPersitance.rkt")
(lazy-require ["../../../../../javax/microedition/rms/RecordStore.rkt" (RecordStore.jm_openRecordStore_2)])
(lazy-require ["../../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/ABHashtable.rkt" (ABHashtable.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(lazy-require ["./NullRecordStore.rkt" (NullRecordStore.jstatic_NULL_RECORD_STORE)])
(lazy-require ["./NullRecordFilter.rkt" (NullRecordFilter.jstatic_NULL_RECORD_FILTER)])
(lazy-require ["./NullRecordComparator.rkt" (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR)])
(provide (all-defined-out))
(provide (all-from-out "./BasicPersitance.rkt"))

(define KeyValuePersistance%
  (class BasicPersitance%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.persistance.KeyValuePersistance")
    (field [f_tsUtil JR.null])
    (define/public (jm_loadAll_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (JR.send this jm_loadAllSize_2 _abeClientInformation 1))))
    (define/public (jm_loadAllSize_2 _abeClientInformation _size)
    (let ([_recordStore JR.null][_recordEnum JR.null][_hashtable JR.null][_name JR.null][_value JR.null][_smallIntegerSingletonFactory JR.null][_stringBuffer JR.null][_recordAsBytes JR.null][_byteArrayInputStream JR.null][_inputStream JR.null][_id JR.null][_index JR.null])
      (let/ec jreturn
        (set! _recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 _abeClientInformation) #t))
            (set! _recordEnum (JR.send _recordStore jm_enumerateRecords_3 (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) #t))
            (set! _hashtable JR.null)
            (set! _name JR.null)
            (set! _value JR.null)
            (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _recordAsBytes JR.null)
            (set! _byteArrayInputStream JR.null)
            (set! _inputStream JR.null)
            (let/ec jbreak (let jloop () (when (JR.send _recordEnum jm_hasNextElement_0)
                    (let/ec jcontinue
                (set! _id (JR.send _recordEnum jm_nextRecordId_0))
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_LOADING_ID (JR.get-field f_persistanceStrings this))) jm_appendint_1 _id) jm_toString_0) this (JR.get-field f_LOAD_ALL (JR.get-field f_persistanceStrings this)))
                (set! _recordAsBytes (JR.send (JR.get-field f_tsUtil this) jm_getRecord_2 _recordStore _id))
                (when (not (JR.null? _recordAsBytes))
                    (begin
                    (set! _byteArrayInputStream (ByteArrayInputStream.jnew_1 _recordAsBytes))
                    (set! _inputStream (DataInputStream.jnew_1 _byteArrayInputStream))
                    (set! _hashtable (ABHashtable.jnew_0))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index _size)
                            (let/ec jcontinue
                        (set! _name (JR.send _inputStream jm_readUTF_0))
                        (JR.send _inputStream jm_readUTF_0)
                        (set! _value (JR.send _inputStream jm_readUTF_0))
                        (JR.send _hashtable jm_put_2 _name _value))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (JR.send (JR.get-field f_valueList this) jm_add_1 _hashtable)
                    (JR.send (JR.get-field f_idList this) jm_add_1 (JR.send _smallIntegerSingletonFactory jm_getAt_1 _id))))) (jloop))))))
            (lambda ()
            (when (not (JR.null? _recordStore))
                (begin
                (PreLogUtil.jm_put_3 (JR.get-field f_CLOSING_RECORDSTORE (JR.get-field f_persistanceStrings this)) this (JR.get-field f_LOAD_ALL (JR.get-field f_persistanceStrings this)))
                (JR.send _recordStore jm_closeRecordStore_0))))))))
    (define/public (jm_save_2 _abeClientInformation _hashtable)
    (let ([_recordStore JR.null][_byteArrayOutputStream JR.null][_outputStream JR.null][_value JR.null][_commonSeps JR.null][_objectArray JR.null][_anyType JR.null][_size JR.null][_index JR.null][_tsUtil JR.null][_savedGameBytes JR.null])
      (let/ec jreturn
        (set! _recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_SAVING (JR.get-field f_persistanceStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _hashtable)) jm_toString_0) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)))
            (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 _abeClientInformation) #t))
            (set! _byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (set! _outputStream (DataOutputStream.jnew_1 _byteArrayOutputStream))
            (set! _value JR.null)
            (set! _commonSeps (CommonSeps.jm_getInstance_0))
            (set! _objectArray (JR.send (HashtableUtil.jm_getInstance_0) jm_getKeysAsArray_1 _hashtable))
            (set! _anyType JR.null)
            (set! _size (JR.length _objectArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _outputStream jm_writeUTF_1 (vector-ref _objectArray _index))
                (JR.send _outputStream jm_writeUTF_1 (JR.get-field f_EQUALS _commonSeps))
                (set! _anyType (vector-ref _objectArray _index))
                (set! _value (JR.send _hashtable jm_get_1 _anyType))
                (JR.send _outputStream jm_writeUTF_1 _value))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _tsUtil (TsUtil.jm_getInstance_0))
            (set! _savedGameBytes (JR.send _tsUtil jm_getByteArray_1 (JR.send _byteArrayOutputStream jm_toString_0)))
            (JR.send _recordStore jm_addRecord_3 _savedGameBytes 0 (JR.length _savedGameBytes))))
            (lambda ()
            (when (not (JR.null? _recordStore))
                (begin
                (PreLogUtil.jm_put_3 (JR.get-field f_CLOSING_RECORDSTORE (JR.get-field f_persistanceStrings this)) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)))
                (JR.send _recordStore jm_closeRecordStore_0))))))))
    (define/public (jm_get_1 _index)
    (let ([_hashtable JR.null])
      (let/ec jreturn
        (set! _hashtable (vector-ref (JR.get-field f_objectArray (JR.get-field f_valueList this)) _index))
        (jreturn _hashtable))))))
(define (KeyValuePersistance.jclassValue) KeyValuePersistance%)
(JR.registerType "KeyValuePersistance" KeyValuePersistance%)

(JR.registerClass! KeyValuePersistance% BasicPersitance% #f)

(define (KeyValuePersistance.jinit_1 this _recordId)
  (BasicPersitance.jinit_1 this _recordId)
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (KeyValuePersistance.jnew_1 _recordId)
  (JR.clinitChain BasicPersitance%)
  (define this (new KeyValuePersistance% [jclass "KeyValuePersistance"]))
  (KeyValuePersistance.jinit_1 this _recordId)
  this)



