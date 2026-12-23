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
;; package org.allbinary.graphics.j2me.workarea.canvas.event

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/EventListener.rkt")
(provide (all-defined-out))

(define MyCanvasEventService%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService")))
(define (MyCanvasEventService.jclassValue) MyCanvasEventService%)
(JR.registerType "MyCanvasEventService" MyCanvasEventService%)

(define MyCanvasEventService.jcell_listenerList 'jnone)
(define (MyCanvasEventService.jstatic_listenerList)
  (when (eq? MyCanvasEventService.jcell_listenerList 'jnone) (set! MyCanvasEventService.jcell_listenerList (EventListenerList.jnew_0)))
  MyCanvasEventService.jcell_listenerList)
(define (MyCanvasEventService.jsetstatic_listenerList value) (set! MyCanvasEventService.jcell_listenerList value))

(define MyCanvasEventService.jcell_DELETE 'jnone)
(define (MyCanvasEventService.jstatic_DELETE)
  (when (eq? MyCanvasEventService.jcell_DELETE 'jnone) (set! MyCanvasEventService.jcell_DELETE "delete"))
  MyCanvasEventService.jcell_DELETE)
(define (MyCanvasEventService.jsetstatic_DELETE value) (set! MyCanvasEventService.jcell_DELETE value))

(define MyCanvasEventService.jcell_DUPLICATE 'jnone)
(define (MyCanvasEventService.jstatic_DUPLICATE)
  (when (eq? MyCanvasEventService.jcell_DUPLICATE 'jnone) (set! MyCanvasEventService.jcell_DUPLICATE "duplicate"))
  MyCanvasEventService.jcell_DUPLICATE)
(define (MyCanvasEventService.jsetstatic_DUPLICATE value) (set! MyCanvasEventService.jcell_DUPLICATE value))

(define MyCanvasEventService.jcell_SELECT 'jnone)
(define (MyCanvasEventService.jstatic_SELECT)
  (when (eq? MyCanvasEventService.jcell_SELECT 'jnone) (set! MyCanvasEventService.jcell_SELECT "select"))
  MyCanvasEventService.jcell_SELECT)
(define (MyCanvasEventService.jsetstatic_SELECT value) (set! MyCanvasEventService.jcell_SELECT value))

(define MyCanvasEventService.jcell_ROTATE 'jnone)
(define (MyCanvasEventService.jstatic_ROTATE)
  (when (eq? MyCanvasEventService.jcell_ROTATE 'jnone) (set! MyCanvasEventService.jcell_ROTATE "rotate"))
  MyCanvasEventService.jcell_ROTATE)
(define (MyCanvasEventService.jsetstatic_ROTATE value) (set! MyCanvasEventService.jcell_ROTATE value))

(define MyCanvasEventService.jcell_EXPLODE 'jnone)
(define (MyCanvasEventService.jstatic_EXPLODE)
  (when (eq? MyCanvasEventService.jcell_EXPLODE 'jnone) (set! MyCanvasEventService.jcell_EXPLODE "explode"))
  MyCanvasEventService.jcell_EXPLODE)
(define (MyCanvasEventService.jsetstatic_EXPLODE value) (set! MyCanvasEventService.jcell_EXPLODE value))

(define MyCanvasEventService.jcell_AUTOEXPLODE 'jnone)
(define (MyCanvasEventService.jstatic_AUTOEXPLODE)
  (when (eq? MyCanvasEventService.jcell_AUTOEXPLODE 'jnone) (set! MyCanvasEventService.jcell_AUTOEXPLODE "autoExplode"))
  MyCanvasEventService.jcell_AUTOEXPLODE)
(define (MyCanvasEventService.jsetstatic_AUTOEXPLODE value) (set! MyCanvasEventService.jcell_AUTOEXPLODE value))

(define MyCanvasEventService.jcell_CENTER 'jnone)
(define (MyCanvasEventService.jstatic_CENTER)
  (when (eq? MyCanvasEventService.jcell_CENTER 'jnone) (set! MyCanvasEventService.jcell_CENTER "center"))
  MyCanvasEventService.jcell_CENTER)
(define (MyCanvasEventService.jsetstatic_CENTER value) (set! MyCanvasEventService.jcell_CENTER value))

(define (MyCanvasEventService.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MyCanvasEventService.jnew_0)
  (define this (new MyCanvasEventService% [jclass "MyCanvasEventService"]))
  (MyCanvasEventService.jinit_0 this)
  this)

(define (MyCanvasEventService.jm_addListener_1 _listener)
    (let ()
      (let/ec jreturn
        (JR.send (MyCanvasEventService.jstatic_listenerList) jm_add_2 (JR.javaClass _listener) _listener))))

(define (MyCanvasEventService.jm_removeListener_1 _listener)
    (let ()
      (let/ec jreturn
        (JR.send (MyCanvasEventService.jstatic_listenerList) jm_remove_2 (JR.javaClass _listener) _listener))))

(define (MyCanvasEventService.jm_fire_1 _evt)
    (let ([_listeners JR.null][_i JR.null])
      (let/ec jreturn
        (set! _listeners (JR.send (MyCanvasEventService.jstatic_listenerList) jm_getListenerList_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _listeners))
                (let/ec jcontinue
            (when (eq? (vector-ref _listeners _i) (JR.javaClass (vector-ref _listeners (JR.i32 (+ _i 1)))))
                (begin
                (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyCanvasEventService.jstatic_DELETE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_delete_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyCanvasEventService.jstatic_DUPLICATE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_duplicate_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyCanvasEventService.jstatic_SELECT)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_select_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyCanvasEventService.jstatic_ROTATE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_rotate_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyCanvasEventService.jstatic_EXPLODE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_explode_1 _evt))
                    (if (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyCanvasEventService.jstatic_AUTOEXPLODE)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_autoExplode_1 _evt))
                    (when (eq? (JR.send (JR.send _evt jm_getCommand_0) jm_compareTo_1 (MyCanvasEventService.jstatic_CENTER)) 0)
                    (begin
                    (JR.send (vector-ref _listeners (JR.i32 (+ _i 1))) jm_center_1 _evt))))))))))))
                (set! _i (JR.i32 (+ _i 2))) (jloop))))))))



