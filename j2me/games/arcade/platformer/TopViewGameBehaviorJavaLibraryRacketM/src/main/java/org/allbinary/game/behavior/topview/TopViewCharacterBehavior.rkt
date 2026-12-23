#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TopViewCharacterBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.TopViewCharacterBehavior")
    (define/public (jm_terrainEvent_6 _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_terrainMove_4 _layer _geographicMapInterfaceArray _x _y)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray)
    (let ([_size JR.null][_basicTopViewGeographicMapCellTypeFactory JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _geographicMapInterfaceArray))
        (set! _basicTopViewGeographicMapCellTypeFactory JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _basicTopViewGeographicMapCellTypeFactory (JR.send (vector-ref _geographicMapInterfaceArray _index) jm_getGeographicMapCellTypeFactory_0))
            (when (JR.send (JR.get-field f_BLOCK_CELL_TYPE _basicTopViewGeographicMapCellTypeFactory) jm_isType_1 (vector-ref _geographicMapCellTypeArray _index))
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))))
(define (TopViewCharacterBehavior.jclassValue) TopViewCharacterBehavior%)
(JR.registerType "TopViewCharacterBehavior" TopViewCharacterBehavior%)

(define (TopViewCharacterBehavior.jinit_0 this)
  (void))
(define (TopViewCharacterBehavior.jnew_0)
  (define this (new TopViewCharacterBehavior% [jclass "TopViewCharacterBehavior"]))
  (TopViewCharacterBehavior.jinit_0 this)
  this)



