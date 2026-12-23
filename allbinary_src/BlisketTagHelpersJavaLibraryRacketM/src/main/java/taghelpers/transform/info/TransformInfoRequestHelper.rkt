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
;; package taghelpers.transform.info

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../admin/taghelpers/ModifyTable.rkt")
(lazy-require ["../../../org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.rkt" (TransformInfoEntityBuilder.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreNoManipulation.rkt" (TransformInfoHttpStoreNoManipulation.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../admin/taghelpers/ModifyTable.rkt"))

(define TransformInfoRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.transform.info.TransformInfoRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_transformInfoInterface JR.null])
    (define/override (jm_update_0)
    (let ([_success JR.null][_hashMapData JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update storefronts table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "Updated Successfully")
            (set! _hashMapData (JR.send (JR.get-field f_transformInfoInterface this) jm_toHashMap_0))
            (JR.send (TransformInfoEntityBuilder.jm_getInstance_0) jm_update_1 _hashMapData)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))
    (define/override (jm_insert_0)
    (let ([_success JR.null][_values JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add storefronts table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert()" _e)))
            (jreturn _error)))])
            (set! _success "Added TransformInfo Successfully")
            (set! _values (JR.send (JR.get-field f_transformInfoInterface this) jm_toVector_0))
            (JR.send (TransformInfoEntityBuilder.jm_getInstance_0) jm_insert_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to delete storefronts table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
            (jreturn _error)))])
            (set! _success "Delete Successfully")
            (JR.send (TransformInfoEntityBuilder.jm_getInstance_0) jm_delete_1 (JR.send (JR.get-field f_transformInfoInterface this) jm_getKey_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn _success)))))))
(define (TransformInfoRequestHelper.jclassValue) TransformInfoRequestHelper%)
(JR.registerType "TransformInfoRequestHelper" TransformInfoRequestHelper%)

(JR.registerClass! TransformInfoRequestHelper% ModifyTable% #f)

(define (TransformInfoRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this (TransformInfoHttpStoreNoManipulation.jnew_2 _propertiesHashMap _pageContext)))))
(define (TransformInfoRequestHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new TransformInfoRequestHelper% [jclass "TransformInfoRequestHelper"]))
  (TransformInfoRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



