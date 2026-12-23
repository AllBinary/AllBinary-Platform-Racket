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
;; package org.allbinary.collision

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/awt/Rectangle.rkt")
(provide (all-defined-out))

(define RectangleCollisionUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.collision.RectangleCollisionUtil")))
(define (RectangleCollisionUtil.jclassValue) RectangleCollisionUtil%)
(JR.registerType "RectangleCollisionUtil" RectangleCollisionUtil%)

(define (RectangleCollisionUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (RectangleCollisionUtil.jnew_0)
  (define this (new RectangleCollisionUtil% [jclass "RectangleCollisionUtil"]))
  (RectangleCollisionUtil.jinit_0 this)
  this)

(define (RectangleCollisionUtil.jm_isCollision_2 jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "Rectangle") (JR.namedInstance? jp2 "GPoint"))
         ((lambda (_rectangle _point)
    (let ()
      (let/ec jreturn
        (if (or (or (or (> (JR.send _point jm_getX_0) (JR.i32 (+ (JR.castIntegral 'INT (JR.get-field f_x _rectangle)) (JR.send _rectangle jm_getWidth_0)))) (> (JR.send _point jm_getY_0) (JR.i32 (+ (JR.castIntegral 'INT (JR.get-field f_y _rectangle)) (JR.send _rectangle jm_getHeight_0))))) (< (JR.send _point jm_getX_0) (JR.get-field f_x _rectangle))) (< (JR.send _point jm_getY_0) (JR.get-field f_y _rectangle)))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t)))))) jp1 jp2)]
        [else
         ((lambda (_rectangle1 _rectangle2)
    (let ()
      (let/ec jreturn
        (jreturn (RectangleCollisionUtil.jm_isCollision_8 (JR.get-field f_x _rectangle1) (JR.get-field f_y _rectangle1) (JR.i32 (+ (JR.get-field f_x _rectangle1) (JR.get-field f_width _rectangle1))) (JR.i32 (+ (JR.get-field f_y _rectangle1) (JR.get-field f_height _rectangle1))) (JR.get-field f_x _rectangle2) (JR.get-field f_y _rectangle2) (JR.i32 (+ (JR.get-field f_x _rectangle2) (JR.get-field f_width _rectangle2))) (JR.i32 (+ (JR.get-field f_y _rectangle2) (JR.get-field f_height _rectangle2)))))))) jp1 jp2)]))

(define (RectangleCollisionUtil.jm_isCollision_8 _rectX1 _rectY1 _rectX2 _rectY2 _rect2X1 _rect2Y1 _rect2X2 _rect2Y2)
    (let ()
      (let/ec jreturn
        (if (or (or (or (>= _rect2X1 _rectX2) (>= _rect2Y1 _rectY2)) (<= _rect2X2 _rectX1)) (<= _rect2Y2 _rectY1))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))



