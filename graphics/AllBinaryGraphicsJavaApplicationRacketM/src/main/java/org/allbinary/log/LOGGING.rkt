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
;; package org.allbinary.log

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define LOGGING%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.log.LOGGING")
    (field [f_name JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (LOGGING.jclassValue) LOGGING%)
(JR.registerType "LOGGING" LOGGING%)

(define LOGGING.jcell_logging 'jnone)
(define (LOGGING.jstatic_logging)
  (when (eq? LOGGING.jcell_logging 'jnone) (set! LOGGING.jcell_logging (BasicArrayListD.jnew_0)))
  LOGGING.jcell_logging)
(define (LOGGING.jsetstatic_logging value) (set! LOGGING.jcell_logging value))

(define LOGGING.jcell_GRAPHICSPAINT 'jnone)
(define (LOGGING.jstatic_GRAPHICSPAINT)
  (when (eq? LOGGING.jcell_GRAPHICSPAINT 'jnone) (set! LOGGING.jcell_GRAPHICSPAINT (LOGGING.jnew_1 "Graphics Paint")))
  LOGGING.jcell_GRAPHICSPAINT)
(define (LOGGING.jsetstatic_GRAPHICSPAINT value) (set! LOGGING.jcell_GRAPHICSPAINT value))

(define LOGGING.jcell_GRAPHICSCREATION 'jnone)
(define (LOGGING.jstatic_GRAPHICSCREATION)
  (when (eq? LOGGING.jcell_GRAPHICSCREATION 'jnone) (set! LOGGING.jcell_GRAPHICSCREATION (LOGGING.jnew_1 "Graphics Creation")))
  LOGGING.jcell_GRAPHICSCREATION)
(define (LOGGING.jsetstatic_GRAPHICSCREATION value) (set! LOGGING.jcell_GRAPHICSCREATION value))

(define LOGGING.jcell_GRAPHICSDELETION 'jnone)
(define (LOGGING.jstatic_GRAPHICSDELETION)
  (when (eq? LOGGING.jcell_GRAPHICSDELETION 'jnone) (set! LOGGING.jcell_GRAPHICSDELETION (LOGGING.jnew_1 "Graphics Deletion")))
  LOGGING.jcell_GRAPHICSDELETION)
(define (LOGGING.jsetstatic_GRAPHICSDELETION value) (set! LOGGING.jcell_GRAPHICSDELETION value))

(define LOGGING.jcell_LOADINGERROR 'jnone)
(define (LOGGING.jstatic_LOADINGERROR)
  (when (eq? LOGGING.jcell_LOADINGERROR 'jnone) (set! LOGGING.jcell_LOADINGERROR (LOGGING.jnew_1 "Loading Error")))
  LOGGING.jcell_LOADINGERROR)
(define (LOGGING.jsetstatic_LOADINGERROR value) (set! LOGGING.jcell_LOADINGERROR value))

(define LOGGING.jcell_MENUEVENT 'jnone)
(define (LOGGING.jstatic_MENUEVENT)
  (when (eq? LOGGING.jcell_MENUEVENT 'jnone) (set! LOGGING.jcell_MENUEVENT (LOGGING.jnew_1 "Menu Action Event")))
  LOGGING.jcell_MENUEVENT)
(define (LOGGING.jsetstatic_MENUEVENT value) (set! LOGGING.jcell_MENUEVENT value))

(define LOGGING.jcell_MOUSEEVENT 'jnone)
(define (LOGGING.jstatic_MOUSEEVENT)
  (when (eq? LOGGING.jcell_MOUSEEVENT 'jnone) (set! LOGGING.jcell_MOUSEEVENT (LOGGING.jnew_1 "Mouse Action Event")))
  LOGGING.jcell_MOUSEEVENT)
(define (LOGGING.jsetstatic_MOUSEEVENT value) (set! LOGGING.jcell_MOUSEEVENT value))

(define LOGGING.jcell_KEYEVENT 'jnone)
(define (LOGGING.jstatic_KEYEVENT)
  (when (eq? LOGGING.jcell_KEYEVENT 'jnone) (set! LOGGING.jcell_KEYEVENT (LOGGING.jnew_1 "Keyboard Action Event")))
  LOGGING.jcell_KEYEVENT)
(define (LOGGING.jsetstatic_KEYEVENT value) (set! LOGGING.jcell_KEYEVENT value))

(define LOGGING.jcell_ACTIONEVENT 'jnone)
(define (LOGGING.jstatic_ACTIONEVENT)
  (when (eq? LOGGING.jcell_ACTIONEVENT 'jnone) (set! LOGGING.jcell_ACTIONEVENT (LOGGING.jnew_1 "Action Event")))
  LOGGING.jcell_ACTIONEVENT)
(define (LOGGING.jsetstatic_ACTIONEVENT value) (set! LOGGING.jcell_ACTIONEVENT value))

(define LOGGING.jcell_ADJUSTMENTEVENT 'jnone)
(define (LOGGING.jstatic_ADJUSTMENTEVENT)
  (when (eq? LOGGING.jcell_ADJUSTMENTEVENT 'jnone) (set! LOGGING.jcell_ADJUSTMENTEVENT (LOGGING.jnew_1 "Adjustment Action Event")))
  LOGGING.jcell_ADJUSTMENTEVENT)
(define (LOGGING.jsetstatic_ADJUSTMENTEVENT value) (set! LOGGING.jcell_ADJUSTMENTEVENT value))

(define LOGGING.jcell_COMPONENTEVENT 'jnone)
(define (LOGGING.jstatic_COMPONENTEVENT)
  (when (eq? LOGGING.jcell_COMPONENTEVENT 'jnone) (set! LOGGING.jcell_COMPONENTEVENT (LOGGING.jnew_1 "Component Action Event")))
  LOGGING.jcell_COMPONENTEVENT)
(define (LOGGING.jsetstatic_COMPONENTEVENT value) (set! LOGGING.jcell_COMPONENTEVENT value))

(define LOGGING.jcell_CONTAINEREVENT 'jnone)
(define (LOGGING.jstatic_CONTAINEREVENT)
  (when (eq? LOGGING.jcell_CONTAINEREVENT 'jnone) (set! LOGGING.jcell_CONTAINEREVENT (LOGGING.jnew_1 "Container Action Event")))
  LOGGING.jcell_CONTAINEREVENT)
(define (LOGGING.jsetstatic_CONTAINEREVENT value) (set! LOGGING.jcell_CONTAINEREVENT value))

(define LOGGING.jcell_FOCUSEVENT 'jnone)
(define (LOGGING.jstatic_FOCUSEVENT)
  (when (eq? LOGGING.jcell_FOCUSEVENT 'jnone) (set! LOGGING.jcell_FOCUSEVENT (LOGGING.jnew_1 "Focus Action Event")))
  LOGGING.jcell_FOCUSEVENT)
(define (LOGGING.jsetstatic_FOCUSEVENT value) (set! LOGGING.jcell_FOCUSEVENT value))

(define LOGGING.jcell_HIERARCHYEVENT 'jnone)
(define (LOGGING.jstatic_HIERARCHYEVENT)
  (when (eq? LOGGING.jcell_HIERARCHYEVENT 'jnone) (set! LOGGING.jcell_HIERARCHYEVENT (LOGGING.jnew_1 "Hierarchy Action Event")))
  LOGGING.jcell_HIERARCHYEVENT)
(define (LOGGING.jsetstatic_HIERARCHYEVENT value) (set! LOGGING.jcell_HIERARCHYEVENT value))

(define LOGGING.jcell_INPUTEVENT 'jnone)
(define (LOGGING.jstatic_INPUTEVENT)
  (when (eq? LOGGING.jcell_INPUTEVENT 'jnone) (set! LOGGING.jcell_INPUTEVENT (LOGGING.jnew_1 "Input Action Event")))
  LOGGING.jcell_INPUTEVENT)
(define (LOGGING.jsetstatic_INPUTEVENT value) (set! LOGGING.jcell_INPUTEVENT value))

(define LOGGING.jcell_INVOCATIONEVENT 'jnone)
(define (LOGGING.jstatic_INVOCATIONEVENT)
  (when (eq? LOGGING.jcell_INVOCATIONEVENT 'jnone) (set! LOGGING.jcell_INVOCATIONEVENT (LOGGING.jnew_1 "Invocation Action Event")))
  LOGGING.jcell_INVOCATIONEVENT)
(define (LOGGING.jsetstatic_INVOCATIONEVENT value) (set! LOGGING.jcell_INVOCATIONEVENT value))

(define LOGGING.jcell_ITEMEVENT 'jnone)
(define (LOGGING.jstatic_ITEMEVENT)
  (when (eq? LOGGING.jcell_ITEMEVENT 'jnone) (set! LOGGING.jcell_ITEMEVENT (LOGGING.jnew_1 "Item Action Event")))
  LOGGING.jcell_ITEMEVENT)
(define (LOGGING.jsetstatic_ITEMEVENT value) (set! LOGGING.jcell_ITEMEVENT value))

(define LOGGING.jcell_PAINTEVENT 'jnone)
(define (LOGGING.jstatic_PAINTEVENT)
  (when (eq? LOGGING.jcell_PAINTEVENT 'jnone) (set! LOGGING.jcell_PAINTEVENT (LOGGING.jnew_1 "Paint Action Event")))
  LOGGING.jcell_PAINTEVENT)
(define (LOGGING.jsetstatic_PAINTEVENT value) (set! LOGGING.jcell_PAINTEVENT value))

(define LOGGING.jcell_TEXTEVENT 'jnone)
(define (LOGGING.jstatic_TEXTEVENT)
  (when (eq? LOGGING.jcell_TEXTEVENT 'jnone) (set! LOGGING.jcell_TEXTEVENT (LOGGING.jnew_1 "Text Action Event")))
  LOGGING.jcell_TEXTEVENT)
(define (LOGGING.jsetstatic_TEXTEVENT value) (set! LOGGING.jcell_TEXTEVENT value))

(define LOGGING.jcell_WINDOWEVENT 'jnone)
(define (LOGGING.jstatic_WINDOWEVENT)
  (when (eq? LOGGING.jcell_WINDOWEVENT 'jnone) (set! LOGGING.jcell_WINDOWEVENT (LOGGING.jnew_1 "Window Action Event")))
  LOGGING.jcell_WINDOWEVENT)
(define (LOGGING.jsetstatic_WINDOWEVENT value) (set! LOGGING.jcell_WINDOWEVENT value))

(define (LOGGING.jinit_1 this _value)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value)
        (JR.send (LOGGING.jstatic_logging) jm_add_1 _value))))
(define (LOGGING.jnew_1 _value)
  (define this (new LOGGING% [jclass "LOGGING"]))
  (LOGGING.jinit_1 this _value)
  this)

(define (LOGGING.jm_contains_1 _logType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (LOGGING.jstatic_logging) jm_contains_1 (JR.send _logType jm_toString_0))))))



