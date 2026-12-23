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
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../java/util/Set.rkt"
  "../../../../../../../../java/lang/Long.rkt"
  "./StoreFrontUsersStatisticsInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./StoreFrontUsersStatisticsData.rkt" (StoreFrontUsersStatisticsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./StoreFrontUsersStatisticsInterface.rkt"))

(define StoreFrontUsersStatistics%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics")
    (field [f_totalNumberOfUsers JR.null])
    (field [f_totalUsersByRoleHashMap JR.null])
    (define/public (jm_getNewTotal_1 _userRole)
    (let ([_numberOfUsersForRoleLong JR.null])
      (let/ec jreturn
        (set! _numberOfUsersForRoleLong (JR.send (JR.get-field f_totalUsersByRoleHashMap this) jm_get_1 _userRole))
        (when (JR.null? _numberOfUsersForRoleLong)
            (begin
            (set! _numberOfUsersForRoleLong 0)))
        (jreturn (JR.i32 (+ (JR.i64 (JR.toIntegral _numberOfUsersForRoleLong)) 1))))))
    (define/public (jm_getNumberOfUsers_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalNumberOfUsers this)))))
    (define/public (jm_getNumberOfUsersByRole_1 _role)
    (let ([_totalForRole JR.null])
      (let/ec jreturn
        (set! _totalForRole (JR.send (JR.get-field f_totalUsersByRoleHashMap this) jm_get_1 _role))
        (jreturn _totalForRole))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_setOfUserRoles JR.null][_nextUserRole JR.null][_userRoleArray JR.null][_size JR.null][_totalForRole JR.null][_index JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NUMBEROFUSERS (StoreFrontUsersStatisticsData.jm_getInstance_0)) (JR.str (JR.send this jm_getNumberOfUsers_0)))
        (set! _setOfUserRoles (JR.send (JR.get-field f_totalUsersByRoleHashMap this) jm_keySet_0))
        (set! _nextUserRole JR.null)
        (set! _userRoleArray (JR.send _setOfUserRoles jm_toArray_0))
        (set! _size (JR.length _userRoleArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextUserRole (vector-ref _userRoleArray _index))
            (set! _totalForRole (JR.send (JR.get-field f_totalUsersByRoleHashMap this) jm_get_1 _nextUserRole))
            (JR.send _hashMap jm_put_2 (JR.send _nextUserRole jm_toString_0) (JR.str _totalForRole)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _hashMap))))
    (define/public (jm_toVector_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (StoreFrontUsersStatistics.jclassValue) StoreFrontUsersStatistics%)
(JR.registerType "StoreFrontUsersStatistics" StoreFrontUsersStatistics%)

(define (StoreFrontUsersStatistics.jinit_1 this _storeFrontInterface)
    
    
    (let ([_userEntityInterface JR.null][_userVector JR.null][_size JR.null][_userInterface JR.null][_nextUserRole JR.null][_currentNumberOfUsersForRole JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_totalUsersByRoleHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _userEntityInterface (UserEntityFactory.jm_getInstance_0))
        (set! _userVector (JR.send _userEntityInterface jm_getCustomers_0))
        (JR.set-field! f_totalNumberOfUsers this (JR.send _userVector jm_size_0))
        (set! _size (JR.send _userVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _userInterface (JR.send _userVector jm_get_1 _index))
            (set! _nextUserRole (JR.send _userInterface jm_getRole_0))
            (set! _currentNumberOfUsersForRole (JR.send this jm_getNewTotal_1 _nextUserRole))
            (JR.send (JR.get-field f_totalUsersByRoleHashMap this) jm_put_2 _nextUserRole _currentNumberOfUsersForRole))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (StoreFrontUsersStatistics.jnew_1 _storeFrontInterface)
  (define this (new StoreFrontUsersStatistics% [jclass "StoreFrontUsersStatistics"]))
  (StoreFrontUsersStatistics.jinit_1 this _storeFrontInterface)
  this)



