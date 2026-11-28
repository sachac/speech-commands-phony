;;; sc-basic.el --- basic commands                   -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Sacha Chua

;; Author: Sacha Chua <sacha@sachachua.com>
;; Keywords: multimedia

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;;

;;; Code:

(require 'phony)
(eval-when-compile (require 'phony))



(phony-defun undo ("undo") (undo))
(phony-defun redo ("redo") (undo-redo))

(phony-defun scroll ((| "scroll" "scroll down") (? number))
  "Scroll down."
	(setq number (or number 1))
	(dotimes (i number)
		(scroll-up)))

(phony-defun scroll-up ("scroll up" (? number))
  "Scroll up."
	(setq number (or number 1))
	(dotimes (i number)
		(scroll-down)))

(autoload 'winner-undo "winner")
(phony-defun winner ("winner")
	"Restore window configuration."
	(winner-undo))

(phony-defun open-file ("open" "file")
  "Open file under cursor."
  (ffap))

(phony-defun save ("save")
  "Save buffer."
  (save-buffer))

(phony-defun close ("close")
  "Close current buffer."
  (kill-current-buffer))

(defvar sc-buffer-switch-function #'consult-buffer "Function to use for switching buffer.")
(phony-defun buffer ("buffer" (? (text phrase)))
  "Switch to buffer."
	(if text
			(setq unread-command-events (listify-key-sequence (concat text (kbd "RET")))))
	(let ((vertico-sort-function 'vertico-sort-length-alpha))
    (call-interactively sc-buffer-switch-function)))


(phony-defun other ("other")
	"Switch to other window."
	(other-window 1))

(phony-defun export-grammar ("export grammar")
	"Re-export phony grammar."
	(phony--export-all))

(phony-defun delete-window ("delete" "window")
	"Delete window."
	(delete-window))

(phony-defun delete-other-window ("delete" "other" "windows")
	"Delete other window."
	(delete-other-windows))

(phony-defun transpose ("transpose")
	"Transpose windows."
	(transpose-windows))

(phony-defun delete-last-n-lines ("delete the last" (number phony-stdlib--number-component) "lines")
	"Delete the last N lines."
	(let ((end (line-end-position)))
		(forward-line (- (1- number)))
		(delete-region (line-beginning-position) end)))

(phony-defun next-sentence ("next sentence")
  (forward-sentence))
(phony-defun previous-sentence ("previous sentence")
  (previous-sentence))

(phony-defun next-paragraph ("next paragraph")
  "Go to next paragraph."
  (forward-paragraph))

(phony-defun previous-paragraph ("previous paragraph")
  "Go to previous paragraph."
  (backward-paragraph))

(phony-defun beginning-of-buffer ("top")
  (beginning-of-buffer))

(phony-defun bottom ((| "bottom" "end of buffer"))
  (end-of-buffer))

(phony-defun revert ("revert")
  "Revert buffer."
	(revert-buffer))

(phony-defun widen ((| "widen" "zoom out"))
	(widen))

(phony-defun wrap-sentence ("wrap sentence")
  "Wrap one sentence per line."
	(let ((fill-column most-positive-fixnum))
		(fill-paragraph-semlf)))

(provide 'sc-basic)
;;; sc-basic.el ends here
