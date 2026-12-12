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
;; package org.allbinary.game.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["./ResourceLoadingLevel.rkt" (ResourceLoadingLevel.jnew_2)])
(provide (all-defined-out))

(define ResourceLoadingLevelFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.resource.ResourceLoadingLevelFactory")
    (field [f_LOAD_EARLY JR.null])
    (field [f_LOAD_TOUCH JR.null])
    (field [f_LOAD_GAME JR.null])
    (field [f_LEVEL JR.null])
    (field [f_MAX_LEVEL JR.null])
    (field [f_LOAD_ALL JR.null])
    (field [f_RESOURCE_LOADING_LEVEL_ARRAY JR.null])
    (define/public (jm_getLevelString_1 _level)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_RESOURCE_LOADING_LEVEL_ARRAY this)))
                (let/ec jcontinue
            (when (= _level (JR.send (vector-ref (JR.get-field f_RESOURCE_LOADING_LEVEL_ARRAY this) _index) jm_getLevel_0))
                (begin
                (jreturn (JR.send (vector-ref (JR.get-field f_RESOURCE_LOADING_LEVEL_ARRAY this) _index) jm_getName_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.str _level)))))))
(define (ResourceLoadingLevelFactory.jclassValue) ResourceLoadingLevelFactory%)
(JR.registerType "ResourceLoadingLevelFactory" ResourceLoadingLevelFactory%)

(define ResourceLoadingLevelFactory.jcell_instance 'jnone)
(define (ResourceLoadingLevelFactory.jstatic_instance)
  (when (eq? ResourceLoadingLevelFactory.jcell_instance 'jnone) (set! ResourceLoadingLevelFactory.jcell_instance (ResourceLoadingLevelFactory.jnew_0)))
  ResourceLoadingLevelFactory.jcell_instance)
(define (ResourceLoadingLevelFactory.jsetstatic_instance value) (set! ResourceLoadingLevelFactory.jcell_instance value))

(define (ResourceLoadingLevelFactory.jinit_0 this)
    (JR.set-field! f_LOAD_EARLY this (ResourceLoadingLevel.jnew_2 "Load Early" (Integer.jstatic_MAX_VALUE)))
    (JR.set-field! f_LOAD_TOUCH this (ResourceLoadingLevel.jnew_2 "Load Touch" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 1))))
    (JR.set-field! f_LOAD_GAME this (ResourceLoadingLevel.jnew_2 "Load Game" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 2))))
    (JR.set-field! f_LEVEL this (ResourceLoadingLevel.jnew_2 "Level" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 99))))
    (JR.set-field! f_MAX_LEVEL this (ResourceLoadingLevel.jnew_2 "Max Level" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 100))))
    (JR.set-field! f_LOAD_ALL this (ResourceLoadingLevel.jnew_2 "Load All" (JR.i32 (- 1))))
    (JR.set-field! f_RESOURCE_LOADING_LEVEL_ARRAY this (vector (JR.get-field f_LOAD_ALL this) (JR.get-field f_MAX_LEVEL this) (JR.get-field f_LEVEL this) (JR.get-field f_LOAD_GAME this) (JR.get-field f_LOAD_TOUCH this) (JR.get-field f_LOAD_EARLY this)))
  (void))
(define (ResourceLoadingLevelFactory.jnew_0)
  (define this (new ResourceLoadingLevelFactory% [jclass "ResourceLoadingLevelFactory"]))
  (ResourceLoadingLevelFactory.jinit_0 this)
  this)

(define (ResourceLoadingLevelFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ResourceLoadingLevelFactory.jstatic_instance)))))



