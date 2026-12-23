#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SensorAction%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.SensorAction")
    (field [f_name JR.null])))
(define (SensorAction.jclassValue) SensorAction%)
(JR.registerType "SensorAction" SensorAction%)

(define (SensorAction.jinit_1 this _name)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (SensorAction.jnew_1 _name)
  (define this (new SensorAction% [jclass "SensorAction"]))
  (SensorAction.jinit_1 this _name)
  this)



