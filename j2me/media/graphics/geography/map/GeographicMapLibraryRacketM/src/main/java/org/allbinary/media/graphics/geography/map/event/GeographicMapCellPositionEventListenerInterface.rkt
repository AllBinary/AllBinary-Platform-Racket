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
  "../../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define GeographicMapCellPositionEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface")
    (define/public (jm_onGeographicMapCellPositionEvent_1 _geographicMapCellPositionEvent)
      (raise (JR.newException "AbstractMethodError" "onGeographicMapCellPositionEvent")))
    (define/public (jm_onRemoveGeographicMapCellPositionEvent_1 _geographicMapCellPositionEvent)
      (raise (JR.newException "AbstractMethodError" "onRemoveGeographicMapCellPositionEvent")))))
(define (GeographicMapCellPositionEventListenerInterface.jclassValue) GeographicMapCellPositionEventListenerInterface%)
(JR.registerType "GeographicMapCellPositionEventListenerInterface" GeographicMapCellPositionEventListenerInterface%)

(define (GeographicMapCellPositionEventListenerInterface.jinit_0 this)
  (void))
(define (GeographicMapCellPositionEventListenerInterface.jnew_0)
  (define this (new GeographicMapCellPositionEventListenerInterface% [jclass "GeographicMapCellPositionEventListenerInterface"]))
  (GeographicMapCellPositionEventListenerInterface.jinit_0 this)
  this)



