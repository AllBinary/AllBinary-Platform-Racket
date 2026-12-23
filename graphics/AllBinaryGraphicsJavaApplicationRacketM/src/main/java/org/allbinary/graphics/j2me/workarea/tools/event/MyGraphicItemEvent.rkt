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
;; package org.allbinary.graphics.j2me.workarea.tools.event

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/EventObject.rkt")
(provide (all-defined-out))

(define MyGraphicItemEvent%
  (class EventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent")
    (define/override (jm_getSource_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getSource_0)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_toString_0)))))
    (define/public (jm_getCommand_0)
    (let ([_myEventSource JR.null])
      (let/ec jreturn
        (set! _myEventSource (JR.send this jm_getSource_0))
        (jreturn (JR.send _myEventSource jm_getCommand_0)))))
    (define/public (jm_getTreeNode_0)
    (let ([_myEventSource JR.null])
      (let/ec jreturn
        (set! _myEventSource (JR.send this jm_getSource_0))
        (jreturn (JR.send _myEventSource jm_getTreeNode_0)))))
    (define/public (jm_getAngle_0)
    (let ([_myEventSource JR.null])
      (let/ec jreturn
        (set! _myEventSource (JR.send this jm_getSource_0))
        (jreturn (JR.send _myEventSource jm_getAngle_0)))))))
(define (MyGraphicItemEvent.jclassValue) MyGraphicItemEvent%)
(JR.registerType "MyGraphicItemEvent" MyGraphicItemEvent%)

(define (MyGraphicItemEvent.jinit_1 this _source)
  (JR.superInit this 'jsuper_1 _source)
    (let ()
      (let/ec jreturn
        (void))))
(define (MyGraphicItemEvent.jnew_1 _source)
  (define this (new MyGraphicItemEvent% [jclass "MyGraphicItemEvent"]))
  (MyGraphicItemEvent.jinit_1 this _source)
  this)



