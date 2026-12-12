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
;; package org.allbinary.game.paint.help

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./HelpPaintable.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/PlatformInputMappingFactory.rkt" (PlatformInputMappingFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./HelpPaintable.rkt"))

(define BasicInputMappingHelpPaintable%
  (class HelpPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.paint.help.BasicInputMappingHelpPaintable")
    (inherit/super jm_setInputInfoP_1)
    (field [f_gameInputMappingArray JR.null])
    (field [f_NONE JR.null])
    (define/public (jm_update_2 _selectedGameKey _selectedInput)
    (let ([_gameKeyMapping JR.null][_EQUAL JR.null][_stringMaker JR.null][_size JR.null][_keyInfo JR.null][_gameInputMapping JR.null][_gameKey JR.null][_list JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gameKeyMapping (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0))
        (set! _EQUAL " = ")
        (set! _stringMaker (StringMaker.jnew_0))
        (set! _size (JR.length (JR.get-field f_gameInputMappingArray this)))
        (set! _keyInfo (JR.newArray JR.null _size))
        (set! _gameInputMapping JR.null)
        (set! _gameKey JR.null)
        (set! _list JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _gameInputMapping (vector-ref (JR.get-field f_gameInputMappingArray this) _index))
            (set! _gameKey (JR.send _gameInputMapping jm_getGameKey_0))
            (set! _list (JR.send (JR.send _gameKeyMapping jm_getInputMapping_0) jm_getMappedInput_1 _gameKey))
            (JR.send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
            (vector-set! _keyInfo _index (JR.send (JR.send (JR.send (JR.send _stringMaker jm_append_1 (JR.send _gameInputMapping jm_getName_0)) jm_append_1 _EQUAL) jm_append_1 (JR.send this jm_get_1 _list)) jm_toString_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (super jm_setInputInfoP_1 _keyInfo))))
    (define/public (jm_get_1 _keyList)
    (let ([_commonSeps JR.null][_stringBuffer JR.null][_AND JR.null][_key JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _AND "and ")
        (set! _key JR.null)
        (set! _size (JR.send _keyList jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _key (vector-ref (JR.get-field f_objectArray _keyList) _index))
            (JR.send _stringBuffer jm_append_1 (JR.send _key jm_getName_0))
            (when (< (JR.i32 (+ _index 1)) (JR.send _keyList jm_size_0))
                (begin
                (if (= (JR.send _keyList jm_size_0) 2)
                    (begin
                    (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 _AND))
                    (begin
                    (if (= (JR.i32 (+ _index 2)) (JR.send _keyList jm_size_0))
                        (begin
                        (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMA_SEP _commonSeps))
                        (JR.send _stringBuffer jm_append_1 _AND))
                        (begin
                        (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMA_SEP _commonSeps)))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BasicInputMappingHelpPaintable.jclassValue) BasicInputMappingHelpPaintable%)
(JR.registerType "BasicInputMappingHelpPaintable" BasicInputMappingHelpPaintable%)

(JR.registerClass! BasicInputMappingHelpPaintable% HelpPaintable% #f)

(define (BasicInputMappingHelpPaintable.jinit_2 this _gameInputMappingArray _basicColor)
  (HelpPaintable.jinit_3 this "Help Screen" (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)) _basicColor)
    
    (set-field! f_NONE this (JR.get-field f_NONE (GameKeyFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_gameInputMappingArray this _gameInputMappingArray)
        (JR.send this jm_update_2 (JR.get-field f_NONE this) (JR.get-field f_NONE this)))))
(define (BasicInputMappingHelpPaintable.jnew_2 _gameInputMappingArray _basicColor)
  (JR.clinitChain HelpPaintable%)
  (define this (new BasicInputMappingHelpPaintable% [jclass "BasicInputMappingHelpPaintable"]))
  (BasicInputMappingHelpPaintable.jinit_2 this _gameInputMappingArray _basicColor)
  this)



