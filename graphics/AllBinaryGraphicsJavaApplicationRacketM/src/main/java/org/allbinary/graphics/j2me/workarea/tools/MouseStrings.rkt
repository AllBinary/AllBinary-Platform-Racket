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
;; package org.allbinary.graphics.j2me.workarea.tools

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define MouseStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.MouseStrings")
    (field [f_MOUSE_PRESSED JR.null])
    (field [f_MOUSE_RELEASED JR.null])
    (field [f_MOUSE_CLICKED JR.null])
    (field [f_MOUSE_DRAGGED JR.null])
    (field [f_MOUSE_MOVED JR.null])
    (field [f_MOUSE_PRESSED_LABEL JR.null])
    (field [f_MOUSE_RELEASED_LABEL JR.null])
    (field [f_MOUSE_CLICKED_LABEL JR.null])
    (field [f_MOUSE_DRAGGED_LABEL JR.null])
    (field [f_MOUSE_MOVED_LABEL JR.null])))
(define (MouseStrings.jclassValue) MouseStrings%)
(JR.registerType "MouseStrings" MouseStrings%)

(define MouseStrings.jcell_instance 'jnone)
(define (MouseStrings.jstatic_instance)
  (when (eq? MouseStrings.jcell_instance 'jnone) (set! MouseStrings.jcell_instance (MouseStrings.jnew_0)))
  MouseStrings.jcell_instance)
(define (MouseStrings.jsetstatic_instance value) (set! MouseStrings.jcell_instance value))

(define (MouseStrings.jinit_0 this)
    (set-field! f_MOUSE_PRESSED this "mousePressed")
    (set-field! f_MOUSE_RELEASED this "mouseReleased")
    (set-field! f_MOUSE_CLICKED this "mouseClicked")
    (set-field! f_MOUSE_DRAGGED this "mouseDragged")
    (set-field! f_MOUSE_MOVED this "mouseMoved")
    (set-field! f_MOUSE_PRESSED_LABEL this (JR.concat "MousePressed" (JR.get-field f_COLON_SEP (CommonSeps.jm_getInstance_0))))
    (set-field! f_MOUSE_RELEASED_LABEL this (JR.concat "MouseReleased" (JR.get-field f_COLON_SEP (CommonSeps.jm_getInstance_0))))
    (set-field! f_MOUSE_CLICKED_LABEL this (JR.concat "MouseClicked" (JR.get-field f_COLON_SEP (CommonSeps.jm_getInstance_0))))
    (set-field! f_MOUSE_DRAGGED_LABEL this (JR.concat "MouseDragged" (JR.get-field f_COLON_SEP (CommonSeps.jm_getInstance_0))))
    (set-field! f_MOUSE_MOVED_LABEL this (JR.concat "MouseMoved" (JR.get-field f_COLON_SEP (CommonSeps.jm_getInstance_0))))
  (void))
(define (MouseStrings.jnew_0)
  (define this (new MouseStrings% [jclass "MouseStrings"]))
  (MouseStrings.jinit_0 this)
  this)

(define (MouseStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MouseStrings.jstatic_instance)))))



