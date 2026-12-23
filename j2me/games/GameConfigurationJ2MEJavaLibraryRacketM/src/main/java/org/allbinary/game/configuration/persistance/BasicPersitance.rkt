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
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../javax/microedition/rms/RecordStore.rkt" (RecordStore.jm_deleteRecordStore_1 RecordStore.jm_openRecordStore_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/persistance/PlatformRecordIdUtil.rkt" (PlatformRecordIdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./PersistanceStrings.rkt" (PersistanceStrings.jm_getInstance_0)])
(lazy-require ["./NullRecordStore.rkt" (NullRecordStore.jstatic_NULL_RECORD_STORE)])
(provide (all-defined-out))

(define BasicPersitance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.persistance.BasicPersitance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_persistanceStrings JR.null])
    (field [f_platformRecordIdUtil JR.null])
    (field [f_recordId JR.null])
    (field [f_valueList JR.null])
    (field [f_idList JR.null])
    (define/public (jm_deleteRecoreStore_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (RecordStore.jm_deleteRecordStore_1 (JR.send this jm_getRecordId_1 _abeClientInformation)))))
    (define/public (jm_deleteAll_1 _abeClientInformation)
    (let ([_size JR.null][_integer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_idList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _integer (vector-ref (JR.get-field f_objectArray (JR.get-field f_idList this)) _index))
            (JR.send this jm_delete_2 _abeClientInformation (JR.i32 (JR.toIntegral _integer))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_clear_0))))
    (define/public (jm_delete_2 _abeClientInformation _deleteId)
    (let ([_recordStore JR.null])
      (let/ec jreturn
        (set! _recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_DELETING_WITH_ID (JR.get-field f_persistanceStrings this))) jm_appendint_1 _deleteId) jm_toString_0) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))
            (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 _abeClientInformation) #t))
            (JR.send _recordStore jm_deleteRecord_1 _deleteId)))
            (lambda ()
            (when (not (JR.null? _recordStore))
                (begin
                (PreLogUtil.jm_put_3 (JR.get-field f_CLOSING_RECORDSTORE (JR.get-field f_persistanceStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))
                (JR.send _recordStore jm_closeRecordStore_0))))))))
    (define/public (jm_getRecordId_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_platformRecordIdUtil this) jm_getRecordId_2 _abeClientInformation (JR.get-field f_recordId this))))))
    (define/public (jm_getList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_valueList this)))))
    (define/public (jm_getIds_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_idList this)))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_valueList this) jm_clear_0)
        (JR.send (JR.get-field f_idList this) jm_clear_0))))))
(define (BasicPersitance.jclassValue) BasicPersitance%)
(JR.registerType "BasicPersitance" BasicPersitance%)

(define (BasicPersitance.jinit_1 this _recordId)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_persistanceStrings this (PersistanceStrings.jm_getInstance_0))
    (set-field! f_platformRecordIdUtil this (PlatformRecordIdUtil.jm_getInstance_0))
    
    (set-field! f_valueList this (BasicArrayListD.jnew_0))
    (set-field! f_idList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_recordId this _recordId))))
(define (BasicPersitance.jnew_1 _recordId)
  (define this (new BasicPersitance% [jclass "BasicPersitance"]))
  (BasicPersitance.jinit_1 this _recordId)
  this)



