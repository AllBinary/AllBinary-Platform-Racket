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
;; package org.allbinary.game.configuration

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define GameConfigurationSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.GameConfigurationSingleton")
    (field [f_list JR.null])
    (field [f_hashtable JR.null])
    (define/public (jm_getInstanceByName_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_hashtable this) jm_get_1 _name)))))
    (define/public (jm_getOptionsBasicArrayList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_list this)))))
    (define/public (jm_add_1 _gameConfiguration)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_add_1 _gameConfiguration))))
    (define/public (jm_getHashtable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hashtable this)))))))
(define (GameConfigurationSingleton.jclassValue) GameConfigurationSingleton%)
(JR.registerType "GameConfigurationSingleton" GameConfigurationSingleton%)

(define GameConfigurationSingleton.jcell_SINGLETON 'jnone)
(define (GameConfigurationSingleton.jstatic_SINGLETON)
  (when (eq? GameConfigurationSingleton.jcell_SINGLETON 'jnone) (set! GameConfigurationSingleton.jcell_SINGLETON (GameConfigurationSingleton.jnew_0)))
  GameConfigurationSingleton.jcell_SINGLETON)
(define (GameConfigurationSingleton.jsetstatic_SINGLETON value) (set! GameConfigurationSingleton.jcell_SINGLETON value))

(define (GameConfigurationSingleton.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_list this (BasicArrayListD.jnew_0))
        (JR.set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0)))))
(define (GameConfigurationSingleton.jnew_0)
  (define this (new GameConfigurationSingleton% [jclass "GameConfigurationSingleton"]))
  (GameConfigurationSingleton.jinit_0 this)
  this)

(define (GameConfigurationSingleton.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GameConfigurationSingleton.jstatic_SINGLETON)))))



