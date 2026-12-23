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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransformInfoProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoProperties")
    (field [f_name JR.null])
    (field [f_label JR.null])
    (field [f_description JR.null])
    (field [f_objectFileName JR.null])
    (field [f_objectConfigFileName JR.null])
    (field [f_templateFileName JR.null])
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_setDescription_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_description this _value))))
    (define/public (jm_setViewFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectFileName this _value))))
    (define/public (jm_setTemplateFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_templateFileName this _value))))
    (define/public (jm_setObjectConfigFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectConfigFileName this _value))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getLabel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_label this)))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_description this)))))
    (define/public (jm_getViewFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_objectFileName this)))))
    (define/public (jm_getTemplateFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_templateFileName this)))))
    (define/public (jm_getObjectConfigFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_objectConfigFileName this)))))))
(define (TransformInfoProperties.jclassValue) TransformInfoProperties%)
(JR.registerType "TransformInfoProperties" TransformInfoProperties%)

(define (TransformInfoProperties.jinit_6 this _name _label _description _objectFileName _objectConfigFileName _templateFileName)
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_label this _label)
        (JR.set-field! f_description this _description)
        (JR.set-field! f_objectFileName this _objectFileName)
        (JR.set-field! f_templateFileName this _templateFileName)
        (JR.set-field! f_objectConfigFileName this _objectConfigFileName))))
(define (TransformInfoProperties.jnew_6 _name _label _description _objectFileName _objectConfigFileName _templateFileName)
  (define this (new TransformInfoProperties% [jclass "TransformInfoProperties"]))
  (TransformInfoProperties.jinit_6 this _name _label _description _objectFileName _objectConfigFileName _templateFileName)
  this)



