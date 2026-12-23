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
(lazy-require ["../../../../../../org/allbinary/graphics/j2me/StatusFactory.rkt" (StatusFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./GraphicItemFactory.rkt" (GraphicItemFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define ToolFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.ToolFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_selectedTool JR.null])
    (field [f_tool JR.null])
    (field [f_SELECTED_LABEL JR.null])
    (define/public (jm_setSelectedTool_1 _tool)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setSelectionTool" _e)))])
            (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 (JR.concat (JR.get-field f_SELECTED_LABEL this) _tool))
            (JR.set-field! f_tool this _tool)))))
    (define/public (jm_getSelectedToolFactory_0)
    (let ()
      (let/ec jreturn
        (JR.send (StatusFactory.jm_getInstance_0) jm_setStatus_1 (JR.concat "Tool In Use: " (JR.get-field f_tool this)))
        (if (not (JR.null? (JR.get-field f_tool this)))
            (begin
            (JR.set-field! f_selectedTool this (JR.send (GraphicItemFactory.jm_getInstance_0) jm_getInstance_1 (JR.get-field f_tool this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "New Tool: " (JR.str (JR.get-field f_selectedTool this))) this "getSelectedToolFactory")
            (jreturn (JR.get-field f_selectedTool this)))
            (begin
            (jreturn JR.null))))))))
(define (ToolFactory.jclassValue) ToolFactory%)
(JR.registerType "ToolFactory" ToolFactory%)

(define ToolFactory.jcell_instance 'jnone)
(define (ToolFactory.jstatic_instance)
  (when (eq? ToolFactory.jcell_instance 'jnone) (set! ToolFactory.jcell_instance (ToolFactory.jnew_0)))
  ToolFactory.jcell_instance)
(define (ToolFactory.jsetstatic_instance value) (set! ToolFactory.jcell_instance value))

(define (ToolFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_selectedTool this JR.null)
    (set-field! f_tool this JR.null)
    (set-field! f_SELECTED_LABEL this "Selected: ")
  (void))
(define (ToolFactory.jnew_0)
  (define this (new ToolFactory% [jclass "ToolFactory"]))
  (ToolFactory.jinit_0 this)
  this)

(define (ToolFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ToolFactory.jstatic_instance)))))



