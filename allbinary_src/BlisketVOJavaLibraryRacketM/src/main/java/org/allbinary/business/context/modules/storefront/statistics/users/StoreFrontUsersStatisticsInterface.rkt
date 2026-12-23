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
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

;import org.allbinary.business.user.commerce.money.Money;
(define StoreFrontUsersStatisticsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface")
    (define/public (jm_getNumberOfUsers_0)
      (raise (JR.newException "AbstractMethodError" "getNumberOfUsers")))
    (define/public (jm_getNumberOfUsersByRole_1 _role)
      (raise (JR.newException "AbstractMethodError" "getNumberOfUsersByRole")))))
(define (StoreFrontUsersStatisticsInterface.jclassValue) StoreFrontUsersStatisticsInterface%)
(JR.registerType "StoreFrontUsersStatisticsInterface" StoreFrontUsersStatisticsInterface%)

(define (StoreFrontUsersStatisticsInterface.jinit_0 this)
  (void))
(define (StoreFrontUsersStatisticsInterface.jnew_0)
  (define this (new StoreFrontUsersStatisticsInterface% [jclass "StoreFrontUsersStatisticsInterface"]))
  (StoreFrontUsersStatisticsInterface.jinit_0 this)
  this)



