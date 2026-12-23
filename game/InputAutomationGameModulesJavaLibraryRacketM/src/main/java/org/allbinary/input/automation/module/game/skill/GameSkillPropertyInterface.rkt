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

(define GameSkillPropertyInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.skill.GameSkillPropertyInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getValue_0)
      (raise (JR.newException "AbstractMethodError" "getValue")))))
(define (GameSkillPropertyInterface.jclassValue) GameSkillPropertyInterface%)
(JR.registerType "GameSkillPropertyInterface" GameSkillPropertyInterface%)

(define (GameSkillPropertyInterface.jinit_0 this)
  (void))
(define (GameSkillPropertyInterface.jnew_0)
  (define this (new GameSkillPropertyInterface% [jclass "GameSkillPropertyInterface"]))
  (GameSkillPropertyInterface.jinit_0 this)
  this)



