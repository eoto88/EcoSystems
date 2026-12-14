/*
 * Stand-in for jquery.populate 0.5.0, whose GitHub repository no longer exists.
 * $(form).populate(obj): sets each field named like a key of obj.
 */
(function($) {
    $.fn.populate = function(obj) {
        return this.each(function() {
            var $form = $(this);
            $.each(obj || {}, function(name, value) {
                var $fields = $form.find('[name="' + name + '"]');
                $fields.each(function() {
                    var $f = $(this);
                    if ($f.is(':checkbox') || $f.is(':radio')) {
                        $f.prop('checked', $f.val() == value || value === true || value == '1');
                    } else {
                        $f.val(value).trigger('change');
                    }
                });
            });
        });
    };
})(jQuery);
