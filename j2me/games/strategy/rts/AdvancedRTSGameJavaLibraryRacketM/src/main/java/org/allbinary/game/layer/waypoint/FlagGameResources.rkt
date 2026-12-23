#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/resources/BasicGameResources.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/resources/GameGraphicsResourceUtil.rkt" (GameGraphicsResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/resources/BasicGameResources.rkt"))

(define FlagGameResources%
  (class BasicGameResources%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.FlagGameResources")
    (field [f_NAME JR.null])
    (field [f_RESOURCE_ICON_ANIMATION JR.null])
    (field [f_RESOURCE_ICON_BUILD JR.null])
    (field [f_RESOURCE_ICON JR.null])
    (field [f_ICON_SIZE JR.null])
    (define/override (jm_append_2 _ROOT _sizeString)
    (let ([_string JR.null])
      (let/ec jreturn
        (super jm_append_2 _ROOT _sizeString)
        (set! _string (JR.send (GameGraphicsResourceUtil.jm_getInstance_0) jm_getName_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_delete_2 0 (JR.valueCall (BasicGameResources.jstatic_stringBuffer) 'jm_length_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _ROOT)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (FlagGameResources.jstatic_DESTROY))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _string)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _sizeString)
        (JR.set-field! f_RESOURCE_DESTROY this (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_delete_2 0 (JR.valueCall (BasicGameResources.jstatic_stringBuffer) 'jm_length_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (FlagGameResources.jstatic_ICON))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _ROOT)
        (JR.set-field! f_RESOURCE_ICON_ANIMATION this (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_delete_2 0 (JR.valueCall (BasicGameResources.jstatic_stringBuffer) 'jm_length_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _ROOT)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (FlagGameResources.jstatic_ICON))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _string)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (JR.get-field f_ICON_SIZE this))
        (JR.set-field! f_RESOURCE_ICON this (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_delete_2 0 (JR.valueCall (BasicGameResources.jstatic_stringBuffer) 'jm_length_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _ROOT)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (FlagGameResources.jstatic_ICON_BUILD))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _string)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (JR.get-field f_ICON_SIZE this))
        (JR.set-field! f_RESOURCE_ICON_BUILD this (JR.toString (BasicGameResources.jstatic_stringBuffer))))))))
(define (FlagGameResources.jclassValue) FlagGameResources%)
(JR.registerType "FlagGameResources" FlagGameResources%)

(JR.registerClass! FlagGameResources% BasicGameResources% #f)

(define FlagGameResources.jcell_ICON 'jnone)
(define (FlagGameResources.jstatic_ICON)
  (when (eq? FlagGameResources.jcell_ICON 'jnone) (set! FlagGameResources.jcell_ICON "_icon"))
  FlagGameResources.jcell_ICON)
(define (FlagGameResources.jsetstatic_ICON value)
  (JR.clinitChain BasicGameResources%) (set! FlagGameResources.jcell_ICON value))

(define FlagGameResources.jcell_BUILD 'jnone)
(define (FlagGameResources.jstatic_BUILD)
  (when (eq? FlagGameResources.jcell_BUILD 'jnone) (set! FlagGameResources.jcell_BUILD "_build"))
  FlagGameResources.jcell_BUILD)
(define (FlagGameResources.jsetstatic_BUILD value)
  (JR.clinitChain BasicGameResources%) (set! FlagGameResources.jcell_BUILD value))

(define FlagGameResources.jcell_DESTROY 'jnone)
(define (FlagGameResources.jstatic_DESTROY)
  (when (eq? FlagGameResources.jcell_DESTROY 'jnone) (set! FlagGameResources.jcell_DESTROY "_destroy"))
  FlagGameResources.jcell_DESTROY)
(define (FlagGameResources.jsetstatic_DESTROY value)
  (JR.clinitChain BasicGameResources%) (set! FlagGameResources.jcell_DESTROY value))

(define FlagGameResources.jcell_ICON_BUILD 'jnone)
(define (FlagGameResources.jstatic_ICON_BUILD)
  (JR.clinitChain BasicGameResources%)
  (when (eq? FlagGameResources.jcell_ICON_BUILD 'jnone) (set! FlagGameResources.jcell_ICON_BUILD (JR.concat "_icon" (FlagGameResources.jstatic_BUILD))))
  FlagGameResources.jcell_ICON_BUILD)
(define (FlagGameResources.jsetstatic_ICON_BUILD value)
  (JR.clinitChain BasicGameResources%) (set! FlagGameResources.jcell_ICON_BUILD value))

(define (FlagGameResources.jinit_0 this)
  (BasicGameResources.jinit_0 this)
    (set-field! f_NAME this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_RESOURCE_ICON_ANIMATION this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_RESOURCE_ICON_BUILD this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_RESOURCE_ICON this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_ICON_SIZE this "_64_by_64.png")
    (let ()
      (let/ec jreturn (void))))
(define (FlagGameResources.jnew_0)
  (JR.clinitChain BasicGameResources%)
  (define this (new FlagGameResources% [jclass "FlagGameResources"]))
  (FlagGameResources.jinit_0 this)
  this)



