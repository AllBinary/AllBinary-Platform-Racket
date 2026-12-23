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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../tags/PropertiesTag.rkt"
  "../../java/lang/Integer.rkt")
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/sql/SqlStrings.rkt" (SqlStrings.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/java/bool/BooleanUtil.rkt" (BooleanUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_BACKUP GLOBALS2.jstatic_RESTORE)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/PropertiesTag.rkt"))

(define TableTag%
  (class PropertiesTag%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.TableTag")
    (field [f_enabled JR.null])
    (field [f_tagHelperFactoryInterface JR.null])
    (field [f_tagRequestHelperFactoryInterface JR.null])
    (field [f_requestObject JR.null])
    (field [f_current JR.null])
    (field [f_total JR.null])
    (define/public (jm_setIsSelected_1 _enabled)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_enabled this _enabled))))
    (define/public (jm_isEnabled_0)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.get-field f_enabled this)))
            (begin
            (when (or (JR.send (BooleanUtil.jm_getInstance_0) jm_getFromString_1 (JR.get-field f_enabled this)) (eq? (JR.compareTo (JR.get-field f_enabled this) "on") 0))
                (begin
                (jreturn #t)))))
        (jreturn #f))))
    (define/public (jm_setTagHelperFactory_1 _tagHelperFactoryInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tagHelperFactoryInterface this _tagHelperFactoryInterface))))
    (define/public (jm_getTagHelperFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tagHelperFactoryInterface this)))))
    (define/public (jm_setTagRequestHelperFactory_1 _tagHelperFactoryInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tagRequestHelperFactoryInterface this _tagHelperFactoryInterface))))
    (define/public (jm_getTagRequestHelperFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tagRequestHelperFactoryInterface this)))))
    (define/public (jm_setCurrent_1 _current)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_current this _current))))
    (define/public (jm_getCurrent_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_current this)))))
    (define/public (jm_setTotal_1 _total)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_total this _total))))
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_total this)))))
    (define/public (jm_drop_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to drop table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DROP (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (JR.send this jm_getTagHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "drop" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_create_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to create table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (JR.send this jm_getTagHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "create" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_restore_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to restore backup")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "restore()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (JR.send this jm_getTagHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "restore" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_backup_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to make backup")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "backup()" _e)))
            (jreturn _error)))])
            (set! _anyType (JR.send (JR.send this jm_getTagHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "backup" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (jreturn _result)))))
    (define/public (jm_insert_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to insert")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert()" _e)))
            (jreturn _error)))])
            (set! _helperClass (JR.javaClass (JR.get-field f_requestObject this)))
            (set! _method (JR.send _helperClass jm_getMethod_2 "insert" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_requestObject this) JR.null))
            (jreturn _result)))))
    (define/public (jm_delete_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to delete")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
            (jreturn _error)))])
            (set! _helperClass (JR.javaClass (JR.get-field f_requestObject this)))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_delete (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_requestObject this) JR.null))
            (jreturn _result)))))
    (define/public (jm_update_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _helperClass (JR.javaClass (JR.get-field f_requestObject this)))
            (set! _method (JR.send _helperClass jm_getMethod_2 "update" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_requestObject this) JR.null))
            (jreturn _result)))))
    (define/public (jm_doStartTag_0)
    (let ([_request JR.null][_stringBuffer JR.null][_output JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (PropertiesTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (PropertiesTag.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _request (JR.send (JR.get-field f_pageContext this) jm_getRequest_0))
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "TableTag Helper: ")
                (JR.send _stringBuffer jm_append_1 (JR.javaClass (JR.send this jm_getTagHelperFactoryInterface_0)))
                (JR.send _stringBuffer jm_append_1 " Request URI: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _request jm_getRequestURI_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (if (not (JR.null? (JR.send this jm_getTagRequestHelperFactoryInterface_0)))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TableTag RequestHelper: " (JR.javaClass (JR.send this jm_getTagRequestHelperFactoryInterface_0))) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this))))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "TableTag RequestHelper: null" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "TableTag this.getCommand(): " (JR.str (JR.send this jm_getCommand_0))) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (when (JR.send this jm_isEnabled_0)
                (begin
                (when (not (JR.null? (JR.send this jm_getCommand_0)))
                    (begin
                    (when (or (or (or (or (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT (JR.get-field f_commonStrings this))) 0) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT_INTO (SqlStrings.jm_getInstance_0))) 0)) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DELETE (JR.get-field f_commonStrings this))) 0)) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_UPDATE (JR.get-field f_commonStrings this))) 0)) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_UPDATE (SqlStrings.jm_getInstance_0))) 0))
                        (begin
                        (JR.set-field! f_requestObject this (JR.send (JR.send this jm_getTagRequestHelperFactoryInterface_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))))
                    (if (or (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT (JR.get-field f_commonStrings this))) 0) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT_INTO (SqlStrings.jm_getInstance_0))) 0))
                        (begin
                        (JR.send this jm_insert_0))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DELETE (JR.get-field f_commonStrings this))) 0)
                        (begin
                        (JR.send this jm_delete_0))
                        (when (or (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_UPDATE (JR.get-field f_commonStrings this))) 0) (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_UPDATE (SqlStrings.jm_getInstance_0))) 0))
                        (begin
                        (JR.send this jm_update_0)))))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_BACKUP)) 0)
                        (begin
                        (set! _output (JR.send this jm_backup_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />"))))
                        (jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_RESTORE)) 0)
                        (begin
                        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 "current" (JR.send this jm_getCurrent_0))
                        (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 "total" (JR.send this jm_getTotal_0))
                        (set! _output (JR.send this jm_restore_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />"))))
                        (jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DROP (JR.get-field f_commonStrings this))) 0)
                        (begin
                        (set! _output (JR.send this jm_drop_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />"))))
                        (jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_CREATE (JR.get-field f_commonStrings this))) 0)
                        (begin
                        (set! _output (JR.send this jm_create_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />"))))
                        (jreturn (PropertiesTag.jstatic_SKIP_BODY)))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_INSERT (JR.get-field f_commonStrings this))) 0)
                        (begin
                        (set! _output (JR.send this jm_insert_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />")))))
                        (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_DELETE (JR.get-field f_commonStrings this))) 0)
                        (begin
                        (set! _output (JR.send this jm_delete_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />")))))
                        (when (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (JR.get-field f_UPDATE (JR.get-field f_commonStrings this))) 0)
                        (begin
                        (set! _output (JR.send this jm_update_0))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAGEXTRAOUTPUT (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _output "<br />"))))))))))))))))
            (jreturn (PropertiesTag.jstatic_EVAL_BODY_INCLUDE))))))))
(define (TableTag.jclassValue) TableTag%)
(JR.registerType "TableTag" TableTag%)

(JR.registerClass! TableTag% PropertiesTag% #f)

(define (TableTag.jinit_0 this)
  (PropertiesTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (TableTag.jnew_0)
  (JR.clinitChain PropertiesTag%)
  (define this (new TableTag% [jclass "TableTag"]))
  (TableTag.jinit_0 this)
  this)



