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
;; package org.allbinary.business.user.commerce.inventory.item.permission

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PermissionItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData")))
(define (PermissionItemData.jclassValue) PermissionItemData%)
(JR.registerType "PermissionItemData" PermissionItemData%)

(define PermissionItemData.jcell_WHO 'jnone)
(define (PermissionItemData.jstatic_WHO)
  (when (eq? PermissionItemData.jcell_WHO 'jnone) (set! PermissionItemData.jcell_WHO "PERMISSIONSITEM_WHO"))
  PermissionItemData.jcell_WHO)
(define (PermissionItemData.jsetstatic_WHO value) (set! PermissionItemData.jcell_WHO value))

(define PermissionItemData.jcell_WHAT 'jnone)
(define (PermissionItemData.jstatic_WHAT)
  (when (eq? PermissionItemData.jcell_WHAT 'jnone) (set! PermissionItemData.jcell_WHAT "PERMISSIONSITEM_WHAT"))
  PermissionItemData.jcell_WHAT)
(define (PermissionItemData.jsetstatic_WHAT value) (set! PermissionItemData.jcell_WHAT value))

(define PermissionItemData.jcell_TYPE 'jnone)
(define (PermissionItemData.jstatic_TYPE)
  (when (eq? PermissionItemData.jcell_TYPE 'jnone) (set! PermissionItemData.jcell_TYPE "PERMISSIONSITEM_TYPE"))
  PermissionItemData.jcell_TYPE)
(define (PermissionItemData.jsetstatic_TYPE value) (set! PermissionItemData.jcell_TYPE value))

(define PermissionItemData.jcell_START_TIME 'jnone)
(define (PermissionItemData.jstatic_START_TIME)
  (when (eq? PermissionItemData.jcell_START_TIME 'jnone) (set! PermissionItemData.jcell_START_TIME "PERMISSIONSITEM_START_TIME"))
  PermissionItemData.jcell_START_TIME)
(define (PermissionItemData.jsetstatic_START_TIME value) (set! PermissionItemData.jcell_START_TIME value))

(define PermissionItemData.jcell_END_TIME 'jnone)
(define (PermissionItemData.jstatic_END_TIME)
  (when (eq? PermissionItemData.jcell_END_TIME 'jnone) (set! PermissionItemData.jcell_END_TIME "PERMISSIONSITEM_END_TIME"))
  PermissionItemData.jcell_END_TIME)
(define (PermissionItemData.jsetstatic_END_TIME value) (set! PermissionItemData.jcell_END_TIME value))

(define PermissionItemData.jcell_REMOTE_ADDR 'jnone)
(define (PermissionItemData.jstatic_REMOTE_ADDR)
  (when (eq? PermissionItemData.jcell_REMOTE_ADDR 'jnone) (set! PermissionItemData.jcell_REMOTE_ADDR "PERMISSIONSITEM_REMOTE_ADDR"))
  PermissionItemData.jcell_REMOTE_ADDR)
(define (PermissionItemData.jsetstatic_REMOTE_ADDR value) (set! PermissionItemData.jcell_REMOTE_ADDR value))

(define (PermissionItemData.jinit_0 this)
  (void))
(define (PermissionItemData.jnew_0)
  (define this (new PermissionItemData% [jclass "PermissionItemData"]))
  (PermissionItemData.jinit_0 this)
  this)



