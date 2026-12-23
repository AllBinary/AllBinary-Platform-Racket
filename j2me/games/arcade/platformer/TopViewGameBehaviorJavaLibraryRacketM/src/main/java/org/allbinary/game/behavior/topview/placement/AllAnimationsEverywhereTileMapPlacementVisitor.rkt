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
;; package org.allbinary.game.behavior.topview.placement

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./TileMapPlacementVisitor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TileMapPlacementVisitor.rkt"))

(define AllAnimationsEverywhereTileMapPlacementVisitor%
  (class TileMapPlacementVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.placement.AllAnimationsEverywhereTileMapPlacementVisitor")
    (define/override (jm_visit_2 _lastMap _mapData)
    (let ([_size JR.null][_size2 JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _mapData))
        (set! _size2 (JR.i32 (- (JR.length (vector-ref _mapData 0)) 7)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 _size2)
                    (let/ec jcontinue
                (vector-set! (vector-ref _mapData _index) _index2 1)
                (vector-set! (vector-ref _mapData _index) (JR.i32 (+ _index2 1)) 17)
                (vector-set! (vector-ref _mapData _index) (JR.i32 (+ _index2 2)) 33)
                (vector-set! (vector-ref _mapData _index) (JR.i32 (+ _index2 3)) 49)
                (vector-set! (vector-ref _mapData _index) (JR.i32 (+ _index2 4)) 65)
                (vector-set! (vector-ref _mapData _index) (JR.i32 (+ _index2 5)) 81)
                (vector-set! (vector-ref _mapData _index) (JR.i32 (+ _index2 6)) 97))
                    (set! _index2 (JR.i32 (+ _index2 7))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (AllAnimationsEverywhereTileMapPlacementVisitor.jclassValue) AllAnimationsEverywhereTileMapPlacementVisitor%)
(JR.registerType "AllAnimationsEverywhereTileMapPlacementVisitor" AllAnimationsEverywhereTileMapPlacementVisitor%)

(JR.registerClass! AllAnimationsEverywhereTileMapPlacementVisitor% TileMapPlacementVisitor% #f)

(define (AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0 this)
  (TileMapPlacementVisitor.jinit_0 this)
  (void))
(define (AllAnimationsEverywhereTileMapPlacementVisitor.jnew_0)
  (JR.clinitChain TileMapPlacementVisitor%)
  (define this (new AllAnimationsEverywhereTileMapPlacementVisitor% [jclass "AllAnimationsEverywhereTileMapPlacementVisitor"]))
  (AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0 this)
  this)



