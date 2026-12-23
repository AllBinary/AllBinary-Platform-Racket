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
  "../../../../../../../java/util/EventListener.rkt")
(provide (all-defined-out))

(define MyGraphicItemEventService%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService")))
(define (MyGraphicItemEventService.jclassValue) MyGraphicItemEventService%)
(JR.registerType "MyGraphicItemEventService" MyGraphicItemEventService%)

(define MyGraphicItemEventService.jcell_listenerList 'jnone)
(define (MyGraphicItemEventService.jstatic_listenerList)
  (when (eq? MyGraphicItemEventService.jcell_listenerList 'jnone) (set! MyGraphicItemEventService.jcell_listenerList (EventListenerList.jnew_0)))
  MyGraphicItemEventService.jcell_listenerList)
(define (MyGraphicItemEventService.jsetstatic_listenerList value) (set! MyGraphicItemEventService.jcell_listenerList value))

(define MyGraphicItemEventService.jcell_DELETE 'jnone)
(define (MyGraphicItemEventService.jstatic_DELETE)
  (when (eq? MyGraphicItemEventService.jcell_DELETE 'jnone) (set! MyGraphicItemEventService.jcell_DELETE "delete"))
  MyGraphicItemEventService.jcell_DELETE)
(define (MyGraphicItemEventService.jsetstatic_DELETE value) (set! MyGraphicItemEventService.jcell_DELETE value))

(define MyGraphicItemEventService.jcell_DESELECT 'jnone)
(define (MyGraphicItemEventService.jstatic_DESELECT)
  (when (eq? MyGraphicItemEventService.jcell_DESELECT 'jnone) (set! MyGraphicItemEventService.jcell_DESELECT "deselect"))
  MyGraphicItemEventService.jcell_DESELECT)
(define (MyGraphicItemEventService.jsetstatic_DESELECT value) (set! MyGraphicItemEventService.jcell_DESELECT value))

(define MyGraphicItemEventService.jcell_SELECT 'jnone)
(define (MyGraphicItemEventService.jstatic_SELECT)
  (when (eq? MyGraphicItemEventService.jcell_SELECT 'jnone) (set! MyGraphicItemEventService.jcell_SELECT "select"))
  MyGraphicItemEventService.jcell_SELECT)
(define (MyGraphicItemEventService.jsetstatic_SELECT value) (set! MyGraphicItemEventService.jcell_SELECT value))

(define MyGraphicItemEventService.jcell_DUPLICATE 'jnone)
(define (MyGraphicItemEventService.jstatic_DUPLICATE)
  (when (eq? MyGraphicItemEventService.jcell_DUPLICATE 'jnone) (set! MyGraphicItemEventService.jcell_DUPLICATE "duplicate"))
  MyGraphicItemEventService.jcell_DUPLICATE)
(define (MyGraphicItemEventService.jsetstatic_DUPLICATE value) (set! MyGraphicItemEventService.jcell_DUPLICATE value))

(define MyGraphicItemEventService.jcell_ROTATE 'jnone)
(define (MyGraphicItemEventService.jstatic_ROTATE)
  (when (eq? MyGraphicItemEventService.jcell_ROTATE 'jnone) (set! MyGraphicItemEventService.jcell_ROTATE "rotate"))
  MyGraphicItemEventService.jcell_ROTATE)
(define (MyGraphicItemEventService.jsetstatic_ROTATE value) (set! MyGraphicItemEventService.jcell_ROTATE value))

(define (MyGraphicItemEventService.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MyGraphicItemEventService.jnew_0)
  (define this (new MyGraphicItemEventService% [jclass "MyGraphicItemEventService"]))
  (MyGraphicItemEventService.jinit_0 this)
  this)

(define (MyGraphicItemEventService.jm_addListener_1 _listener)
    (let ()
      (let/ec jreturn
        (JR.send (MyGraphicItemEventService.jstatic_listenerList) jm_add_2 (JR.javaClass _listener) _listener))))

(define (MyGraphicItemEventService.jm_removeListener_1 _listener)
    (let ()
      (let/ec jreturn
        (JR.send (MyGraphicItemEventService.jstatic_listenerList) jm_remove_2 (JR.javaClass _listener) _listener))))

(define (MyGraphicItemEventService.jm_fire_1 _evt)
    (let ([_listeners JR.null][_i JR.null])
      (let/ec jreturn
        (set! _listeners (JR.send (MyGraphicItemEventService.jstatic_listenerList) jm_getListenerList_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _listeners))
                (let/ec jcontinue
            (when (eq? (vector-ref _listeners _i) (JR.javaClass (vector-ref _listeners (JR.i32 (+ _i 1)))))
                (begin
                (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyGraphicItemEventService.jstatic_SELECT)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_highlight_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyGraphicItemEventService.jstatic_DESELECT)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_deselect_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyGraphicItemEventService.jstatic_DELETE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_delete_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyGraphicItemEventService.jstatic_DUPLICATE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_duplicate_1 _evt))
                    (when (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyGraphicItemEventService.jstatic_ROTATE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_rotate_1 _evt))))))))))
                (set! _i (JR.i32 (+ _i 2))) (jloop))))))))



