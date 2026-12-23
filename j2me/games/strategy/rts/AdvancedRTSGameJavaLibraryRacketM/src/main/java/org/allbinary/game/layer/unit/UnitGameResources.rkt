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
;; package org.allbinary.game.layer.unit

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/resources/BasicGameResources.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/resources/GameGraphicsResourceUtil.rkt" (GameGraphicsResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jm_isAndroid_0)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/resources/BasicGameResources.rkt"))

(define UnitGameResources%
  (class BasicGameResources%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.unit.UnitGameResources")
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
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (UnitGameResources.jstatic_DESTROY))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _string)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _sizeString)
        (JR.set-field! f_RESOURCE_DESTROY this (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_delete_2 0 (JR.valueCall (BasicGameResources.jstatic_stringBuffer) 'jm_length_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (UnitGameResources.jstatic_ICON))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _ROOT)
        (JR.set-field! f_RESOURCE_ICON_ANIMATION this (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_delete_2 0 (JR.valueCall (BasicGameResources.jstatic_stringBuffer) 'jm_length_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _ROOT)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (UnitGameResources.jstatic_ICON))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _string)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (JR.get-field f_ICON_SIZE this))
        (JR.set-field! f_RESOURCE_ICON this (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_delete_2 0 (JR.valueCall (BasicGameResources.jstatic_stringBuffer) 'jm_length_0))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _ROOT)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (UnitGameResources.jstatic_ICON_BUILD))
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 _string)
        (JR.send (BasicGameResources.jstatic_stringBuffer) jm_append_1 (JR.get-field f_ICON_SIZE this))
        (JR.set-field! f_RESOURCE_ICON_BUILD this (JR.toString (BasicGameResources.jstatic_stringBuffer))))))
    (define/override (jm_getString_0)
    (let ()
      (let/ec jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (begin
            (jreturn (JR.send (GameGraphicsResourceUtil.jm_getInstance_0) jm_getStringForFeature_1 (JR.get-field f_SPRITE_QUARTER_ROTATION_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn (super jm_getString_0)))))))))
(define (UnitGameResources.jclassValue) UnitGameResources%)
(JR.registerType "UnitGameResources" UnitGameResources%)

(JR.registerClass! UnitGameResources% BasicGameResources% #f)

(define UnitGameResources.jcell_ICON 'jnone)
(define (UnitGameResources.jstatic_ICON)
  (when (eq? UnitGameResources.jcell_ICON 'jnone) (set! UnitGameResources.jcell_ICON "_icon"))
  UnitGameResources.jcell_ICON)
(define (UnitGameResources.jsetstatic_ICON value)
  (JR.clinitChain BasicGameResources%) (set! UnitGameResources.jcell_ICON value))

(define UnitGameResources.jcell_BUILD 'jnone)
(define (UnitGameResources.jstatic_BUILD)
  (when (eq? UnitGameResources.jcell_BUILD 'jnone) (set! UnitGameResources.jcell_BUILD "_build"))
  UnitGameResources.jcell_BUILD)
(define (UnitGameResources.jsetstatic_BUILD value)
  (JR.clinitChain BasicGameResources%) (set! UnitGameResources.jcell_BUILD value))

(define UnitGameResources.jcell_DESTROY 'jnone)
(define (UnitGameResources.jstatic_DESTROY)
  (when (eq? UnitGameResources.jcell_DESTROY 'jnone) (set! UnitGameResources.jcell_DESTROY "_destroy"))
  UnitGameResources.jcell_DESTROY)
(define (UnitGameResources.jsetstatic_DESTROY value)
  (JR.clinitChain BasicGameResources%) (set! UnitGameResources.jcell_DESTROY value))

(define UnitGameResources.jcell_ICON_BUILD 'jnone)
(define (UnitGameResources.jstatic_ICON_BUILD)
  (JR.clinitChain BasicGameResources%)
  (when (eq? UnitGameResources.jcell_ICON_BUILD 'jnone) (set! UnitGameResources.jcell_ICON_BUILD (JR.concat "_icon" (UnitGameResources.jstatic_BUILD))))
  UnitGameResources.jcell_ICON_BUILD)
(define (UnitGameResources.jsetstatic_ICON_BUILD value)
  (JR.clinitChain BasicGameResources%) (set! UnitGameResources.jcell_ICON_BUILD value))

(define (UnitGameResources.jinit_0 this)
  (BasicGameResources.jinit_0 this)
    (set-field! f_NAME this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_RESOURCE_ICON_ANIMATION this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_RESOURCE_ICON_BUILD this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_RESOURCE_ICON this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_ICON_SIZE this "_64_by_64.png")
    (let ()
      (let/ec jreturn (void))))
(define (UnitGameResources.jnew_0)
  (JR.clinitChain BasicGameResources%)
  (define this (new UnitGameResources% [jclass "UnitGameResources"]))
  (UnitGameResources.jinit_0 this)
  this)



