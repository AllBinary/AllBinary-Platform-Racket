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
;; package org.allbinary.input.automation.module.game

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "./MeteredGameObject.rkt"
  "./MagicGameObjectInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./MeteredGameObject.rkt"))
(provide (all-from-out "./MagicGameObjectInterface.rkt"))

(define MagicGameObject%
  (class MeteredGameObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.MagicGameObject")
    (field [f_MP_LABEL JR.null])
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MP_LABEL this))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (MagicGameObject.jclassValue) MagicGameObject%)
(JR.registerType "MagicGameObject" MagicGameObject%)

(JR.registerClass! MagicGameObject% MeteredGameObject% #f)

(define (MagicGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
  (MeteredGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
    (set-field! f_MP_LABEL this "MP:")
    (let ()
      (let/ec jreturn
        (void))))
(define (MagicGameObject.jnew_4 _bufferedImage _minX _maxX _y)
  (JR.clinitChain MeteredGameObject%)
  (define this (new MagicGameObject% [jclass "MagicGameObject"]))
  (MagicGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
  this)



