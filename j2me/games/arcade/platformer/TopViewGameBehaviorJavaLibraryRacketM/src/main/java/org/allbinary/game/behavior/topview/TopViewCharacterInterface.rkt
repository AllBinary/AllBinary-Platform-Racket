#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TopViewCharacterInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.TopViewCharacterInterface")
    (define/public (jm_terrainMove_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y)
      (raise (JR.newException "AbstractMethodError" "terrainMove")))
    (define/public (jm_terrainEvent_5 _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "terrainEvent")))
    (define/public (jm_move_0)
      (raise (JR.newException "AbstractMethodError" "move")))
    (define/public (jm_upp_0)
      (raise (JR.newException "AbstractMethodError" "upp")))
    (define/public (jm_leftp_0)
      (raise (JR.newException "AbstractMethodError" "leftp")))
    (define/public (jm_rightp_0)
      (raise (JR.newException "AbstractMethodError" "rightp")))
    (define/public (jm_reset_0)
      (raise (JR.newException "AbstractMethodError" "reset")))))
(define (TopViewCharacterInterface.jclassValue) TopViewCharacterInterface%)
(JR.registerType "TopViewCharacterInterface" TopViewCharacterInterface%)

(define (TopViewCharacterInterface.jinit_0 this)
  (void))
(define (TopViewCharacterInterface.jnew_0)
  (define this (new TopViewCharacterInterface% [jclass "TopViewCharacterInterface"]))
  (TopViewCharacterInterface.jinit_0 this)
  this)



