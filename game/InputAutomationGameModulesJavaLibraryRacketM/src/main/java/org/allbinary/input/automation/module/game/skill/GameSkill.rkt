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
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define GameSkill%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.skill.GameSkill")
    (field [f_gameSkillType JR.null])
    (field [f_extra JR.null])
    (field [f_time 0])
    (field [f_vector JR.null])
    (field [f_GAME_SKILL_LABEL JR.null])
    (field [f_EXTRA_LABEL JR.null])
    (field [f_TIME_LABEL JR.null])
    (define/public (jm_getGameSkillType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gameSkillType this)))))
    (define/public (jm_setGameSkillType_1 _gameSkillType)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameSkillType this _gameSkillType))))
    (define/public (jm_getExtra_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_extra this)))))
    (define/public (jm_setExtra_1 _extra)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_extra this _extra))))
    (define/public (jm_getTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_time this)))))
    (define/public (jm_setTime_1 _time)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_time this _time))))
    (define/public (jm_addProperty_1 _gameSkillPropertyInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_vector this) jm_add_1 _gameSkillPropertyInterface))))
    (define/public (jm_getProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_vector this)))))
    (define/override (jm_toString_0)
    (let ([_commonSeps JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_GAME_SKILL_LABEL this))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getGameSkillType_0) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTRA_LABEL this))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getExtra_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TIME_LABEL this))
        (JR.send _stringBuffer jm_appendlong_1 (JR.send this jm_getTime_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (GameSkill.jclassValue) GameSkill%)
(JR.registerType "GameSkill" GameSkill%)

(define GameSkill.jcell_hashMap 'jnone)
(define (GameSkill.jstatic_hashMap)
  (when (eq? GameSkill.jcell_hashMap 'jnone) (set! GameSkill.jcell_hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))
  GameSkill.jcell_hashMap)
(define (GameSkill.jsetstatic_hashMap value) (set! GameSkill.jcell_hashMap value))

(define (GameSkill.jinit_3 this _gameSkillType _extra _time)
    
    
    
    
    (set-field! f_GAME_SKILL_LABEL this "GameSkill: ")
    (set-field! f_EXTRA_LABEL this "Extra: ")
    (set-field! f_TIME_LABEL this "Time: ")
    (let ()
      (let/ec jreturn
        (JR.send this jm_setGameSkillType_1 _gameSkillType)
        (JR.send this jm_setExtra_1 _extra)
        (JR.send this jm_setTime_1 _time)
        (JR.set-field! f_vector this (BasicArrayListD.jnew_0))
        (JR.send (GameSkill.jstatic_hashMap) jm_put_2 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send (JR.send this jm_getGameSkillType_0) jm_getName_0)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 _extra) jm_toString_0) this))))
(define (GameSkill.jnew_3 _gameSkillType _extra _time)
  (define this (new GameSkill% [jclass "GameSkill"]))
  (GameSkill.jinit_3 this _gameSkillType _extra _time)
  this)

(define (GameSkill.jm_getInstance_2 _gameSkillType _extra)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GameSkill.jstatic_hashMap) jm_get_1 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _gameSkillType jm_getName_0)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 _extra) jm_toString_0))))))



