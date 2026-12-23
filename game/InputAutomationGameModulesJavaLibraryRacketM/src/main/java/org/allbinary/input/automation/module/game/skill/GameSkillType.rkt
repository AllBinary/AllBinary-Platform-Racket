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
;; package org.allbinary.input.automation.module.game.skill

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameSkillType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.skill.GameSkillType")
    (field [f_SPELL_GAME_SKILL_TYPE JR.null])
    (field [f_name JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat (JR.get-field f_SPELL_GAME_SKILL_TYPE this) (JR.send this jm_getName_0))))))))
(define (GameSkillType.jclassValue) GameSkillType%)
(JR.registerType "GameSkillType" GameSkillType%)

(define GameSkillType.jcell_MANA 'jnone)
(define (GameSkillType.jstatic_MANA)
  (when (eq? GameSkillType.jcell_MANA 'jnone) (set! GameSkillType.jcell_MANA (GameSkillType.jnew_1 "Mana")))
  GameSkillType.jcell_MANA)
(define (GameSkillType.jsetstatic_MANA value) (set! GameSkillType.jcell_MANA value))

(define GameSkillType.jcell_REPLENISH 'jnone)
(define (GameSkillType.jstatic_REPLENISH)
  (when (eq? GameSkillType.jcell_REPLENISH 'jnone) (set! GameSkillType.jcell_REPLENISH (GameSkillType.jnew_1 "Replenish")))
  GameSkillType.jcell_REPLENISH)
(define (GameSkillType.jsetstatic_REPLENISH value) (set! GameSkillType.jcell_REPLENISH value))

(define GameSkillType.jcell_TIMED 'jnone)
(define (GameSkillType.jstatic_TIMED)
  (when (eq? GameSkillType.jcell_TIMED 'jnone) (set! GameSkillType.jcell_TIMED (GameSkillType.jnew_1 "Timed")))
  GameSkillType.jcell_TIMED)
(define (GameSkillType.jsetstatic_TIMED value) (set! GameSkillType.jcell_TIMED value))

(define GameSkillType.jcell_ATTACK 'jnone)
(define (GameSkillType.jstatic_ATTACK)
  (when (eq? GameSkillType.jcell_ATTACK 'jnone) (set! GameSkillType.jcell_ATTACK (GameSkillType.jnew_1 "Attack")))
  GameSkillType.jcell_ATTACK)
(define (GameSkillType.jsetstatic_ATTACK value) (set! GameSkillType.jcell_ATTACK value))

(define GameSkillType.jcell_TRANSPORT 'jnone)
(define (GameSkillType.jstatic_TRANSPORT)
  (when (eq? GameSkillType.jcell_TRANSPORT 'jnone) (set! GameSkillType.jcell_TRANSPORT (GameSkillType.jnew_1 "Transport")))
  GameSkillType.jcell_TRANSPORT)
(define (GameSkillType.jsetstatic_TRANSPORT value) (set! GameSkillType.jcell_TRANSPORT value))

(define (GameSkillType.jinit_1 this _name)
    (set-field! f_SPELL_GAME_SKILL_TYPE this "SpellGameSkillType: ")
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name))))
(define (GameSkillType.jnew_1 _name)
  (define this (new GameSkillType% [jclass "GameSkillType"]))
  (GameSkillType.jinit_1 this _name)
  this)



