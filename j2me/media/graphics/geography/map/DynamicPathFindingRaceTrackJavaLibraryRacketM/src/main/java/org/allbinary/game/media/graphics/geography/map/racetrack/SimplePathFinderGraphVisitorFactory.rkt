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
;; package org.allbinary.game.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorFactoryBase.rkt")
(lazy-require ["./BasePathFinderGraphVisitor.rkt" (BasePathFinderGraphVisitor.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorFactoryBase.rkt"))

(define SimplePathFinderGraphVisitorFactory%
  (class PathFinderGraphVisitorFactoryBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.media.graphics.geography.map.racetrack.SimplePathFinderGraphVisitorFactory")
    (field [f_edgeMinimum 0])
    (field [f_minPathWeight 0])
    (field [f_maxPathWeight 0])
    (define/override (jm_getInstance_1 _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (jreturn (BasePathFinderGraphVisitor.jnew_4 _geographicMapInterface (JR.get-field f_edgeMinimum this) (JR.get-field f_minPathWeight this) (JR.get-field f_maxPathWeight this))))))))
(define (SimplePathFinderGraphVisitorFactory.jclassValue) SimplePathFinderGraphVisitorFactory%)
(JR.registerType "SimplePathFinderGraphVisitorFactory" SimplePathFinderGraphVisitorFactory%)

(JR.registerClass! SimplePathFinderGraphVisitorFactory% PathFinderGraphVisitorFactoryBase% #f)

(define (SimplePathFinderGraphVisitorFactory.jinit_3 this _edgeMinimum _minPathWeight _maxPathWeight)
  (PathFinderGraphVisitorFactoryBase.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_edgeMinimum this _edgeMinimum)
        (JR.set-field! f_minPathWeight this _minPathWeight)
        (JR.set-field! f_maxPathWeight this _maxPathWeight))))
(define (SimplePathFinderGraphVisitorFactory.jnew_3 _edgeMinimum _minPathWeight _maxPathWeight)
  (JR.clinitChain PathFinderGraphVisitorFactoryBase%)
  (define this (new SimplePathFinderGraphVisitorFactory% [jclass "SimplePathFinderGraphVisitorFactory"]))
  (SimplePathFinderGraphVisitorFactory.jinit_3 this _edgeMinimum _minPathWeight _maxPathWeight)
  this)



