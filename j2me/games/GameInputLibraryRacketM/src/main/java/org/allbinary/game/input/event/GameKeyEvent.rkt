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
;; package org.allbinary.game.input.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define GameKeyEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.event.GameKeyEvent")
    (field [f_sourceId 0])
    (field [f_repeated #f])
    (field [f_key 0])
    (field [f_gameActionKey 0])
    (field [f_originalKey 0])
    (define/public (jm_init_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setSource_1 _anyType))))
    (define/public (jm_setRepeatEvents_1 _repeated)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_repeated this _repeated))))
    (define/public (jm_hasRepeatEvents_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_repeated this)))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "\nKey: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getKey_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getOriginalKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_originalKey this)))))
    (define/public (jm_setOriginalKey_1 _originalKey)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_originalKey this _originalKey))))
    (define/public (jm_getGameActionKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gameActionKey this)))))
    (define/public (jm_setGameActionKey_1 _gameActionKey)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameActionKey this _gameActionKey))))
    (define/public (jm_getSourceId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sourceId this)))))))
(define (GameKeyEvent.jclassValue) GameKeyEvent%)
(JR.registerType "GameKeyEvent" GameKeyEvent%)

(JR.registerClass! GameKeyEvent% AllBinaryEventObject% #f)

(define GameKeyEvent.jcell_NONE 'jnone)
(define (GameKeyEvent.jstatic_NONE)
  (JR.clinitChain AllBinaryEventObject%)
  (when (eq? GameKeyEvent.jcell_NONE 'jnone) (set! GameKeyEvent.jcell_NONE (GameKeyEvent.jnew_6 (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) #f)))
  GameKeyEvent.jcell_NONE)
(define (GameKeyEvent.jsetstatic_NONE value)
  (JR.clinitChain AllBinaryEventObject%) (set! GameKeyEvent.jcell_NONE value))

(define (GameKeyEvent.jinit_6 this _anyType _sourceId _originalKey _gameActionKey _key _repeated)
  (AllBinaryEventObject.jinit_1 this _anyType)
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_sourceId this _sourceId)
        (JR.send this jm_setOriginalKey_1 _originalKey)
        (JR.set-field! f_key this _key)
        (JR.send this jm_setGameActionKey_1 _gameActionKey)
        (JR.send this jm_setRepeatEvents_1 _repeated))))
(define (GameKeyEvent.jnew_6 _anyType _sourceId _originalKey _gameActionKey _key _repeated)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new GameKeyEvent% [jclass "GameKeyEvent"]))
  (GameKeyEvent.jinit_6 this _anyType _sourceId _originalKey _gameActionKey _key _repeated)
  this)

(define (GameKeyEvent.jm_createEvent_3 _anyType _sourceId _key)
  (JR.clinitChain AllBinaryEventObject%)
    (let ()
      (let/ec jreturn
        (jreturn (GameKeyEvent.jnew_6 _anyType _sourceId 0 0 _key #f)))))



