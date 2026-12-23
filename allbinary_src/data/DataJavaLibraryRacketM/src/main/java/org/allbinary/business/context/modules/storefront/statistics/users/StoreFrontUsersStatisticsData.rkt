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
;; package org.allbinary.business.context.modules.storefront.statistics.users

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontUsersStatisticsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData")
    (field [f_NAME JR.null])
    (field [f_NUMBEROFUSERS JR.null])))
(define (StoreFrontUsersStatisticsData.jclassValue) StoreFrontUsersStatisticsData%)
(JR.registerType "StoreFrontUsersStatisticsData" StoreFrontUsersStatisticsData%)

(define StoreFrontUsersStatisticsData.jcell_instance 'jnone)
(define (StoreFrontUsersStatisticsData.jstatic_instance)
  (when (eq? StoreFrontUsersStatisticsData.jcell_instance 'jnone) (set! StoreFrontUsersStatisticsData.jcell_instance (StoreFrontUsersStatisticsData.jnew_0)))
  StoreFrontUsersStatisticsData.jcell_instance)
(define (StoreFrontUsersStatisticsData.jsetstatic_instance value) (set! StoreFrontUsersStatisticsData.jcell_instance value))

(define (StoreFrontUsersStatisticsData.jinit_0 this)
    (set-field! f_NAME this "STOREFRONT_USERS_STATISTICS_NAME")
    (set-field! f_NUMBEROFUSERS this "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS")
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontUsersStatisticsData.jnew_0)
  (define this (new StoreFrontUsersStatisticsData% [jclass "StoreFrontUsersStatisticsData"]))
  (StoreFrontUsersStatisticsData.jinit_0 this)
  this)

(define (StoreFrontUsersStatisticsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontUsersStatisticsData.jstatic_instance)))))



