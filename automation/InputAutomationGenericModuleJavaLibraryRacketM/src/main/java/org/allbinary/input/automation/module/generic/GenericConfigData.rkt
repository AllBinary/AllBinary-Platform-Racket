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
;; package org.allbinary.input.automation.module.generic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GenericConfigData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.GenericConfigData")))
(define (GenericConfigData.jclassValue) GenericConfigData%)
(JR.registerType "GenericConfigData" GenericConfigData%)

(define GenericConfigData.jcell_RELATIVE_PATH 'jnone)
(define (GenericConfigData.jstatic_RELATIVE_PATH)
  (when (eq? GenericConfigData.jcell_RELATIVE_PATH 'jnone) (set! GenericConfigData.jcell_RELATIVE_PATH "./"))
  GenericConfigData.jcell_RELATIVE_PATH)
(define (GenericConfigData.jsetstatic_RELATIVE_PATH value) (set! GenericConfigData.jcell_RELATIVE_PATH value))

(define GenericConfigData.jcell_CONFIG_PATH 'jnone)
(define (GenericConfigData.jstatic_CONFIG_PATH)
  (when (eq? GenericConfigData.jcell_CONFIG_PATH 'jnone) (set! GenericConfigData.jcell_CONFIG_PATH "modules/configs/"))
  GenericConfigData.jcell_CONFIG_PATH)
(define (GenericConfigData.jsetstatic_CONFIG_PATH value) (set! GenericConfigData.jcell_CONFIG_PATH value))

(define GenericConfigData.jcell_MODULE_RELATIVE_PATH 'jnone)
(define (GenericConfigData.jstatic_MODULE_RELATIVE_PATH)
  (when (eq? GenericConfigData.jcell_MODULE_RELATIVE_PATH 'jnone) (set! GenericConfigData.jcell_MODULE_RELATIVE_PATH (JR.concat (JR.concat (GenericConfigData.jstatic_RELATIVE_PATH) (GenericConfigData.jstatic_CONFIG_PATH)) "allbinary/input/automation/module/")))
  GenericConfigData.jcell_MODULE_RELATIVE_PATH)
(define (GenericConfigData.jsetstatic_MODULE_RELATIVE_PATH value) (set! GenericConfigData.jcell_MODULE_RELATIVE_PATH value))

(define GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH 'jnone)
(define (GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH)
  (when (eq? GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH 'jnone) (set! GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH (JR.concat (GenericConfigData.jstatic_MODULE_RELATIVE_PATH) "game/")))
  GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH)
(define (GenericConfigData.jsetstatic_GAME_MODULE_RELATIVE_PATH value) (set! GenericConfigData.jcell_GAME_MODULE_RELATIVE_PATH value))

(define GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH 'jnone)
(define (GenericConfigData.jstatic_MMO_GAME_MODULE_RELATIVE_PATH)
  (when (eq? GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH 'jnone) (set! GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH (JR.concat (GenericConfigData.jstatic_GAME_MODULE_RELATIVE_PATH) "mmog/")))
  GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH)
(define (GenericConfigData.jsetstatic_MMO_GAME_MODULE_RELATIVE_PATH value) (set! GenericConfigData.jcell_MMO_GAME_MODULE_RELATIVE_PATH value))

(define GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH 'jnone)
(define (GenericConfigData.jstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH)
  (when (eq? GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH 'jnone) (set! GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH "free/"))
  GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH)
(define (GenericConfigData.jsetstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH value) (set! GenericConfigData.jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH value))

(define (GenericConfigData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericConfigData.jnew_0)
  (define this (new GenericConfigData% [jclass "GenericConfigData"]))
  (GenericConfigData.jinit_0 this)
  this)



