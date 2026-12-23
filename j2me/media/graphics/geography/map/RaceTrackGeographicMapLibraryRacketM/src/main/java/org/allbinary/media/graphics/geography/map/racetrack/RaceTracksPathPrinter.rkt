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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))

(define RaceTracksPathPrinter%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter")
    (define/public (jm_printPath_1 _list)
    (let ([_size JR.null][_anyType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (JR.send _list jm_get_1 _index))
            (PreLogUtil.jm_put_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "pathList.add(cellPositionFactory.getInstance") jm_append_1 (JR.toString _anyType)) jm_append_1 ");") jm_toString_0) this "printPath"))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_printPaths_1 _list)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.println (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 " Path ") jm_appendint_1 _index) jm_append_1 (JR.get-field f_COLON_SEP (CommonLabels.jm_getInstance_0))) jm_toString_0))
            (JR.send this jm_printPath_1 (JR.send _list jm_get_1 _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (RaceTracksPathPrinter.jclassValue) RaceTracksPathPrinter%)
(JR.registerType "RaceTracksPathPrinter" RaceTracksPathPrinter%)

(define (RaceTracksPathPrinter.jinit_0 this)
  (void))
(define (RaceTracksPathPrinter.jnew_0)
  (define this (new RaceTracksPathPrinter% [jclass "RaceTracksPathPrinter"]))
  (RaceTracksPathPrinter.jinit_0 this)
  this)



