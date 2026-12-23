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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Color.rkt"
  "../../../../../../java/awt/Graphics.rkt"
  "../../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../../java/awt/event/MouseEvent.rkt"
  "../../../../../../java/lang/Double.rkt")
(provide (all-defined-out))

(define GraphicItemInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_setColor_1 _color)
      (raise (JR.newException "AbstractMethodError" "setColor")))
    (define/public (jm_getTreeNode_0)
      (raise (JR.newException "AbstractMethodError" "getTreeNode")))
    (define/public (jm_getPointsInterface_0)
      (raise (JR.newException "AbstractMethodError" "getPointsInterface")))
    (define/public (jm_setPointsInterface_1 _points)
      (raise (JR.newException "AbstractMethodError" "setPointsInterface")))
    (define/public (jm_isValid_0)
      (raise (JR.newException "AbstractMethodError" "isValid")))
    (define/public (jm_isActive_0)
      (raise (JR.newException "AbstractMethodError" "isActive")))
    (define/public (jm_deactivate_0)
      (raise (JR.newException "AbstractMethodError" "deactivate")))
    (define/public (jm_activate_0)
      (raise (JR.newException "AbstractMethodError" "activate")))
    (define/public (jm_setFulcrumPoint_1 _point)
      (raise (JR.newException "AbstractMethodError" "setFulcrumPoint")))
    (define/public (jm_translate_2 _x _y)
      (raise (JR.newException "AbstractMethodError" "translate")))
    (define/public (jm_setRotate_1 _theta)
      (raise (JR.newException "AbstractMethodError" "setRotate")))
    (define/public (jm_addRotate_1 _theta)
      (raise (JR.newException "AbstractMethodError" "addRotate")))
    (define/public (jm_setAngle_1 _angle)
      (raise (JR.newException "AbstractMethodError" "setAngle")))
    (define/public (jm_addAngle_1 _angle)
      (raise (JR.newException "AbstractMethodError" "addAngle")))
    (define/public (jm_getAngle_0)
      (raise (JR.newException "AbstractMethodError" "getAngle")))
    (define/public (jm_paint_5 _g _canvasAngle _dimension _x _y)
      (raise (JR.newException "AbstractMethodError" "paint")))
    (define/public (jm_toDom_1 _canvasDom)
      (raise (JR.newException "AbstractMethodError" "toDom")))
    (define/public (jm_removePoint_0)
      (raise (JR.newException "AbstractMethodError" "removePoint")))
    (define/public (jm_addPoint_1 _point)
      (raise (JR.newException "AbstractMethodError" "addPoint")))
    (define/public (jm_mouseClicked_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
      (raise (JR.newException "AbstractMethodError" "mouseClicked")))
    (define/public (jm_mouseEntered_1 _mouseEvent)
      (raise (JR.newException "AbstractMethodError" "mouseEntered")))
    (define/public (jm_mouseExited_1 _mouseEvent)
      (raise (JR.newException "AbstractMethodError" "mouseExited")))
    (define/public (jm_mousePressed_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
      (raise (JR.newException "AbstractMethodError" "mousePressed")))
    (define/public (jm_mouseReleased_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
      (raise (JR.newException "AbstractMethodError" "mouseReleased")))
    (define/public (jm_mouseDragged_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
      (raise (JR.newException "AbstractMethodError" "mouseDragged")))
    (define/public (jm_mouseMoved_3 _mouseEvent _xPixelsPerCell _yPixelsPerCell)
      (raise (JR.newException "AbstractMethodError" "mouseMoved")))
    (define/public (jm_keyPressed_1 _keyEvent)
      (raise (JR.newException "AbstractMethodError" "keyPressed")))
    (define/public (jm_keyReleased_1 _keyEvent)
      (raise (JR.newException "AbstractMethodError" "keyReleased")))
    (define/public (jm_keyTyped_1 _keyEvent)
      (raise (JR.newException "AbstractMethodError" "keyTyped")))
    (define/public (jm_duplicate_0)
      (raise (JR.newException "AbstractMethodError" "duplicate")))))
(define (GraphicItemInterface.jclassValue) GraphicItemInterface%)
(JR.registerType "GraphicItemInterface" GraphicItemInterface%)

(define (GraphicItemInterface.jinit_0 this)
  (void))
(define (GraphicItemInterface.jnew_0)
  (define this (new GraphicItemInterface% [jclass "GraphicItemInterface"]))
  (GraphicItemInterface.jinit_0 this)
  this)



