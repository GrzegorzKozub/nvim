;; extends

(list
  (list_item
    (list_marker_minus) @conceal (#set! conceal "")
    (task_list_marker_checked)
))

(list
  (list_item
    (list_marker_minus) @conceal (#set! conceal "")
    (task_list_marker_unchecked)
))

([
  (task_list_marker_checked)
] @conceal (#set! conceal " ")) ;  nf-fa-check_square_o

([
  (task_list_marker_unchecked)
] @conceal (#set! conceal "󰆢 ")) ; 󰆢 nf-md-crop_square