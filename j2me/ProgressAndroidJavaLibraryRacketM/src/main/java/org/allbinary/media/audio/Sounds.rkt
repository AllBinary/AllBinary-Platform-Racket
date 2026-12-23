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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["./SoundStrings.rkt" (SoundStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define Sounds%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.Sounds")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_soundStrings JR.null])
    (field [f_soundsFactoryInterface JR.null])
    (define/public (jm_init_0)
    (let ([_commonLabels JR.null][_progressCanvas JR.null][_soundInterfaceArray JR.null][_smallIntegerSingletonFactory JR.null][_indexInteger JR.null][_indexString JR.null][_stringBuffer JR.null][_soundInterfaceCanBeNull JR.null][_i JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (JR.send (JR.get-field f_soundsFactoryInterface this) jm_init_0)
        (set! _soundInterfaceArray (JR.send (JR.get-field f_soundsFactoryInterface this) jm_getSoundInterfaceArray_0))
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _indexInteger JR.null)
        (set! _indexString JR.null)
        (set! _stringBuffer (StringMaker.jnew_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _soundInterfaceArray))
                (let/ec jcontinue
            (set! _soundInterfaceCanBeNull (vector-ref _soundInterfaceArray _i))
            (when (not (JR.null? _soundInterfaceCanBeNull))
                (begin
                (set! _indexInteger (JR.send _smallIntegerSingletonFactory jm_getAt_1 _i))
                (set! _indexString (JR.str _indexInteger))
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_INDEX_LABEL _commonLabels))
                (JR.send _stringBuffer jm_append_1 _indexString)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_SOUND (JR.get-field f_soundStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.javaClass _soundInterfaceCanBeNull))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
                (JR.send _soundInterfaceCanBeNull jm_init_0)
                (JR.send _progressCanvas jm_addNormalPortion_2 100 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_INIT_SOUND (JR.get-field f_soundStrings this))) jm_append_1 _indexString) jm_toString_0)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send (JR.get-field f_soundsFactoryInterface this) jm_setInitialized_1 #t)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this))))))
    (define/public (jm_stopAll_0)
    (let ([_soundInterfaceArray JR.null][_progressCanvas JR.null][_player JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_STOP_ALL (JR.get-field f_soundStrings this)))
        (set! _soundInterfaceArray (JR.send (JR.get-field f_soundsFactoryInterface this) jm_getSoundInterfaceArray_0))
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (set! _player JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _soundInterfaceArray))
                (let/ec jcontinue
            (when (not (JR.null? (vector-ref _soundInterfaceArray _index)))
                (begin
                (set! _player (JR.send (vector-ref _soundInterfaceArray _index) jm_getPlayerP_0))
                (when (not (JR.null? _player))
                    (begin
                    (JR.send _player jm_stop_0)
                    (JR.send _progressCanvas jm_addPortion_3 100 (JR.get-field f_STOPPING_SOUND (JR.get-field f_soundStrings this)) _index))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_closeAll_0)
    (let ([_soundInterfaceArray JR.null][_progressCanvas JR.null][_player JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CLOSE_ALL (JR.get-field f_soundStrings this)))
        (set! _soundInterfaceArray (JR.send (JR.get-field f_soundsFactoryInterface this) jm_getSoundInterfaceArray_0))
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (set! _player JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _soundInterfaceArray))
                (let/ec jcontinue
            (when (not (JR.null? (vector-ref _soundInterfaceArray _index)))
                (begin
                (set! _player (JR.send (vector-ref _soundInterfaceArray _index) jm_getPlayerP_0))
                (when (not (JR.null? _player))
                    (begin
                    (JR.send _player jm_close_0)
                    (JR.send _progressCanvas jm_addPortion_3 100 (JR.get-field f_CLOSING_SOUND (JR.get-field f_soundStrings this)) _index))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (Sounds.jclassValue) Sounds%)
(JR.registerType "Sounds" Sounds%)

(define (Sounds.jinit_1 this _soundsFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_soundStrings this (SoundStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_soundsFactoryInterface this _soundsFactoryInterface))))
(define (Sounds.jnew_1 _soundsFactoryInterface)
  (define this (new Sounds% [jclass "Sounds"]))
  (Sounds.jinit_1 this _soundsFactoryInterface)
  this)



