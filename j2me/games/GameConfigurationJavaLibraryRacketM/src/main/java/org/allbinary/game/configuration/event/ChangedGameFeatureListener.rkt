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
;; package org.allbinary.game.configuration.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BaseChangedGameFeatureListener.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BaseChangedGameFeatureListener.rkt"))

(define ChangedGameFeatureListener%
  (class BaseChangedGameFeatureListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.event.ChangedGameFeatureListener")
    (define/public (jm_isChangedGameConfiguration_1 _gameConfiguration)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_list this) jm_contains_1 _gameConfiguration)))))))
(define (ChangedGameFeatureListener.jclassValue) ChangedGameFeatureListener%)
(JR.registerType "ChangedGameFeatureListener" ChangedGameFeatureListener%)

(JR.registerClass! ChangedGameFeatureListener% BaseChangedGameFeatureListener% #f)

(define ChangedGameFeatureListener.jcell_gameFeatureListener 'jnone)
(define (ChangedGameFeatureListener.jstatic_gameFeatureListener)
  (JR.clinitChain BaseChangedGameFeatureListener%)
  (when (eq? ChangedGameFeatureListener.jcell_gameFeatureListener 'jnone) (set! ChangedGameFeatureListener.jcell_gameFeatureListener (ChangedGameFeatureListener.jnew_0)))
  ChangedGameFeatureListener.jcell_gameFeatureListener)
(define (ChangedGameFeatureListener.jsetstatic_gameFeatureListener value)
  (JR.clinitChain BaseChangedGameFeatureListener%) (set! ChangedGameFeatureListener.jcell_gameFeatureListener value))

(define (ChangedGameFeatureListener.jinit_0 this)
  (BaseChangedGameFeatureListener.jinit_0 this)
  (void))
(define (ChangedGameFeatureListener.jnew_0)
  (JR.clinitChain BaseChangedGameFeatureListener%)
  (define this (new ChangedGameFeatureListener% [jclass "ChangedGameFeatureListener"]))
  (ChangedGameFeatureListener.jinit_0 this)
  this)

(define (ChangedGameFeatureListener.jm_getInstance_0)
  (JR.clinitChain BaseChangedGameFeatureListener%)
    (let ()
      (let/ec jreturn
        (jreturn (ChangedGameFeatureListener.jstatic_gameFeatureListener)))))



