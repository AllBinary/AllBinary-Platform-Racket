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
  "../../../../../../allbinary_java.rkt"
  "./GeographicMapCellHistoryProgressBase.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GeographicMapCellHistory.rkt" (GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY)])
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapCellHistoryProgressBase.rkt"))

(define GeographicMapCellHistoryProgress%
  (class GeographicMapCellHistoryProgressBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgress")
    (field [f_totalVisitedArray JR.null])
    (field [f_geographicMapCellHistoryArray JR.null])
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalVisitedArray this (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_geographicMapCellHistoryArray this)))))))
    (define/override (jm_isAnyProgress_0)
    (let ([_isProgressing JR.null][_size JR.null][_currentTotalVisited JR.null][_totalVisited JR.null][_index JR.null])
      (let/ec jreturn
        (set! _isProgressing #f)
        (set! _size (JR.length (JR.get-field f_geographicMapCellHistoryArray this)))
        (set! _currentTotalVisited 0)
        (set! _totalVisited 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _totalVisited (JR.send (vector-ref (JR.get-field f_geographicMapCellHistoryArray this) _index) jm_getTotalVisited_0))
            (set! _currentTotalVisited (vector-ref (JR.get-field f_totalVisitedArray this) _index))
            (when (< _currentTotalVisited _totalVisited)
                (begin
                (set! _isProgressing #t)
                (vector-set! (JR.get-field f_totalVisitedArray this) _index _totalVisited))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _isProgressing))))))
(define (GeographicMapCellHistoryProgress.jclassValue) GeographicMapCellHistoryProgress%)
(JR.registerType "GeographicMapCellHistoryProgress" GeographicMapCellHistoryProgress%)

(JR.registerClass! GeographicMapCellHistoryProgress% GeographicMapCellHistoryProgressBase% #f)

(define (GeographicMapCellHistoryProgress.jinit_1 this _geographicMapCellHistoryArray)
  (GeographicMapCellHistoryProgressBase.jinit_0 this)
    (set-field! f_totalVisitedArray this (JR.get-field f_NULL_INT_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_geographicMapCellHistoryArray this (GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapCellHistoryArray this _geographicMapCellHistoryArray)
        (JR.send this jm_init_0))))
(define (GeographicMapCellHistoryProgress.jnew_1 _geographicMapCellHistoryArray)
  (JR.clinitChain GeographicMapCellHistoryProgressBase%)
  (define this (new GeographicMapCellHistoryProgress% [jclass "GeographicMapCellHistoryProgress"]))
  (GeographicMapCellHistoryProgress.jinit_1 this _geographicMapCellHistoryArray)
  this)



