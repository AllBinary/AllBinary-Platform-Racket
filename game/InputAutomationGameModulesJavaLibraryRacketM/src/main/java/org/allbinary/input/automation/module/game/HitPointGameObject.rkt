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
  "./HitPointGameObjectInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./MeteredGameObject.rkt"))
(provide (all-from-out "./HitPointGameObjectInterface.rkt"))

(define HitPointGameObject%
  (class MeteredGameObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.HitPointGameObject")
    (field [f_damaged #f])
    (field [f_closeDeath #f])
    (field [f_HP_LABEL JR.null])
    (field [f_IS_DAMAGED_LABEL JR.null])
    (field [f_IS_CLOSE_DEATH_LABEL JR.null])
    (define/public (jm_isMoreThan_1 _aFloat)
    (let ()
      (let/ec jreturn
        (if (> (JR.valueCall (vector-ref (JR.send this jm_getRatios_0) (JR.i32 (- (JR.length (JR.send this jm_getRatios_0)) 1))) 'jm_doubleValue_0) _aFloat)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isCloseDeath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_closeDeath this)))))
    (define/public (jm_setCloseDeath_1 _closeDeath)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_closeDeath this _closeDeath))))
    (define/public (jm_isDamaged_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_damaged this)))))
    (define/public (jm_setDamaged_1 _damaged)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_damaged this _damaged))))
    (define/override (jm_toString_0)
    (let ([_commonSeps JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_HP_LABEL this))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_IS_DAMAGED_LABEL this))
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isDamaged_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_IS_CLOSE_DEATH_LABEL this))
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isCloseDeath_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (HitPointGameObject.jclassValue) HitPointGameObject%)
(JR.registerType "HitPointGameObject" HitPointGameObject%)

(JR.registerClass! HitPointGameObject% MeteredGameObject% #f)

(define (HitPointGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
  (MeteredGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
    (set-field! f_damaged this #f)
    (set-field! f_closeDeath this #f)
    (set-field! f_HP_LABEL this "HP: ")
    (set-field! f_IS_DAMAGED_LABEL this "isDamaged: ")
    (set-field! f_IS_CLOSE_DEATH_LABEL this "isCloseDeath: ")
    (let ()
      (let/ec jreturn
        (void)
        (if (< (JR.valueCall (vector-ref (JR.send this jm_getRatios_0) (JR.i32 (- (JR.length _bufferedImage) 1))) 'jm_doubleValue_0) (JR.f32 1.0))
            (begin
            (JR.send this jm_setDamaged_1 #t))
            (begin
            (JR.send this jm_setDamaged_1 #f)))
        (if (> (JR.valueCall (vector-ref (JR.send this jm_getRatios_0) (JR.i32 (- (JR.length _bufferedImage) 1))) 'jm_doubleValue_0) (JR.f32 0.25))
            (begin
            (JR.set-field! f_closeDeath this #f))
            (begin
            (JR.set-field! f_closeDeath this #t))))))
(define (HitPointGameObject.jnew_4 _bufferedImage _minX _maxX _y)
  (JR.clinitChain MeteredGameObject%)
  (define this (new HitPointGameObject% [jclass "HitPointGameObject"]))
  (HitPointGameObject.jinit_4 this _bufferedImage _minX _maxX _y)
  this)



