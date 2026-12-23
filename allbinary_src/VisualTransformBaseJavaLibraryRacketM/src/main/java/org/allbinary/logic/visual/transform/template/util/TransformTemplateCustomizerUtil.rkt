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
;; package org.allbinary.logic.visual.transform.template.util

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_NEW GLOBALS2.jstatic_EDIT)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/info/CustomizerTransformInfoData.rkt" (CustomizerTransformInfoData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData.rkt" (BodyData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.rkt" (TitleData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define TransformTemplateCustomizerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil")
    (field [f_logUtil JR.null])
    (field [f_CUSTOMIZER_NAME JR.null])
    (field [f_BODY_VIEWNAMEKEY JR.null])
    (field [f_TITLE_VIEWNAMEKEY JR.null])
    (field [f_GLOBALS_NEW JR.null])
    (field [f_GLOBALS_INSERT JR.null])
    (field [f_GLOBALS_DELETE JR.null])
    (field [f_GLOBALS_EDIT JR.null])
    (field [f_GLOBALS_UPDATE JR.null])
    (define/public (jm_getPageNameHack_2 _viewName _storeName)
    (let ([_SPACE JR.null][_ONE_EMPTY_STRING_ARRAY JR.null][_hashMap JR.null][_replace JR.null][_rootViewName JR.null])
      (let/ec jreturn
        (set! _SPACE (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (set! _ONE_EMPTY_STRING_ARRAY (JR.get-field f_ONE_EMPTY_STRING_ARRAY (StringUtil.jm_getInstance_0)))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (vector (JR.concat _viewName _SPACE)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.concat _storeName _SPACE)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_CUSTOMIZER_NAME this)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_BODY_VIEWNAMEKEY this)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_TITLE_VIEWNAMEKEY this)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_GLOBALS_NEW this)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_GLOBALS_INSERT this)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_GLOBALS_DELETE this)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_GLOBALS_EDIT this)) _ONE_EMPTY_STRING_ARRAY)
        (JR.send _hashMap jm_put_2 (vector (JR.get-field f_GLOBALS_UPDATE this)) _ONE_EMPTY_STRING_ARRAY)
        (set! _replace JR.null)
        (set! _rootViewName (JR.send _replace jm_all_1 _viewName))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "RootViewName for ObjectConfig: " _rootViewName) this "getPageNameHack")))
        (jreturn _rootViewName))))))
(define (TransformTemplateCustomizerUtil.jclassValue) TransformTemplateCustomizerUtil%)
(JR.registerType "TransformTemplateCustomizerUtil" TransformTemplateCustomizerUtil%)

(define TransformTemplateCustomizerUtil.jcell_instance 'jnone)
(define (TransformTemplateCustomizerUtil.jstatic_instance)
  (when (eq? TransformTemplateCustomizerUtil.jcell_instance 'jnone) (set! TransformTemplateCustomizerUtil.jcell_instance (TransformTemplateCustomizerUtil.jnew_0)))
  TransformTemplateCustomizerUtil.jcell_instance)
(define (TransformTemplateCustomizerUtil.jsetstatic_instance value) (set! TransformTemplateCustomizerUtil.jcell_instance value))

(define (TransformTemplateCustomizerUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    (let ([_commonStrings JR.null][_SPACE JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _SPACE (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (JR.set-field! f_CUSTOMIZER_NAME this (JR.concat _SPACE (CustomizerTransformInfoData.jstatic_NAME)))
        (JR.set-field! f_BODY_VIEWNAMEKEY this (JR.concat _SPACE (JR.get-field f_VIEWNAMEKEY (BodyData.jm_getInstance_0))))
        (JR.set-field! f_TITLE_VIEWNAMEKEY this (JR.concat _SPACE (JR.get-field f_VIEWNAMEKEY (TitleData.jm_getInstance_0))))
        (JR.set-field! f_GLOBALS_NEW this (JR.concat (GLOBALS2.jstatic_NEW) _SPACE))
        (JR.set-field! f_GLOBALS_INSERT this (JR.concat (JR.get-field f_INSERT _commonStrings) _SPACE))
        (JR.set-field! f_GLOBALS_DELETE this (JR.concat (JR.get-field f_DELETE _commonStrings) _SPACE))
        (JR.set-field! f_GLOBALS_EDIT this (JR.concat (GLOBALS2.jstatic_EDIT) _SPACE))
        (JR.set-field! f_GLOBALS_UPDATE this (JR.concat (JR.get-field f_UPDATE _commonStrings) _SPACE)))))
(define (TransformTemplateCustomizerUtil.jnew_0)
  (define this (new TransformTemplateCustomizerUtil% [jclass "TransformTemplateCustomizerUtil"]))
  (TransformTemplateCustomizerUtil.jinit_0 this)
  this)

(define (TransformTemplateCustomizerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformTemplateCustomizerUtil.jstatic_instance)))))



