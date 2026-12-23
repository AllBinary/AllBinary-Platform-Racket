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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define ColorFromEventUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.ColorFromEventUtil")
    (field [f_YELLOW JR.null])
    (field [f_COLOR_INT 0])
    (define/public (jm_getForegroundColor_1 _gameCanvasInterface)
    (let ([_color JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_foregroundBasicColor JR.null])
      (let/ec jreturn
        (set! _color (JR.get-field f_YELLOW this))
        (set! _geographicMapCompositeInterface (JR.send _gameCanvasInterface jm_getLayerManager_0))
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (when (not (JR.null? _geographicMapInterface))
            (begin
            (set! _foregroundBasicColor (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
            (set! _color _foregroundBasicColor)))
        (jreturn _color))))))
(define (ColorFromEventUtil.jclassValue) ColorFromEventUtil%)
(JR.registerType "ColorFromEventUtil" ColorFromEventUtil%)

(define ColorFromEventUtil.jcell_instance 'jnone)
(define (ColorFromEventUtil.jstatic_instance)
  (when (eq? ColorFromEventUtil.jcell_instance 'jnone) (set! ColorFromEventUtil.jcell_instance (ColorFromEventUtil.jnew_0)))
  ColorFromEventUtil.jcell_instance)
(define (ColorFromEventUtil.jsetstatic_instance value) (set! ColorFromEventUtil.jcell_instance value))

(define (ColorFromEventUtil.jinit_0 this)
    (set-field! f_YELLOW this (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)))
    (set-field! f_COLOR_INT this (JR.valueCall (JR.get-field f_YELLOW this) 'jm_intValue_0))
  (void))
(define (ColorFromEventUtil.jnew_0)
  (define this (new ColorFromEventUtil% [jclass "ColorFromEventUtil"]))
  (ColorFromEventUtil.jinit_0 this)
  this)

(define (ColorFromEventUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorFromEventUtil.jstatic_instance)))))



