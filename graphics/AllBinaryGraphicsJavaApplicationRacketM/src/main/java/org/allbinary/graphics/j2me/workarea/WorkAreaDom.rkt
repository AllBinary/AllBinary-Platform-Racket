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
;; package org.allbinary.graphics.j2me.workarea

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/dom/DomHelper.rkt" (DomHelper.jm_getInstance_0)])
(provide (all-defined-out))

(define WorkAreaDom%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.WorkAreaDom")
    (field [f_name JR.null])
    (field [f_canvasNodeList JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getCanvasNodes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_canvasNodeList this)))))))
(define (WorkAreaDom.jclassValue) WorkAreaDom%)
(JR.registerType "WorkAreaDom" WorkAreaDom%)

(define WorkAreaDom.jcell_WORKAREA 'jnone)
(define (WorkAreaDom.jstatic_WORKAREA)
  (when (eq? WorkAreaDom.jcell_WORKAREA 'jnone) (set! WorkAreaDom.jcell_WORKAREA "workArea"))
  WorkAreaDom.jcell_WORKAREA)
(define (WorkAreaDom.jsetstatic_WORKAREA value) (set! WorkAreaDom.jcell_WORKAREA value))

(define WorkAreaDom.jcell_NAME 'jnone)
(define (WorkAreaDom.jstatic_NAME)
  (when (eq? WorkAreaDom.jcell_NAME 'jnone) (set! WorkAreaDom.jcell_NAME "name"))
  WorkAreaDom.jcell_NAME)
(define (WorkAreaDom.jsetstatic_NAME value) (set! WorkAreaDom.jcell_NAME value))

(define WorkAreaDom.jcell_FRAMES 'jnone)
(define (WorkAreaDom.jstatic_FRAMES)
  (when (eq? WorkAreaDom.jcell_FRAMES 'jnone) (set! WorkAreaDom.jcell_FRAMES "frames"))
  WorkAreaDom.jcell_FRAMES)
(define (WorkAreaDom.jsetstatic_FRAMES value) (set! WorkAreaDom.jcell_FRAMES value))

(define (WorkAreaDom.jinit_1 this _document)
    
    
    (let ([_workAreaNodeList JR.null][_numberOfworkAreas JR.null][_numberOfNodes JR.null][_nameNode JR.null][_nameTextNode JR.null])
      (let/ec jreturn
        (set! _workAreaNodeList (JR.send _document jm_getElementsByTagName_1 (WorkAreaDom.jstatic_WORKAREA)))
        (if (not (JR.null? _workAreaNodeList))
            (begin
            (set! _numberOfworkAreas (JR.send _workAreaNodeList jm_getLength_0))
            (if (= _numberOfworkAreas 1)
                (begin
                (set! _numberOfNodes (JR.send _workAreaNodeList jm_getLength_0))
                (set! _nameNode (JR.send (DomHelper.jm_getInstance_0) jm_searchNodeList_2 (WorkAreaDom.jstatic_NAME) (JR.send (JR.send _workAreaNodeList jm_item_1 0) jm_getChildNodes_0)))
                (set! _nameTextNode (JR.send _nameNode jm_getFirstChild_0))
                (JR.set-field! f_name this (JR.send _nameTextNode jm_getNodeValue_0)))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Wrong Number of WorkAreas: " (JR.str _numberOfworkAreas))))))
            (JR.set-field! f_canvasNodeList this (JR.send (DomHelper.jm_getInstance_0) jm_getChildrenWithoutTextNodes_2 (WorkAreaDom.jstatic_FRAMES) (JR.send (JR.send _workAreaNodeList jm_item_1 0) jm_getChildNodes_0))))
            (begin
            (raise (JR.newException "Exception" "workArea Node Not Found")))))))
(define (WorkAreaDom.jnew_1 _document)
  (define this (new WorkAreaDom% [jclass "WorkAreaDom"]))
  (WorkAreaDom.jinit_1 this _document)
  this)



