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
;; package org.allbinary.game.layer.geological.resources

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/draw/KeyValueDrawCharArray.rkt" (KeyValueDrawCharArray.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable.rkt"))

(define GeologicalResourceInfoHudPaintable%
  (class WaypointInfoHudPaintable%
    (super-new)
    (field [f_fontHeight 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (super jm_updateMeasurement_1 _graphics)
        (set! _font (send _graphics jm_getFont_0))
        (set-field! f_fontHeight this (JR.i32 (* 2 (send _font jm_getHeight_0)))))))
    (define/override (jm_updateSelectionInfo_0)
    (let ([_rtsLayer JR.null][_list JR.null][_total JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_updateSelectionInfo_0)
        (set! _rtsLayer (get-field f_rtsLayerP this))
        (set! _list (JR.className (get-field f_geographicMapCellPositionAreaBase _rtsLayer)))
        (set! _total 0)
        (begin
            (set! _index (send _list jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _geographicMapCellPosition (send _list jm_get_1 _index))
            (set! _total (JR.i32 (+ _total (JR.className (send _geographicMapCellPosition jm_getGeologicalResource_0)))))) (jloop)))))
        (send (get-field f_keyvalueDrawString this) jm_update_2 (JR.className (send this jm_getPrimitiveLongUtil_0)) (JR.className (send this jm_getPrimitiveLongUtil_0))))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (send (get-field f_keyvalueDrawString this) jm_paint_2 _graphics (JR.i32 (+ (get-field f_y this) (get-field f_fontHeight this)))))))))
(define (GeologicalResourceInfoHudPaintable.jclassValue) GeologicalResourceInfoHudPaintable%)

(JR.registerClass! GeologicalResourceInfoHudPaintable% WaypointInfoHudPaintable% #f)

(define GeologicalResourceInfoHudPaintable.jcell_RESOURCES 'jnone)
(define (GeologicalResourceInfoHudPaintable.jstatic_RESOURCES)
  (JR.clinitChain WaypointInfoHudPaintable%)
  (when (eq? GeologicalResourceInfoHudPaintable.jcell_RESOURCES 'jnone) (set! GeologicalResourceInfoHudPaintable.jcell_RESOURCES "Resources: "))
  GeologicalResourceInfoHudPaintable.jcell_RESOURCES)
(define (GeologicalResourceInfoHudPaintable.jsetstatic_RESOURCES value)
  (JR.clinitChain WaypointInfoHudPaintable%) (set! GeologicalResourceInfoHudPaintable.jcell_RESOURCES value))

(define (GeologicalResourceInfoHudPaintable.jinit_0 this)
  (WaypointInfoHudPaintable.jinit_0 this)
    
    (set-field! f_fontHeight this 0)
    (let ()
      (let/ec jreturn
        (set-field! f_keyvalueDrawString this (KeyValueDrawCharArray.jnew_2 (GeologicalResourceInfoHudPaintable.jstatic_RESOURCES) (get-field f_textX this))))))
(define (GeologicalResourceInfoHudPaintable.jnew_0)
  (JR.clinitChain WaypointInfoHudPaintable%)
  (define this (new GeologicalResourceInfoHudPaintable% [jclass "GeologicalResourceInfoHudPaintable"]))
  (GeologicalResourceInfoHudPaintable.jinit_0 this)
  this)



