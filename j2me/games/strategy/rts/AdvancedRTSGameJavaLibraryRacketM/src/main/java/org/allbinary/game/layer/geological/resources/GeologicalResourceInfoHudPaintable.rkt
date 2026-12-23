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
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintable")
    (field [f_fontHeight 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (super jm_updateMeasurement_1 _graphics)
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_fontHeight this (JR.i32 (* 2 (JR.send _font jm_getHeight_0)))))))
    (define/override (jm_updateSelectionInfo_0)
    (let ([_rtsLayer JR.null][_list JR.null][_total JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_updateSelectionInfo_0)
        (set! _rtsLayer (JR.get-field f_rtsLayerP this))
        (set! _list (JR.send (JR.get-field f_geographicMapCellPositionAreaBase _rtsLayer) jm_getOccupyingGeographicMapCellPositionList_0))
        (set! _total 0)
        (begin
            (set! _index (JR.send _list jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _geographicMapCellPosition (JR.send _list jm_get_1 _index))
            (set! _total (JR.i32 (+ _total (JR.send (JR.send _geographicMapCellPosition jm_getGeologicalResource_0) jm_getTotal_0))))) (jloop)))))
        (JR.send (JR.get-field f_keyvalueDrawString this) jm_update_2 (JR.send (JR.send this jm_getPrimitiveLongUtil_0) jm_getCharArray_1 _total) (JR.send (JR.send this jm_getPrimitiveLongUtil_0) jm_getCurrentTotalDigits_0)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (JR.send (JR.get-field f_keyvalueDrawString this) jm_paint_2 _graphics (JR.i32 (+ (JR.get-field f_y this) (JR.get-field f_fontHeight this)))))))))
(define (GeologicalResourceInfoHudPaintable.jclassValue) GeologicalResourceInfoHudPaintable%)
(JR.registerType "GeologicalResourceInfoHudPaintable" GeologicalResourceInfoHudPaintable%)

(JR.registerClass! GeologicalResourceInfoHudPaintable% WaypointInfoHudPaintable% #f)

(define GeologicalResourceInfoHudPaintable.jcell_RESOURCES 'jnone)
(define (GeologicalResourceInfoHudPaintable.jstatic_RESOURCES)
  (when (eq? GeologicalResourceInfoHudPaintable.jcell_RESOURCES 'jnone) (set! GeologicalResourceInfoHudPaintable.jcell_RESOURCES "Resources: "))
  GeologicalResourceInfoHudPaintable.jcell_RESOURCES)
(define (GeologicalResourceInfoHudPaintable.jsetstatic_RESOURCES value)
  (JR.clinitChain WaypointInfoHudPaintable%) (set! GeologicalResourceInfoHudPaintable.jcell_RESOURCES value))

(define (GeologicalResourceInfoHudPaintable.jinit_0 this)
  (WaypointInfoHudPaintable.jinit_0 this)
    
    (set-field! f_fontHeight this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_keyvalueDrawString this (KeyValueDrawCharArray.jnew_2 (GeologicalResourceInfoHudPaintable.jstatic_RESOURCES) (JR.get-field f_textX this))))))
(define (GeologicalResourceInfoHudPaintable.jnew_0)
  (JR.clinitChain WaypointInfoHudPaintable%)
  (define this (new GeologicalResourceInfoHudPaintable% [jclass "GeologicalResourceInfoHudPaintable"]))
  (GeologicalResourceInfoHudPaintable.jinit_0 this)
  this)



