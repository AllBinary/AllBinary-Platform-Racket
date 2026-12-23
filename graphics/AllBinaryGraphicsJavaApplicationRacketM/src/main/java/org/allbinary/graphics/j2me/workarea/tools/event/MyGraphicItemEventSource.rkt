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
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MyGraphicItemEventSource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource")
    (field [f_command JR.null])
    (field [f_treeNode JR.null])
    (field [f_angle 0.0])
    (define/public (jm_getCommand_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_command this)))))
    (define/public (jm_getTreeNode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_treeNode this)))))
    (define/public (jm_getAngle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angle this)))))
    (define/public (jm_setAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_angle this _angle))))))
(define (MyGraphicItemEventSource.jclassValue) MyGraphicItemEventSource%)
(JR.registerType "MyGraphicItemEventSource" MyGraphicItemEventSource%)

(define (MyGraphicItemEventSource.jinit_2 this _command _treeNode)
    
    
    (set-field! f_angle this 0.0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command)
        (JR.set-field! f_treeNode this _treeNode))))
(define (MyGraphicItemEventSource.jnew_2 _command _treeNode)
  (define this (new MyGraphicItemEventSource% [jclass "MyGraphicItemEventSource"]))
  (MyGraphicItemEventSource.jinit_2 this _command _treeNode)
  this)

(define (MyGraphicItemEventSource.jinit_3 this _command _angle _treeNode)
    
    
    (set-field! f_angle this 0.0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command)
        (JR.set-field! f_treeNode this _treeNode)
        (JR.send this jm_setAngle_1 _angle))))
(define (MyGraphicItemEventSource.jnew_3 _command _angle _treeNode)
  (define this (new MyGraphicItemEventSource% [jclass "MyGraphicItemEventSource"]))
  (MyGraphicItemEventSource.jinit_3 this _command _angle _treeNode)
  this)



