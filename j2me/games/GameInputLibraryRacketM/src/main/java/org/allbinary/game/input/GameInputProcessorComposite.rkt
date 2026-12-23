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
  "./PlayerGameInput.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./PlayerGameInput.rkt"))

(define GameInputProcessorComposite%
  (class PlayerGameInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.GameInputProcessorComposite")
    (field [f_name JR.null])
    (field [f_gameInputProcessorInterface JR.null])
    (field [f_NAME_LABEL JR.null])
    (define/override (jm_update_0)
    (let ([_list JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)) _e)))])
            (set! _list (JR.send this jm_getGameKeyEventList_0))
            (JR.send (JR.get-field f_gameInputProcessorInterface this) jm_onInput_1 _list)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (super jm_toString_0)) jm_append_1 (JR.get-field f_NAME_LABEL this)) jm_append_1 (JR.get-field f_name this)) jm_toString_0)))))))
(define (GameInputProcessorComposite.jclassValue) GameInputProcessorComposite%)
(JR.registerType "GameInputProcessorComposite" GameInputProcessorComposite%)

(JR.registerClass! GameInputProcessorComposite% PlayerGameInput% #f)

(define (GameInputProcessorComposite.jinit_2 this _name _gameInputProcessorInterface)
  (PlayerGameInput.jinit_3 this (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (JR.i32 (- 1)))
    
    
    (set-field! f_NAME_LABEL this " GameInputProcessorInterface: ")
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_gameInputProcessorInterface this _gameInputProcessorInterface))))
(define (GameInputProcessorComposite.jnew_2 _name _gameInputProcessorInterface)
  (JR.clinitChain PlayerGameInput%)
  (define this (new GameInputProcessorComposite% [jclass "GameInputProcessorComposite"]))
  (GameInputProcessorComposite.jinit_2 this _name _gameInputProcessorInterface)
  this)



