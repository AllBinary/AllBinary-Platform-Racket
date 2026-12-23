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
;; package org.allbinary.media.graphics.geography.pathfinding

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))

(define PathFindingNode%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode")
    (field [f_parent JR.null])
    (field [f_geographicMapCellPosition JR.null])
    (define/public (jm_getParentP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_parent this)))))
    (define/public (jm_setGeographicMapCellPositionP_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapCellPosition this _geographicMapCellPosition))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_pathFindingNode JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.javaClass this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_COLON_SEP (CommonLabels.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 " Path: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_geographicMapCellPosition this) jm_toString_0))
        (set! _pathFindingNode (JR.send this jm_getParentP_0))
        (let/ec jbreak (let jloop () (when (not (JR.null? _pathFindingNode))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 (JR.toString (JR.get-field f_geographicMapCellPosition _pathFindingNode)))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
            (set! _pathFindingNode (JR.send _pathFindingNode jm_getParentP_0))) (jloop))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (PathFindingNode.jclassValue) PathFindingNode%)
(JR.registerType "PathFindingNode" PathFindingNode%)

(define (PathFindingNode.jinit_2 this _parent _geographicMapCellPosition)
    (set-field! f_parent this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
    (set-field! f_geographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_parent this _parent)
        (JR.send this jm_setGeographicMapCellPositionP_1 _geographicMapCellPosition)
        (when (eq? (JR.get-field f_geographicMapCellPosition this) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (raise (JR.newException "Exception" "No GeographicMapCellPosition")))))))
(define (PathFindingNode.jnew_2 _parent _geographicMapCellPosition)
  (define this (new PathFindingNode% [jclass "PathFindingNode"]))
  (PathFindingNode.jinit_2 this _parent _geographicMapCellPosition)
  this)



