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
;; package org.allbinary.graphics.j2me.workarea

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/GridLayout.rkt"
  "../../../../../java/awt/event/MouseAdapter.rkt"
  "../../../../../java/awt/event/MouseEvent.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/canvas/CanvasTreeLabel.rkt" (CanvasTreeLabel.jclassValue)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent.rkt" (MyCanvasEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventService.rkt" (MyCanvasEventService.jm_fire_1 MyCanvasEventService.jstatic_DELETE MyCanvasEventService.jstatic_DUPLICATE MyCanvasEventService.jstatic_ROTATE MyCanvasEventService.jstatic_SELECT)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventSource.rkt" (MyCanvasEventSource.jnew_3 MyCanvasEventSource.jnew_2)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEvent.rkt" (MyGraphicItemEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventService.rkt" (MyGraphicItemEventService.jm_fire_1 MyGraphicItemEventService.jstatic_DESELECT MyGraphicItemEventService.jstatic_SELECT MyGraphicItemEventService.jstatic_DELETE MyGraphicItemEventService.jstatic_DUPLICATE MyGraphicItemEventService.jstatic_ROTATE)])
(lazy-require ["../../../../../org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventSource.rkt" (MyGraphicItemEventSource.jnew_2 MyGraphicItemEventSource.jnew_3)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define WorkAreaJTreeJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_rootTreeNode JR.null])
    (field [f_workAreaJTree JR.null])
    (field [f_highlightedBasicArrayList JR.null])
    (field [f_copyJMenuItem JR.null])
    (field [f_deleteJMenuItem JR.null])
    (field [f_itemJPopupMenu JR.null])
    (field [f_itemJScrollPane1 JR.null])
    (field [f_rotateJMenuItem JR.null])
    (field [f_workAreaPropertiesJPanel JR.null])
    (define/public (jm_add_1 _treeNode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rootTreeNode this) jm_add_1 _treeNode))))
    (define/public (jm_updateTree_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_workAreaJTree this (JTree.jnew_1 (JR.get-field f_rootTreeNode this)))
        (JR.send (JR.get-field f_workAreaJTree this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_workAreaJTreeMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_workAreaPropertiesJPanel this) jm_removeAll_0)
        (JR.send (JR.get-field f_workAreaPropertiesJPanel this) jm_add_1 (JR.get-field f_workAreaJTree this)))))
    (define/public (jm_getNode_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (vector? jp1)))
         ((lambda (_treePathArray)
    (let ([_basicArrayList JR.null][_index JR.null])
      (let/ec jreturn
        (set! _basicArrayList (BasicArrayListD.jnew_0))
        (when (not (JR.null? _treePathArray))
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _treePathArray))
                    (let/ec jcontinue
                (JR.send _basicArrayList jm_add_1 (JR.send this jm_getNode_1 (vector-ref _treePathArray _index))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _basicArrayList)))) jp1)]
        [else
         ((lambda (_treePath)
    (let ([_obj JR.null][_node JR.null])
      (let/ec jreturn
        (when (not (JR.null? _treePath))
            (begin
            (set! _obj (JR.send _treePath jm_getPath_0))
            (when (not (JR.null? _obj))
                (begin
                (set! _node (vector-ref _obj (JR.i32 (- (JR.length _obj) 1))))
                (jreturn _node)))))
        (jreturn JR.null)))) jp1)]))
    (define/public (jm_deselectAll_0)
    (let ([_size JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_highlightedBasicArrayList this) jm_size_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "size: " (JR.str _size)) this "deselectAll")
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _node (JR.send (JR.get-field f_highlightedBasicArrayList this) jm_get_1 _index))
            (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_DESELECT) _node))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_highlightedBasicArrayList this) jm_clear_0))))
    (define/public (jm_selectGraphicItem_1 _node)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_highlightedBasicArrayList this) jm_add_1 _node)
        (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_SELECT) _node))))))
    (define/public (jm_removeGraphicItem_1 _node)
    (let ()
      (let/ec jreturn
        (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_DELETE) _node))))))
    (define/public (jm_removeCanvas_1 _node)
    (let ()
      (let/ec jreturn
        (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_DELETE) _node))))))
    (define/public (jm_remove_1 _treePath)
    (let ([_node JR.null][_parent JR.null])
      (let/ec jreturn
        (set! _node (JR.send this jm_getNode_1 _treePath))
        (when (not (JR.null? _node))
            (begin
            (if (is-a? (JR.send _node jm_getUserObject_0) (CanvasTreeLabel.jclassValue))
                (begin
                (JR.send this jm_removeCanvas_1 _node))
                (begin
                (JR.send this jm_removeGraphicItem_1 _node)))))
        (set! _parent (JR.send _node jm_getParent_0))
        (JR.send _parent jm_remove_1 _node))))
    (define/public (jm_copy_0)
    (let ([_treePath JR.null])
      (let/ec jreturn
        (set! _treePath (JR.send (JR.get-field f_workAreaJTree this) jm_getSelectionPath_0))
        (JR.send this jm_copy_1 _treePath)
        (JR.send this jm_updateTree_0)
        (JR.send this jm_expand_0)
        (JR.send this jm_repaint_0))))
    (define/public (jm_copy_1 _treePath)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send this jm_getNode_1 _treePath))
        (when (not (JR.null? _node))
            (begin
            (if (is-a? (JR.send _node jm_getUserObject_0) (CanvasTreeLabel.jclassValue))
                (begin
                (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_DUPLICATE) _node))))
                (begin
                (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_DUPLICATE) _node))))))))))
    (define/public (jm_rotate_2 _treePath _angle)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send this jm_getNode_1 _treePath))
        (when (not (JR.null? _node))
            (begin
            (if (is-a? (JR.send _node jm_getUserObject_0) (CanvasTreeLabel.jclassValue))
                (begin
                (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_3 (MyCanvasEventService.jstatic_ROTATE) _angle _node))))
                (begin
                (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_3 (MyGraphicItemEventService.jstatic_ROTATE) _angle _node))))))))))
    (define/public (jm_getRootTreeNode_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rootTreeNode this)))))
    (define/public (jm_expand_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_workAreaJTree this) jm_expandRow_1 0)
        (JR.send (JR.get-field f_workAreaJTree this) jm_expandRow_1 1))))
    (define/public (jm_expand_1 _treePath)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_workAreaJTree this) jm_expandPath_1 _treePath))))
    (define/public (jm_initComponents_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_itemJPopupMenu this (JPopupMenu.jnew_0))
        (JR.set-field! f_deleteJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_copyJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_rotateJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_itemJScrollPane1 this (JScrollPane.jnew_0))
        (JR.set-field! f_workAreaPropertiesJPanel this (JPanel.jnew_0))
        (JR.send (JR.get-field f_itemJPopupMenu this) jm_addPopupMenuListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m2 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1 _evt))))]
      [janon_m3 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_itemJPopupMenuPopupMenuWillBecomeVisible_1 _evt))))]
      [janon (new (class PopupMenuListener% (super-new)
        (define/public (jm_popupMenuCanceled_1 _evt) (janon_m1 this _evt))
        (define/public (jm_popupMenuWillBecomeInvisible_1 _evt) (janon_m2 this _evt))
        (define/public (jm_popupMenuWillBecomeVisible_1 _evt) (janon_m3 this _evt))) [jclass "PopupMenuListener"])])
    janon))
        (JR.send (JR.get-field f_deleteJMenuItem this) jm_setText_1 "Delete")
        (JR.send (JR.get-field f_deleteJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_deleteJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_itemJPopupMenu this) jm_add_1 (JR.get-field f_deleteJMenuItem this))
        (JR.send (JR.get-field f_copyJMenuItem this) jm_setText_1 "Copy")
        (JR.send (JR.get-field f_copyJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_copyJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_itemJPopupMenu this) jm_add_1 (JR.get-field f_copyJMenuItem this))
        (JR.send (JR.get-field f_rotateJMenuItem this) jm_setText_1 "Rotate 45*")
        (JR.send (JR.get-field f_rotateJMenuItem this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_rotateJMenuItemMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_itemJPopupMenu this) jm_add_1 (JR.get-field f_rotateJMenuItem this))
        (JR.send this jm_setLayout_1 (GridLayout.jnew_2 1 1))
        (JR.send (JR.get-field f_workAreaPropertiesJPanel this) jm_addMouseListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_workAreaPropertiesJPanelMousePressed_1 _evt))))]
      [janon (new (class MouseAdapter% (super-new)
        (define/public (jm_mousePressed_1 _evt) (janon_m1 this _evt))) [jclass "MouseAdapter"])])
    janon))
        (JR.send (JR.get-field f_workAreaPropertiesJPanel this) jm_setLayout_1 (GridLayout.jnew_2 1 0))
        (JR.send (JR.get-field f_itemJScrollPane1 this) jm_setViewportView_1 (JR.get-field f_workAreaPropertiesJPanel this))
        (JR.send this jm_add_1 (JR.get-field f_itemJScrollPane1 this)))))
    (define/public (jm_rotateJMenuItemMousePressed_1 _evt)
    (let ([_treePath JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "rotateJMenuItemMousePressed" _e)))])
            (set! _treePath (JR.send (JR.get-field f_workAreaJTree this) jm_getSelectionPath_0))
            (JR.send this jm_rotate_2 _treePath 45)
            (JR.send this jm_updateTree_0)
            (JR.send this jm_expand_0)
            (JR.send this jm_repaint_0)))))
    (define/public (jm_workAreaJTreeMousePressed_1 _evt)
    (let ([_selectedTreePathArray JR.null][_list JR.null][_defaultMutableTreeNode JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "workAreaJTreeMousePressed" _e)))])
            (set! _selectedTreePathArray (JR.send (JR.get-field f_workAreaJTree this) jm_getSelectionPaths_0))
            (set! _list (JR.send this jm_getNode_1 _selectedTreePathArray))
            (when (> (JR.send _list jm_size_0) 0)
                (begin
                (when (eq? (JR.bitand (JR.send _evt jm_getModifiers_0) (JR.get-field f_BUTTON3_MASK _evt)) (JR.get-field f_BUTTON3_MASK _evt))
                    (begin
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index (JR.length _selectedTreePathArray))
                            (let/ec jcontinue
                        (set! _defaultMutableTreeNode (JR.send _list jm_get_1 _index))
                        (if (is-a? (JR.send _defaultMutableTreeNode jm_getUserObject_0) (CanvasTreeLabel.jclassValue))
                            (begin
                            (JR.send (JR.get-field f_itemJPopupMenu this) jm_show_3 this (JR.send _evt jm_getX_0) (JR.send _evt jm_getY_0)))
                            (begin
                            (JR.send (JR.get-field f_itemJPopupMenu this) jm_show_3 this (JR.send _evt jm_getX_0) (JR.send _evt jm_getY_0)))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
                (when (eq? (JR.bitand (JR.send _evt jm_getModifiers_0) (JR.get-field f_BUTTON1_MASK _evt)) (JR.get-field f_BUTTON1_MASK _evt))
                    (begin
                    (JR.send this jm_deselectAll_0)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index (JR.length _selectedTreePathArray))
                            (let/ec jcontinue
                        (set! _defaultMutableTreeNode (JR.send _list jm_get_1 _index))
                        (if (is-a? (JR.send _defaultMutableTreeNode jm_getUserObject_0) (CanvasTreeLabel.jclassValue))
                            (begin
                            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_SELECT) _defaultMutableTreeNode))))
                            (begin
                            (JR.send this jm_selectGraphicItem_1 _defaultMutableTreeNode))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))))
    (define/public (jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_itemJPopupMenuPopupMenuWillBecomeVisible_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_copyJMenuItemMousePressed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "copyJMenuItemMousePressed" _e)))])
            (JR.send this jm_copy_0)))))
    (define/public (jm_deleteJMenuItemMousePressed_1 _evt)
    (let ([_selectedTreePathArray JR.null][_treePath JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "deleteJMenuItemMousePressed" _e)))])
            (set! _selectedTreePathArray (JR.send (JR.get-field f_workAreaJTree this) jm_getSelectionPaths_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _selectedTreePathArray))
                    (let/ec jcontinue
                (set! _treePath (vector-ref _selectedTreePathArray _index))
                (JR.send this jm_remove_1 _treePath)
                (JR.send this jm_updateTree_0)
                (JR.send this jm_expand_0)
                (JR.send this jm_repaint_0))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))
    (define/public (jm_workAreaPropertiesJPanelMousePressed_1 _evt)
    (let ()
      (let/ec jreturn (void))))))
(define (WorkAreaJTreeJPanel.jclassValue) WorkAreaJTreeJPanel%)
(JR.registerType "WorkAreaJTreeJPanel" WorkAreaJTreeJPanel%)

(define (WorkAreaJTreeJPanel.jinit_1 this _workAreaName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_rootTreeNode this (DefaultMutableTreeNode.jnew_1 _workAreaName))
        (JR.send (JR.get-field f_workAreaPropertiesJPanel this) jm_removeAll_0)
        (JR.send this jm_updateTree_0)
        (JR.set-field! f_highlightedBasicArrayList this (BasicArrayListD.jnew_0)))))
(define (WorkAreaJTreeJPanel.jnew_1 _workAreaName)
  (define this (new WorkAreaJTreeJPanel% [jclass "WorkAreaJTreeJPanel"]))
  (WorkAreaJTreeJPanel.jinit_1 this _workAreaName)
  this)



