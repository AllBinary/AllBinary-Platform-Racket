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
;; package org.allbinary.game.input.mapping

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./InputMapping.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./InputMapping.rkt"))

(define InputToGameKeyMapping%
  (class InputMapping%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.mapping.InputToGameKeyMapping")
    (field [f_gameKeyFactory JR.null])
    (field [f_mappedGameKeys JR.null])
    (field [f_platformToGameKeyMapping JR.null])
    (field [f_negativePlatformToGameKeyMapping JR.null])
    (define/public (jm_clear_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.length (JR.get-field f_platformToGameKeyMapping this)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_platformToGameKeyMapping this) _index (JR.get-field f_NONE (JR.get-field f_gameKeyFactory this))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_removeAll_0)
    (let ()
      (let/ec jreturn
        (super jm_removeAll_0)
        (JR.send this jm_clear_0))))
    (define/override (jm_addMapping_1 _inputToGameKeyMapping)
    (let ([_input JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _inputToGameKeyMapping jm_getMaxMappable_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _input (JR.send _inputToGameKeyMapping jm_getInstance_1 _index))
            (when (not (eq? _input (JR.get-field f_NONE (JR.get-field f_gameKeyFactory this))))
                (begin
                (JR.send this jm_addAll_2 _input (JR.send _inputToGameKeyMapping jm_getMappedInput_1 _input)))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_addAll_2 _input _list)
    (let ([_mappedToInput JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _mappedToInput (vector-ref (JR.get-field f_objectArray _list) _index))
            (JR.send this jm_add_2 _input _mappedToInput))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_add_2 _input _mappedToInput)
    (let ()
      (let/ec jreturn
        (super jm_add_2 _input _mappedToInput)
        (JR.send this jm_set_2 _input _mappedToInput))))
    (define/override (jm_remove_2 _input _mappedToInput)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START_LABEL (CommonLabels.jm_getInstance_0))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _input)) jm_append_1 " == ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _mappedToInput)) jm_toString_0) this "InputToGameKeyMapping::remove")
        (super jm_remove_2 _input _mappedToInput)
        (JR.send this jm_set_2 _input (JR.get-field f_NONE (JR.get-field f_gameKeyFactory this))))))
    (define/public (jm_set_2 _input _mappedToInput)
    (let ([_id JR.null])
      (let/ec jreturn
        (set! _id (JR.send _mappedToInput jm_getId_0))
        (when (and (>= _id 0) (< _id (JR.length (JR.get-field f_platformToGameKeyMapping this))))
            (begin
            (vector-set! (JR.get-field f_platformToGameKeyMapping this) _id _input))))))
    (define/public (jm_getMaxMappable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length (JR.get-field f_platformToGameKeyMapping this))))))
    (define/public (jm_getReverseInstance_1 _id)
    (let ([_list JR.null][_inputFactory JR.null][_input JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (BasicArrayListD.jnew_0))
        (set! _inputFactory (InputFactory.jm_getInstance_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_platformToGameKeyMapping this)))
                (let/ec jcontinue
            (when (= (JR.send (vector-ref (JR.get-field f_platformToGameKeyMapping this) _index) jm_getId_0) _id)
                (begin
                (set! _input (JR.send _inputFactory jm_getInstanceById_1 _index))
                (when (not (JR.null? _input))
                    (begin
                    (JR.send _list jm_add_1 _input))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _list))))
    (define/public (jm_initGameKey_2 _canvas _gameKey)
    (let ([_key JR.null])
      (let/ec jreturn
        (set! _key (JR.send _canvas jm_getKeyCode_1 (JR.send _gameKey jm_getId_0)))
        (if (and (< _key 0) (< (JR.i32 (- _key)) (JR.length (JR.get-field f_negativePlatformToGameKeyMapping this))))
            (begin
            (vector-set! (JR.get-field f_negativePlatformToGameKeyMapping this) (JR.i32 (- _key)) _gameKey))
            (if (> _key 0)
            (begin
            (when (eq? (vector-ref (JR.get-field f_platformToGameKeyMapping this) _key) (JR.get-field f_NONE (JR.get-field f_gameKeyFactory this)))
                (begin
                (vector-set! (JR.get-field f_platformToGameKeyMapping this) _key _gameKey))))
            (begin
            (PreLogUtil.jm_putOE_4 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _gameKey jm_toString_0)) jm_append_1 (JR.get-field f_COLON_SEP (CommonSeps.jm_getInstance_0))) jm_appendint_1 _key) jm_toString_0) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) (JR.newException "Exception"))))))))
    (define/public (jm_getSmallestCanvasGameKeyCode_1 _canvas)
    (let ([_nextKey JR.null][_smallestKey JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nextKey 0)
        (set! _smallestKey 0)
        (begin
            (set! _index (JR.length (JR.get-field f_mappedGameKeys this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _nextKey (JR.send _canvas jm_getKeyCode_1 (JR.send (vector-ref (JR.get-field f_mappedGameKeys this) _index) jm_getId_0)))
            (when (< _nextKey _smallestKey)
                (begin
                (set! _smallestKey _nextKey)))) (jloop)))))
        (jreturn _smallestKey))))
    (define/public (jm_init_1 _canvas)
    (let ([_negativePlatformToGameKeyMapping JR.null][_smallestKey JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Throwable")) (lambda (jerror) (let ([_t (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _t)))])
            (set! _negativePlatformToGameKeyMapping (JR.newArray JR.null 0))
            (set! _smallestKey (JR.send this jm_getSmallestCanvasGameKeyCode_1 _canvas))
            (when (< _smallestKey 0)
                (begin
                (set! _smallestKey (JR.i32 (- _smallestKey 1)))
                (when (< _smallestKey (JR.i32 (- 256)))
                    (begin
                    (set! _smallestKey (JR.i32 (- 256)))))
                (set! _negativePlatformToGameKeyMapping (JR.newArray JR.null (JR.i32 (- _smallestKey))))
                (begin
                    (set! _index (JR.length _negativePlatformToGameKeyMapping))
                    (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                        (let/ec jcontinue
                    (vector-set! _negativePlatformToGameKeyMapping _index (JR.get-field f_NONE (JR.get-field f_gameKeyFactory this)))) (jloop)))))
                (JR.set-field! f_negativePlatformToGameKeyMapping this _negativePlatformToGameKeyMapping)))
            (begin
                (set! _index (JR.length (JR.get-field f_mappedGameKeys this)))
                (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                    (let/ec jcontinue
                (JR.send this jm_initGameKey_2 _canvas (vector-ref (JR.get-field f_mappedGameKeys this) _index))) (jloop)))))))))
    (define/public (jm_getInstanceForCanvas_2 _canvas _id)
    (let ()
      (let/ec jreturn
        (if (and (>= _id 0) (< _id (JR.length (JR.get-field f_platformToGameKeyMapping this))))
            (begin
            (jreturn (vector-ref (JR.get-field f_platformToGameKeyMapping this) _id)))
            (if (and (< _id 0) (< (JR.i32 (- _id)) (JR.length (JR.get-field f_negativePlatformToGameKeyMapping this))))
            (begin
            (jreturn (vector-ref (JR.get-field f_negativePlatformToGameKeyMapping this) (JR.i32 (- _id)))))
            (begin
            (jreturn (JR.get-field f_NONE (JR.get-field f_gameKeyFactory this)))))))))
    (define/public (jm_getInstance_1 _id)
    (let ()
      (let/ec jreturn
        (if (and (>= _id 0) (< _id (JR.length (JR.get-field f_platformToGameKeyMapping this))))
            (begin
            (jreturn (vector-ref (JR.get-field f_platformToGameKeyMapping this) _id)))
            (if (and (< _id 0) (< (JR.i32 (- _id)) (JR.length (JR.get-field f_negativePlatformToGameKeyMapping this))))
            (begin
            (jreturn (vector-ref (JR.get-field f_negativePlatformToGameKeyMapping this) (JR.i32 (- _id)))))
            (begin
            (jreturn (JR.get-field f_NONE (JR.get-field f_gameKeyFactory this)))))))))))
(define (InputToGameKeyMapping.jclassValue) InputToGameKeyMapping%)
(JR.registerType "InputToGameKeyMapping" InputToGameKeyMapping%)

(JR.registerClass! InputToGameKeyMapping% InputMapping% #f)

(define InputToGameKeyMapping.jcell_instance 'jnone)
(define (InputToGameKeyMapping.jstatic_instance)
  (JR.clinitChain InputMapping%)
  (when (eq? InputToGameKeyMapping.jcell_instance 'jnone) (set! InputToGameKeyMapping.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  InputToGameKeyMapping.jcell_instance)
(define (InputToGameKeyMapping.jsetstatic_instance value)
  (JR.clinitChain InputMapping%) (set! InputToGameKeyMapping.jcell_instance value))

(define (InputToGameKeyMapping.jinit_0 this)
  (InputMapping.jinit_0 this)
    (set-field! f_gameKeyFactory this (GameKeyFactory.jm_getInstance_0))
    (set-field! f_mappedGameKeys this (vector (JR.get-field f_UP (JR.get-field f_gameKeyFactory this)) (JR.get-field f_DOWN (JR.get-field f_gameKeyFactory this)) (JR.get-field f_LEFT (JR.get-field f_gameKeyFactory this)) (JR.get-field f_RIGHT (JR.get-field f_gameKeyFactory this))))
    (set-field! f_platformToGameKeyMapping this (JR.newArray JR.null (JR.get-field f_MAX (InputFactory.jm_getInstance_0))))
    (set-field! f_negativePlatformToGameKeyMapping this (JR.newArray JR.null 0))
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_clear_0))))
(define (InputToGameKeyMapping.jnew_0)
  (JR.clinitChain InputMapping%)
  (define this (new InputToGameKeyMapping% [jclass "InputToGameKeyMapping"]))
  (InputToGameKeyMapping.jinit_0 this)
  this)

(define (InputToGameKeyMapping.jm_getNullInstance_0)
  (JR.clinitChain InputMapping%)
    (let ()
      (let/ec jreturn
        (when (eq? (InputToGameKeyMapping.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! InputToGameKeyMapping.jcell_instance (InputToGameKeyMapping.jnew_0))))
        (jreturn (InputToGameKeyMapping.jstatic_instance)))))



