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
;; package org.allbinary.media.graphics.geography.map.event

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define GeographicMapCellPositionEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent")
    (field [f_geographicMapCellPosition JR.null])
    (define/public (jm_init_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setSource_1 _anyType))))
    (define/public (jm_setGeographicMapCellPosition_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapCellPosition this _geographicMapCellPosition))))
    (define/public (jm_getGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellPosition this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "CellPositionEvent: ")
        (JR.send _stringBuffer jm_append_1 "\nGeographicMapCellPosition: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.send this jm_getGeographicMapCellPosition_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (GeographicMapCellPositionEvent.jclassValue) GeographicMapCellPositionEvent%)
(JR.registerType "GeographicMapCellPositionEvent" GeographicMapCellPositionEvent%)

(JR.registerClass! GeographicMapCellPositionEvent% AllBinaryEventObject% #f)

(define (GeographicMapCellPositionEvent.jinit_2 this _anyType _geographicMapCellPosition)
  (AllBinaryEventObject.jinit_1 this _anyType)
    (set-field! f_geographicMapCellPosition this (JR.get-field f_NONE (CellPositionFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_geographicMapCellPosition this _geographicMapCellPosition))))
(define (GeographicMapCellPositionEvent.jnew_2 _anyType _geographicMapCellPosition)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new GeographicMapCellPositionEvent% [jclass "GeographicMapCellPositionEvent"]))
  (GeographicMapCellPositionEvent.jinit_2 this _anyType _geographicMapCellPosition)
  this)



