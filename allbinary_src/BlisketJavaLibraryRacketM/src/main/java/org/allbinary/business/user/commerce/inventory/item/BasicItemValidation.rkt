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
;; package org.allbinary.business.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/sql/AbSqlData.rkt" (AbSqlData.jstatic_MAXBLOB AbSqlData.jstatic_MAXSTRING AbSqlData.jstatic_MAXNUM)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))

(define BasicItemValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation")
    (field [f_logUtil JR.null])
    (field [f_MAXWEIGHT 0])
    (field [f_MAXPRICE 0])
    (field [f_itemInterface JR.null])
    (define/override (jm_isValid_0)
    (let ([_stringValidationUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getId_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getId_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getId_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getId_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getId_0))))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0))))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0))))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0) 'jm_length_0) (JR.get-field f_MAXWEIGHT this)))
                (begin
                (jreturn #f)))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0))))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getEnabled_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getEnabled_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getEnabled_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getNewOrUsed_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNewOrUsed_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNewOrUsed_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getSummary_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSummary_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSummary_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getDescription_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDescription_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDescription_0) 'jm_length_0) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getKeywords_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getKeywords_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getKeywords_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getType_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getType_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getType_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (jreturn #f)))
            (when (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getPrice_0)) (not (JR.send (JR.send (JR.get-field f_itemInterface this) jm_getPrice_0) jm_isValid_0)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getCustoms_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCustoms_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCustoms_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getGroups_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getGroups_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getGroups_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getOptions_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getOptions_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getOptions_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getPermissions_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getPermissions_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getPermissions_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getSpecials_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSpecials_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSpecials_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (jreturn #f)))
            (jreturn #t)))))
    (define/override (jm_validationInfo_0)
    (let ([_stringBuffer JR.null][_stringValidationUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getId_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getId_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getId_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Id is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getId_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getId_0))))
                (begin
                (JR.send _stringBuffer jm_append_1 "Id is invalid. Must be > 0.<br />")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Number of items is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getNumber_0))))
                (begin
                (JR.send _stringBuffer jm_append_1 "Number of items value is not a valid number.<br />")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Number in baskets is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getInBaskets_0))))
                (begin
                (JR.send _stringBuffer jm_append_1 "In Baskets value is not a valid number.<br />")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0) 'jm_length_0) (JR.get-field f_MAXWEIGHT this)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Weight value is invalid. Must be < " (JR.str (JR.get-field f_MAXWEIGHT this))) " and > 0 digits.<br />"))))
            (when (and (not (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0))) (not (JR.send _stringValidationUtil jm_isNumber_1 (JR.send (JR.get-field f_itemInterface this) jm_getWeight_0))))
                (begin
                (JR.send _stringBuffer jm_append_1 "Weight value is not a valid number.<br />")))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getEnabled_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getEnabled_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getEnabled_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "For Sale value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getNewOrUsed_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNewOrUsed_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getNewOrUsed_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "New Or Used value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getSummary_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSummary_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSummary_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Summary value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getDescription_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDescription_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDescription_0) 'jm_length_0) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Description value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXBLOB))) " and > 0 characters long.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getKeywords_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getKeywords_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getKeywords_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Keywords value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCategory_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Category value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getType_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getType_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getType_0) 'jm_length_0) (AbSqlData.jstatic_MAXSTRING)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Type value is invalid. Must be < " (JR.str (AbSqlData.jstatic_MAXSTRING))) " and > 0 characters long.<br />"))))
            (when (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getPrice_0)) (not (JR.send (JR.send (JR.get-field f_itemInterface this) jm_getPrice_0) jm_isValid_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Price value is invalid. Must be < " (JR.str (JR.get-field f_MAXPRICE this))) " and > 0 in length.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getCustoms_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCustoms_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getCustoms_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Custom items value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getDownloads_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Downloadable item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getGroups_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getGroups_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getGroups_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Group item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getOptions_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getOptions_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getOptions_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Option item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getPermissions_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getPermissions_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getPermissions_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Permission item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (when (or (or (JR.null? (JR.send (JR.get-field f_itemInterface this) jm_getSpecials_0)) (< (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSpecials_0) 'jm_length_0) 1)) (> (JR.valueCall (JR.send (JR.get-field f_itemInterface this) jm_getSpecials_0) 'jm_length_0) (AbSqlData.jstatic_MAXNUM)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Special item value is invalid. Must be number < " (JR.str (AbSqlData.jstatic_MAXNUM))) " and > 0 digits.<br />"))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/override (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (BasicItemValidation.jclassValue) BasicItemValidation%)
(JR.registerType "BasicItemValidation" BasicItemValidation%)

(JR.registerClass! BasicItemValidation% Validation% #f)

(define (BasicItemValidation.jinit_1 this _itemInterface)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_MAXWEIGHT this 14)
    (set-field! f_MAXPRICE this 14)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_itemInterface this _itemInterface))))
(define (BasicItemValidation.jnew_1 _itemInterface)
  (JR.clinitChain Validation%)
  (define this (new BasicItemValidation% [jclass "BasicItemValidation"]))
  (BasicItemValidation.jinit_1 this _itemInterface)
  this)



